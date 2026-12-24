# Changelog

## 1.0.0

Initial Hex release of `jido_chat_slack`.

### Features

- Adds the Slack adapter package for `jido_chat`.
- Provides the canonical `Jido.Chat.Slack.Adapter` implementation backed by Slack HTTP APIs and `Req`.
- Supports Slack message operations, webhook and Socket Mode ingress, reactions, and file uploads.

<!-- changelog -->

## [v1.2.0](https://github.com/agentjido/jido_chat_slack/compare/v1.1.0...v1.2.0) (2026-12-24)
### Breaking Changes:

* migrate Slack adapter to Jido Chat V3 by mikehostetler



### Features:

* cards: extend Slack cards and modal inputs (#21) by mikehostetler

* resources: add Slack resource and receipt operations (#20) by mikehostetler

* events: normalize Slack message lifecycle callbacks (#19) by mikehostetler

### Bug Fixes:

* transport: keep Slack's Retry-After delay on rate-limited requests by Amp

* transport: make unused fetch_thread and fetch_channel_messages callbacks optional by Amp

* deps: update mdex to 0.15.0 (#38) by mikehostetler

* restore standalone Slack CI (#35) by mikehostetler

* deps: update Decimal to 3.1.2 for CVE-2026-97853 by mikehostetler

* deps: update Zoi and compatible Jido dependencies by mikehostetler

* deps: update audited dependencies by mikehostetler

* deps: update Mint to 1.10.0 by mikehostetler

* preserve media kind without Slack MIME (#18) by mikehostetler

* ci: restore compatible reusable workflows (#15) by mikehostetler

## [v1.1.0](https://github.com/agentjido/jido_chat_slack/compare/v1.0.0...v1.1.0) (2026-08-06)




### Features:

* slack: support fetch_media/2 (#6) by mikehostetler

### Bug Fixes:

* deps: update Mint for CVE-2026-59249 by mikehostetler
