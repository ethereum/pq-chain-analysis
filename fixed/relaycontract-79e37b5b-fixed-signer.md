---
id: relaycontract-79e37b5b-fixed-signer
format: 2
title: RelayContract wallet locks its DAI if its one controller takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the controller moves its own account to real code; the controller is set once and
  nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 1997
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of the wallet's funds out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  file: src/RelayContract.sol
  lines:
  - 54
  - 55
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  file: src/RelayContract.sol
  lines:
  - 59
  - 60
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  file: src/RelayContract.sol
  lines:
  - 103
  - 104
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  file: src/RelayContract.sol
  lines:
  - 116
  - 117
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  fn: controller()(address)
  is: '0xB8E4d8B812d791a4580FaE0DEFb8362a2656CC73'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: ctrl-eoa
  code: '0xb8e4d8b812d791a4580fae0defb8362a2656cc73'
  is: empty
  says: the controller is an account with no code
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da'
  is: '1998212750000000000000'
  says: the wallet holds 1,998 DAI at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 54/59/116 show a once-set controller whose ECDSA signature gates every call; no ERC-1271, delegatecall, owner or exit path, and 1,998 DAI is held."
  claims: "6a1654513666d0ab5f2629a80cbc3ba9931c0930869f60285602ced16cfb8e83"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s DAI is its controller''s, the only key it trusts (RelayContract.sol:54,59); executeTransaction is open to any caller (87-110), so the migrated controller sends the transaction itself, its own wallet vouches first, and the call (103) moves DAI with all gas; relayers sent past calls, and nothing else gates the exit.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and node confirm every call needs the once-set controller's ecrecover and 1,998 DAI is held; executeTransaction is open to any caller, so the migrated controller can send it and vouch: fixed/."
  claims: "e2666ab3ec7a6883d7002fd6d4e7a2c64ca3c056c548bc86a72b6d2baa2b1260"
related: []
---

## What happens

The wallet runs any call only when its one controller's ECDSA signature recovers. The controller was set once and cannot be replaced; the contract has no upgrade. If the controller's account takes real code, the wallet's 1,998 DAI lock.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x79e37b5b9b78cbbbb18c3da32da9271ddd7154da#code) requires the controller's ECDSA signature for every call; setController, open only to the initializer, sets the controller only while it is unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (37-60) requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController (113-122) works only for the initializer while the controller is zero (line 116); the controller is set at the block and is an account with no code, so no function replaces it. The code has no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 116), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 54-59).
- Ruled out: other copies of this code (same code hash) hold their own controller and funds; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #4148: the source checks cite two-line ranges, because Routescan's copy of the source has one more line at the top than Etherscan's.
