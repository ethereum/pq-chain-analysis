---
id: staketoken-ebf3685f-signed-shortcut-lost
format: 2
title: Stake token holders lose the signed cooldown if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The relayed cooldown needs the holder's signature; the direct cooldown stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xebf3685f88ac31a2c9d723554c68c27bc5c0af73"
  name: "StakeToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebf3685f88ac31a2c9d723554c68c27bc5c0af73#code
  proxy_of: "0x14fa7d213317c9306e82dd92b5c75d5270c61483"
  copies: 1
  family: "0xfdef86c48f50a831d4cfea6087c03c669872e14a59755ebe38f7abad941d50ac"
  upgradeable: "yes"
  admin: "0x5e014614fed330a6664f2144f06162d6606a155f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Start the cooldown with the direct cooldown call once the holder's account takes code.
evidence_level: source
checks:
- id: permit-src
  source: "0x14fa7d213317c9306e82dd92b5c75d5270c61483"
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  lines: [93, 119]
  has: "function cooldownWithPermit("
  says: cooldownWithPermit relays the cooldown on a signature that must recover to the named user
  for: [what, evidence-1, justification]
- id: direct-src
  source: "0x14fa7d213317c9306e82dd92b5c75d5270c61483"
  file: lib/aave-umbrella/src/contracts/stakeToken/extension/ERC4626StakeTokenUpgradeable.sol
  lines: [92, 94]
  has: "function cooldown() external {"
  says: cooldown starts the caller's own cooldown by direct call, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: cooldownWithPermit relays on a signature recovering to the named user (permit-src); cooldown starts the caller's own by direct call (direct-src)"
  claims: "59b9e6a64a323aca5dc1ffdd858d0987446127d7011d25c8cc1b49445b8e8577"
related: []
---

## What happens

This Aave Umbrella-style stake token lets a relayer start a holder's cooldown with the holder's signature. A holder whose account takes real code stops recovering in cooldownWithPermit; the direct cooldown stays.

## Evidence

- [cooldownWithPermit](https://etherscan.io/address/0x14fa7d213317c9306e82dd92b5c75d5270c61483#code) recovers the named user's signature with ecrecover.
- [cooldown](https://etherscan.io/address/0x14fa7d213317c9306e82dd92b5c75d5270c61483#code) starts the caller's own cooldown by direct call.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of the StakeToken implementation 0x14fa7d213317c9306e82dd92b5c75d5270c61483 (an Aave Umbrella ERC-4626 staked token, admin slot set). cooldownWithPermit (StakeToken.sol lines 93-121) hashes the COOLDOWN_WITH_PERMIT_TYPEHASH intent with the caller, the holder's nonce and a deadline, recovers with ECDSA.recover, and requires the signer to equal the named user; there is no ERC-1271 fallback. cooldown (line 92) does the same act by direct call, and deposits also take an asset permit beside deposit. A holder whose account takes real code loses the signed paths and keeps the direct ones; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
