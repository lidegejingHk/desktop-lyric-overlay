use serde::Deserialize;
use std::{
    env, fs,
    path::{Path, PathBuf},
};

pub const CONFIG_RELATIVE: &str = "Library/Application Support/DesktopLyricOverlay/config.json";
const ENV_KEY: &str = "DESKTOP_LYRIC_OVERLAY_KEY";
const ENV_DISABLE: &str = "DESKTOP_LYRIC_OVERLAY_DISABLE_LOCAL_READER";

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum KeySource {
    Disabled,
    Missing,
    Present([u8; 16]),
}

#[derive(Clone, Debug, Default, Deserialize)]
struct Config {
    #[serde(default, rename = "localReader")]
    local_reader: Option<bool>,
    #[serde(default, rename = "cacheKey")]
    cache_key: Option<String>,
    #[serde(default, rename = "cacheKeyHex")]
    cache_key_hex: Option<String>,
}

pub fn config_path(home: &Path) -> PathBuf {
    home.join(CONFIG_RELATIVE)
}

pub fn load(home: &Path) -> KeySource {
    let config = fs::read_to_string(config_path(home))
        .ok()
        .and_then(|text| serde_json::from_str::<Config>(&text).ok())
        .unwrap_or_default();
    resolve(
        config,
        env::var(ENV_DISABLE).ok().as_deref(),
        env::var(ENV_KEY).ok().as_deref(),
    )
}

fn resolve(config: Config, disable_env: Option<&str>, key_env: Option<&str>) -> KeySource {
    if config.local_reader == Some(false) || env_disabled(disable_env) {
        return KeySource::Disabled;
    }
    if let Some(key) = key_env.and_then(parse_key) {
        return KeySource::Present(key);
    }
    if let Some(key) = config.cache_key_hex.as_deref().and_then(parse_hex_key) {
        return KeySource::Present(key);
    }
    if let Some(key) = config.cache_key.as_deref().and_then(parse_raw_key) {
        return KeySource::Present(key);
    }
    KeySource::Missing
}

fn env_disabled(value: Option<&str>) -> bool {
    matches!(
        value.map(str::trim),
        Some("1" | "true" | "TRUE" | "yes" | "YES" | "on" | "ON")
    )
}

fn parse_key(value: &str) -> Option<[u8; 16]> {
    parse_hex_key(value).or_else(|| parse_raw_key(value))
}

fn parse_hex_key(value: &str) -> Option<[u8; 16]> {
    let value = value.trim();
    if value.len() != 32 || !value.bytes().all(|byte| byte.is_ascii_hexdigit()) {
        return None;
    }
    let mut key = [0u8; 16];
    for (index, pair) in value.as_bytes().chunks_exact(2).enumerate() {
        let high = (pair[0] as char).to_digit(16)?;
        let low = (pair[1] as char).to_digit(16)?;
        key[index] = ((high << 4) | low) as u8;
    }
    Some(key)
}

fn parse_raw_key(value: &str) -> Option<[u8; 16]> {
    let bytes = value.trim().as_bytes();
    if bytes.len() != 16 {
        return None;
    }
    let mut key = [0u8; 16];
    key.copy_from_slice(bytes);
    Some(key)
}

#[cfg(test)]
mod tests {
    use super::{parse_hex_key, parse_raw_key, resolve, Config, KeySource};

    fn key() -> [u8; 16] {
        *b"test-key-16bytes"
    }

    #[test]
    fn hex_and_raw_keys_are_accepted() {
        let hex = "746573742d6b65792d31366279746573";
        assert_eq!(parse_hex_key(hex), Some(key()));
        assert_eq!(parse_raw_key("test-key-16bytes"), Some(key()));
        assert!(parse_hex_key("not-a-key").is_none());
        assert!(parse_raw_key("too-short").is_none());
    }

    #[test]
    fn local_reader_false_disables_even_with_a_key() {
        let config = Config {
            local_reader: Some(false),
            cache_key_hex: Some("746573742d6b65792d31366279746573".into()),
            cache_key: None,
        };
        assert_eq!(
            resolve(config, None, Some("746573742d6b65792d31366279746573")),
            KeySource::Disabled
        );
    }

    #[test]
    fn environment_key_wins_over_config() {
        let config = Config {
            local_reader: None,
            cache_key_hex: Some("00000000000000000000000000000000".into()),
            cache_key: None,
        };
        assert_eq!(
            resolve(config, None, Some("746573742d6b65792d31366279746573")),
            KeySource::Present(key())
        );
    }

    #[test]
    fn missing_or_invalid_key_is_reported_without_leaking_it() {
        let config = Config::default();
        assert_eq!(resolve(config, None, None), KeySource::Missing);
        let config = Config {
            local_reader: None,
            cache_key_hex: Some("not-a-key".into()),
            cache_key: None,
        };
        assert_eq!(resolve(config, None, None), KeySource::Missing);
    }

    #[test]
    fn disable_environment_flag_wins() {
        let config = Config {
            local_reader: None,
            cache_key_hex: Some("746573742d6b65792d31366279746573".into()),
            cache_key: None,
        };
        assert_eq!(
            resolve(config.clone(), Some("1"), None),
            KeySource::Disabled
        );
        assert_eq!(resolve(config, Some("true"), None), KeySource::Disabled);
    }
}
