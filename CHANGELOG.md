# Changelog

## [0.12.1](https://github.com/kickinrad/stacks/compare/v0.12.0...v0.12.1) (2026-12-30)


### Bug Fixes

* **base:** 🐛 space the list of test parts as the formatter wants ([#63](https://github.com/kickinrad/stacks/issues/63)) ([6487d7e](https://github.com/kickinrad/stacks/commit/6487d7e3acb0822d738fdd443e14847809c840c5))

## [0.12.0](https://github.com/kickinrad/stacks/compare/v0.11.4...v0.12.0) (2026-12-30)


### Features

* **base:** ✨ let CI run the tests in parts side by side ([#61](https://github.com/kickinrad/stacks/issues/61)) ([fd6f34e](https://github.com/kickinrad/stacks/commit/fd6f34e3eec6f54da24a5d566d8a62d41df714ff))

## [0.11.4](https://github.com/kickinrad/stacks/compare/v0.11.3...v0.11.4) (2026-12-30)


### Bug Fixes

* **bun:** 🐛 keep the ban on pnpm from reading as a command ([#59](https://github.com/kickinrad/stacks/issues/59)) ([c842898](https://github.com/kickinrad/stacks/commit/c842898c1ace6175a9cf032855a8a6707686b288))

## [0.11.3](https://github.com/kickinrad/stacks/compare/v0.11.2...v0.11.3) (2026-12-23)


### Bug Fixes

* 🐛 stop false stack-fresh failures from cached tools ([#55](https://github.com/kickinrad/stacks/issues/55)) ([ca736a5](https://github.com/kickinrad/stacks/commit/ca736a5813d094331dac9ef0e1023ec8786662fc))
* **emdash:** 🐛 check and deploy with the cf CLI ([#53](https://github.com/kickinrad/stacks/issues/53)) ([365f026](https://github.com/kickinrad/stacks/commit/365f02675802cde6fe0034e0a8ae9b2f0fcf7edd))

## [0.11.2](https://github.com/kickinrad/stacks/compare/v0.11.1...v0.11.2) (2026-12-14)


### Bug Fixes

* **python:** 🐛 bump uv.lock on release ([#47](https://github.com/kickinrad/stacks/issues/47)) ([94d73c9](https://github.com/kickinrad/stacks/commit/94d73c9b54af70bb79675f4835804a546507809b))

## [0.11.1](https://github.com/kickinrad/stacks/compare/v0.11.0...v0.11.1) (2026-12-08)


### Bug Fixes

* 🐛 remove the external data types file ([#44](https://github.com/kickinrad/stacks/issues/44)) ([bc3b637](https://github.com/kickinrad/stacks/commit/bc3b63749cfc6e32b672412dd490811b1ffeef5f))

## [0.11.0](https://github.com/kickinrad/stacks/compare/v0.10.0...v0.11.0) (2026-12-08)


### Features

* ✨ type external data as unknown in the TypeScript stacks ([#42](https://github.com/kickinrad/stacks/issues/42)) ([bc1b7ec](https://github.com/kickinrad/stacks/commit/bc1b7ec30f5942e4cee21659c179836fa5f0a1a8))


### Bug Fixes

* 🐛 ignore the linked .claude/skills in Biome ([#32](https://github.com/kickinrad/stacks/issues/32)) ([fdd0b70](https://github.com/kickinrad/stacks/commit/fdd0b70b6fa2e109dc2f8206fbbaacbf6a439c93))
* 🐛 own the external data types file ([#43](https://github.com/kickinrad/stacks/issues/43)) ([59002df](https://github.com/kickinrad/stacks/commit/59002df6c2f5855fe3e74f802814611f76270ec7))

## [0.10.0](https://github.com/kickinrad/stacks/compare/v0.9.0...v0.10.0) (2026-11-24)


### Features

* ✨ build tokens with breacan; carry kumiko.config.mjs across ([#28](https://github.com/kickinrad/stacks/issues/28)) ([5b28f31](https://github.com/kickinrad/stacks/commit/5b28f3197ce40b07c7a3746fa34a8067a2ac316b))

## [0.9.0](https://github.com/kickinrad/stacks/compare/v0.8.0...v0.9.0) (2026-11-09)


### ⚠ BREAKING CHANGES

* Astro and EmDash projects now render kumiko.config.mjs and call kumiko. Existing custom tokens.config.mjs is carried forward on update; conflicting dual configs fail visibly.

### Features

* expo stack with an optional Storybook facet ([#21](https://github.com/kickinrad/stacks/issues/21)) ([10c9b1b](https://github.com/kickinrad/stacks/commit/10c9b1b2c695fa88952942a1e8327eecdd110bd0))
* render kumiko config and migrate existing projects ([#13](https://github.com/kickinrad/stacks/issues/13)) ([31dd7d5](https://github.com/kickinrad/stacks/commit/31dd7d5443d7c73a37bec55886190ff7e510a3e6))
* wordpress and themeco-pro stacks on the DDEV layer ([#16](https://github.com/kickinrad/stacks/issues/16)) ([492bfa6](https://github.com/kickinrad/stacks/commit/492bfa6b924ec154ee4641225303f66825789a74))

## [0.8.0](https://github.com/kickinrad/stacks/compare/v0.7.0...v0.8.0) (2026-11-03)


### Features

* a publishes question adds release-please to bun-lib and python ([#11](https://github.com/kickinrad/stacks/issues/11)) ([07f765b](https://github.com/kickinrad/stacks/commit/07f765b06e9d8c7146fdc0890baf924a90fe48dd))

## [0.7.0](https://github.com/kickinrad/stacks/compare/v0.6.1...v0.7.0) (2026-11-01)


### Features

* **stacks:** add reusable DDEV layer ([#4](https://github.com/kickinrad/stacks/issues/4)) ([ab81b09](https://github.com/kickinrad/stacks/commit/ab81b09eeecabfa399a7b1da579610425dffa423))
* **stacks:** replace Renovate with Dependabot ([#5](https://github.com/kickinrad/stacks/issues/5)) ([134f55c](https://github.com/kickinrad/stacks/commit/134f55c10ad115aef9f96a32b987b366d65b1570))


### Bug Fixes

* **release:** restore release-please workflow ([#8](https://github.com/kickinrad/stacks/issues/8)) ([ae0c87d](https://github.com/kickinrad/stacks/commit/ae0c87d535b7739032eb721e1308d5adf34340c5))
