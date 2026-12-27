# Changelog

## [0.14.0](https://github.com/microtak/microtak-admin-web/compare/v0.13.1...v0.14.0) (2026-12-27)


### Features

* **docker:** publish a container image with each release ([#23](https://github.com/microtak/microtak-admin-web/issues/23)) ([c361b1a](https://github.com/microtak/microtak-admin-web/commit/c361b1a46d7bcbc2dfc7cebcb373a2189f9a21e3))

## [0.13.1](https://github.com/microtak/microtak-admin-web/compare/v0.13.0...v0.13.1) (2026-12-21)


### Bug Fixes

* **deps:** bump crates flagged by OSV-Scanner ([#21](https://github.com/microtak/microtak-admin-web/issues/21)) ([c703da0](https://github.com/microtak/microtak-admin-web/commit/c703da0eff37ca52e964995c680e6ac18fb0d1fa))

## [0.13.0](https://github.com/microtak/microtak-admin-web/compare/v0.12.0...v0.13.0) (2026-11-02)


### Features

* **nix:** flake with package and NixOS module ([#19](https://github.com/microtak/microtak-admin-web/issues/19)) ([25357ce](https://github.com/microtak/microtak-admin-web/commit/25357ce978e7802eb678b3a88e77951ea6611a50))

## [0.12.0](https://github.com/microtak/microtak-admin-web/compare/v0.11.0...v0.12.0) (2026-11-02)


### Features

* **ui:** add a Users page for password accounts ([#16](https://github.com/microtak/microtak-admin-web/issues/16)) ([04cf224](https://github.com/microtak/microtak-admin-web/commit/04cf2240d5aa2b4f9f5d36f4c1e1fe3f8b96d57b))


### Bug Fixes

* **deps:** bump tokio, rustls-webpki, webpki-roots and ctutils ([#18](https://github.com/microtak/microtak-admin-web/issues/18)) ([9e1f9a8](https://github.com/microtak/microtak-admin-web/commit/9e1f9a81c9838b5ee237ced5dbd00044b9d3bf33))

## [0.11.0](https://github.com/microtak/microtak-admin-web/compare/v0.10.0...v0.11.0) (2026-11-02)


### Features

* **ui:** auto-reload the Overview page every 20 seconds ([17f8283](https://github.com/microtak/microtak-admin-web/commit/17f82839d0e27acae6131a449b353ff3149d5602))

## [0.10.0](https://github.com/microtak/microtak-admin-web/compare/v0.9.0...v0.10.0) (2026-11-02)


### Features

* **ui:** add an Overview landing page with the server's live state ([cd98137](https://github.com/microtak/microtak-admin-web/commit/cd9813710cc7f18fc426d490e01028eabebb7264))


### Documentation

* **readme:** document the Overview page, /system, and the metrics URL ([d8f945e](https://github.com/microtak/microtak-admin-web/commit/d8f945ebec24ab1392eae242405b935fd60756a6))

## [0.9.0](https://github.com/microtak/microtak-admin-web/compare/v0.8.0...v0.9.0) (2026-11-02)


### Features

* **ui:** show microtak-server process metrics on the System page ([07f87ea](https://github.com/microtak/microtak-admin-web/commit/07f87ea0e9a76b0e72f496ea288d941cf7286ae7))

## [0.8.0](https://github.com/microtak/microtak-admin-web/compare/v0.7.0...v0.8.0) (2026-11-02)


### Features

* **ui:** create missions, device presence, system stats, dark mode ([9ce17e5](https://github.com/microtak/microtak-admin-web/commit/9ce17e5f6bfde80e3c47f12d1325ebb42611ba43))

## [0.7.0](https://github.com/microtak/microtak-admin-web/compare/v0.6.0...v0.7.0) (2026-11-01)


### Features

* **ui:** Tailwind-styled admin interface ([6ef8448](https://github.com/microtak/microtak-admin-web/commit/6ef84480e3a96b6aa68ee1f3a49c5606f84e9ef0))

## [0.6.0](https://github.com/microtak/microtak-admin-web/compare/v0.5.0...v0.6.0) (2026-11-01)


### Features

* **tokens:** pick enrollment groups from a dropdown of existing groups ([8330ceb](https://github.com/microtak/microtak-admin-web/commit/8330ceb4143a55ca4ae30a0f00392cebfc0e6307))


### Documentation

* code coverage in the README ([f545a69](https://github.com/microtak/microtak-admin-web/commit/f545a69c72835dac1a87b5820c6aa1074cf83f0e))
* when mission roles can be set ([2be3a42](https://github.com/microtak/microtak-admin-web/commit/2be3a42a94b146dd737851d5da8d143477d089ad))

## [0.5.0](https://github.com/microtak/microtak-admin-web/compare/v0.4.0...v0.5.0) (2026-10-17)


### ⚠ BREAKING CHANGES

* needs microtak-server 0.9.0.

### Features

* devices page with certificate revocation and identity blocks ([4f09543](https://github.com/microtak/microtak-admin-web/commit/4f0954333cd96e695f19a1485ab38d44d06283c2))
* mission pages use the official mission API ([9344775](https://github.com/microtak/microtak-admin-web/commit/93447752467ce13a5de778b6fe244ef6fe9080d6))


### Bug Fixes

* **deps:** maud 0.27, rustls 0.23.46 ([df447c6](https://github.com/microtak/microtak-admin-web/commit/df447c68baca096000a44a8ba1cf3b3b63b34696))
* devices page uses the official certificate admin API ([31d99ff](https://github.com/microtak/microtak-admin-web/commit/31d99ff28fc3cb10939b427dc8a0484a52d1a13c))
* refuse cross-site form posts (CSRF) ([62978b5](https://github.com/microtak/microtak-admin-web/commit/62978b5cb6c7ccf613468be6c68e6e47a825ff30))


### Documentation

* non-affiliation notice in the README ([e7d6285](https://github.com/microtak/microtak-admin-web/commit/e7d6285c133e240fa2199ee1f38bf448719cd0ef))
* SECURITY.md, README for the official mission API ([a7525e2](https://github.com/microtak/microtak-admin-web/commit/a7525e2415644a15bc6f6ba6ce8d29cc5da78711))

## [0.4.0](https://github.com/microtak/microtak-admin-web/compare/v0.3.0...v0.4.0) (2026-09-29)


### ⚠ BREAKING CHANGES

* the QR payload format changed; MICROTAK_ADMIN_WEB_ENROLLMENT_URL must be an https:// URL.

### Features

* groups (channels) page; groups on tokens; read-only mission role ([#6](https://github.com/microtak/microtak-admin-web/issues/6)) ([44b71b4](https://github.com/microtak/microtak-admin-web/commit/44b71b484b56e2429ea06914448d824edf041bfa))
* standard tak:// enrollment QR codes, tokens bound to a device ([#4](https://github.com/microtak/microtak-admin-web/issues/4)) ([efeff58](https://github.com/microtak/microtak-admin-web/commit/efeff58ed179ef9cf1d905f351c962712facaa1c))

## [0.3.0](https://github.com/microtak/microtak-admin-web/compare/v0.2.0...v0.3.0) (2026-09-24)


### Features

* add microtak-admin-web, a standalone web admin UI ([027e12e](https://github.com/microtak/microtak-admin-web/commit/027e12e5ef9c15f3ca6aa03cd3fd7e237f34ae24))


### Bug Fixes

* re-wrap bare-base64 signedCert into full PEM in e2e test helper ([64dc824](https://github.com/microtak/microtak-admin-web/commit/64dc824f7eb2f1e9695e722330ef9205aad2cf79))


### Documentation

* **readme:** update enrollment lockdown references to Auto/Open ([652b70b](https://github.com/microtak/microtak-admin-web/commit/652b70ba9dcbc35a3182b569e38311b0155d2133))

## [0.2.0](https://github.com/microtak/microtak-admin-web/compare/v0.1.0...v0.2.0) (2026-09-23)


### Features

* add microtak-admin-web, a standalone web admin UI ([027e12e](https://github.com/microtak/microtak-admin-web/commit/027e12e5ef9c15f3ca6aa03cd3fd7e237f34ae24))


### Documentation

* **readme:** update enrollment lockdown references to Auto/Open ([17ec34a](https://github.com/microtak/microtak-admin-web/commit/17ec34af7d742bfd3899ccfad452400a269e9e03))
