---
id: protectedhook-37bfb8ac-fixed-signer
format: 2
title: ProtectedHook refuses weather reports if its attester takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one attester key takes real code; the key is immutable and the hook cannot be upgraded.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  name: ProtectedHook
  code: verified
  code_url: https://etherscan.io/address/0xa62f9b597225779b430024398b70374e8468ce14#code
  proxy_of: '0xa62f9b597225779b430024398b70374e8468ce14'
  copies: 2
  family: 55eca32f8ce54900cb6781b7bb1b87fe
  upgradeable: 'no'
  admin: '0x1f22e4b065b2f15fed5be556dc0fa636048d29bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 43804
impact: liveness
action: Ask the oracle that holds the weather attester key to keep that account free of real code; this hook cannot
  take another key.
evidence_level: source
checks:
- id: submit
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/IMDWeather.sol
  lines:
  - 76
  - 77
  has: Anyone may relay a valid answer
  says: anyone may relay a signed weather report to submitWeather
  for:
  - what
- id: ecdsa
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/IMDWeather.sol
  line: 93
  has: if (ECDSA.recover(weatherDigest(a), signature) != weatherAttester) revert InvalidWeatherSigner();
  says: the report is accepted only if the ECDSA signer is weatherAttester
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/IMDWeather.sol
  line: 10
  has: address public immutable weatherAttester;
  says: the attester key is an immutable of the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: newer
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/IMDWeather.sol
  line: 92
  has: if (observation <= s.observedAt) revert OldWeather();
  says: each accepted report must carry a newer observation than the stored one
  for:
  - evidence-3
  - what
- id: oracle
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/IMDWeather.sol
  line: 8
  has: IMD is a trusted attester
  says: the source names the attester as an outside oracle, IMD
  for:
  - action
- id: burn-fixed
  source: '0xa62f9b597225779b430024398b70374e8468ce14'
  file: src/legacy/privacy/FeeLpRewardsHook.sol
  lines:
  - 112
  - 113
  has: return 1_500;
  says: the burn fee is a constant 1,500 pips, not the weather-based rate
  for:
  - what
- id: attester
  call: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  fn: weatherAttester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: the attester key the hook checks
  for:
  - evidence-1
- id: state
  storage: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  slot: '0xfabd5ff66a0012e8cfd3120a82be7ed2b70ee7f379aae23ae9c34d9a27715d8d'
  is: '0x00000000000000000000000000000000000000006aca7ac8000000006aca2668'
  says: the stored report has observation time 0x6aca2668 and validity end 0x6aca7ac8
  for:
  - evidence-3
  - what
- id: last-log
  logs: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  topic: '0x83431d06fd944ea04829e587022035635820ebbceae10e2599f10854785cb0b8'
  from: 26160000
  to: 26161999
  min: 1
  has: 6aca2668
  says: a WeatherAccepted event with observation time 0x6aca2668, the stored one, is in this range
  for:
  - evidence-3
  - what
- id: last-tx
  tx: '0xc7942c76b28bfe8f9d84ceb114feb1c1fb6f766c68421a2ee7376a9bdfe5e598'
  to: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  ok: true
  says: the transaction of block 26,161,895 called the hook and succeeded
  for:
  - evidence-3
- id: admin-slot
  storage: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001f22e4b065b2f15fed5be556dc0fa636048d29bc'
  says: the proxy's admin is 0x1f22e4b065b2f15fed5be556dc0fa636048d29bc
  for:
  - evidence-2
  - justification
  - upgradeable
- id: admin-only
  source: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  lines:
  - 95
  - 100
  has: if (msg.sender == _proxyAdmin()) {
  says: only the proxy admin can reach the upgrade
  for:
  - evidence-2
  - justification
  - upgradeable
- id: upgrade-owner
  source: '0x37bfb8ac7c960e558657871d41ca70e07e7dbfff'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 42
  has: ) public payable virtual onlyOwner {
  says: the ProxyAdmin upgrades only on its owner's call
  for:
  - evidence-2
  - justification
  - upgradeable
  - what
- id: upgrade-sel
  selector: '0x1f22e4b065b2f15fed5be556dc0fa636048d29bc'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin contract has the ProxyAdmin upgrade function
  for:
  - evidence-2
  - upgradeable
- id: owner-zero
  call: '0x1f22e4b065b2f15fed5be556dc0fa636048d29bc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the ProxyAdmin's owner is the zero address
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37bfb8ac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card is marked confirmed but states no whose backed by a check; add a whose with a
    check or keep the card a candidate'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17), INFORMATIONAL: ProtectedHook submitWeather accepts only an immutable
    ECDSA attester; the ProxyAdmin owner is zero, so no upgrade. Refuter''s only objection was an empty whose; at
    value.usd 0 it may stay empty (#2573).'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9e8babbe930c9620571a56c7f096ff51180a3ef3f110ab4e5261b1ddf905b09f"
related: []
---

## What happens

This Uniswap v4 hook stores a weather report anyone relays if one fixed attester key signed it with ECDSA; its fees no longer read that report. If that key's account takes real code, reports are refused, and nobody can replace the key. None has been accepted since block 26,161,895.

## Evidence

- [submitWeather](https://etherscan.io/address/0xa62f9b597225779b430024398b70374e8468ce14#code) requires the ECDSA signer to be the immutable weatherAttester, 0x5598aa9146215bc13eb26f2c692ad1461fd32982.
- The [proxy admin](https://etherscan.io/address/0x1f22e4b065b2f15fed5be556dc0fa636048d29bc) can upgrade only on its owner's call, and its owner is the zero address.
- The [last accepted report](https://etherscan.io/tx/0xc7942c76b28bfe8f9d84ceb114feb1c1fb6f766c68421a2ee7376a9bdfe5e598) is in block 26,161,895.

## Reviewer notes

### Mechanism

The proxy 0x37bfb8ac7c960e558657871d41ca70e07e7dbfff delegates to ProtectedHook at 0xa62f9b597225779b430024398b70374e8468ce14, which inherits IMDWeather. submitWeather (IMDWeather lines 77-103) checks the attestation fields and that the observation is newer than the stored one (line 92), then requires ECDSA.recover of the EIP-712 digest to equal weatherAttester (line 93), an immutable set in the constructor (line 10) and pinned by ProtectedHook to 0x5598aa9146215bc13eb26f2c692ad1461fd32982 (line 60). One key decides; no ERC-1271 branch. The accepted report only sets the weather slot; FeeLpRewardsHook overrides BURN_FEE_PIPS to a constant 1,500 (lines 112-114), so the fee path no longer reads it. The proxy's admin is the ProxyAdmin 0x1f22e4b065b2f15fed5be556dc0fa636048d29bc (EIP-1967 admin slot), the only caller that can upgrade (TransparentUpgradeableProxy line 96); its upgradeAndCall is onlyOwner (ProxyAdmin line 42) and its owner is zero, so the implementation and its immutable key cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an attester with code: line 93 uses ECDSA.recover alone.
- Ruled out: an upgrade: the ProxyAdmin's owner reads as the zero address at the block, so upgradeAndCall cannot be called.
- Ruled out: a fee effect: BURN_FEE_PIPS is fixed at 1,500 in this code, so a refused report changes no fee here; whether any outside contract reads weatherState() was not checked.
- Ruled out: the attester's state: 0x5598aa9146215bc13eb26f2c692ad1461fd32982 has no code and nonce 0 at the block, a key that signs off chain.
- Ruled out: a change of code through the hook's own delegate-calls: they go only to the processors 0x271f808cb55c7cbbb3d4df0da075def9ae5f7340 and 0x51629bca14098a4f1ad77cd7e85212d67349823d, whose addresses and code hashes ProtectedHook pins (lines 69-73).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
