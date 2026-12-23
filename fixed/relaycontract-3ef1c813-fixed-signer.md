---
id: relaycontract-3ef1c813-fixed-signer
format: 2
title: RelayContract wallet locks its WETH if its one controller takes real code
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
  address: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 226451
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of the wallet's WETH out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 54
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - action
  - evidence-1
  - what
- id: rec
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 59
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - action
  - evidence-1
  - what
- id: exec
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 103
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 116
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  fn: controller()(address)
  is: '0xE3b713228e4ae0c21a283b9aec7956Ec7e54A87D'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: ctrlcode
  code: '0xe3b713228e4ae0c21a283b9aec7956ec7e54a87d'
  is: empty
  says: the controller's account has no code at the block
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  is: '125488001000000000000'
  says: the wallet's WETH balance at the block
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
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction (RelayContract.sol:87) runs calls only if the stored controller signs; setController (116) is one-shot; no ERC-1271, delegatecall or other asset path in source."
  claims: "f543c122ab3c68eb3411d099d8edcf954d788f8cf02e56c0f56625ea11fc855f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: executeTransaction is public (RelayContract.sol 87-89), and the controller whose ECDSA signature it recovers in the same call is the wallet's one owner, who loses if it fails: the controller sends executeTransaction itself and its wallet vouches first; the call forwards all gas to a target the controller signs (line 103). Read by #3437."
related: []
---

## What happens

The wallet runs any call only when its stored controller's ECDSA signature recovers. The controller was set once and nothing can replace it. The controller's account has no real code today. If it takes real code, the wallet's 125.5 WETH lock.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606#code) requires the controller's ECDSA signature for every call; setController, initializer-only, sets the controller once, while it is unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (37-60) requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController (113-122) works only for the initializer while the controller is zero (line 116); at the block the controller is set and has no code. The contract has no delegatecall and no other way to move assets. It holds WETH, moved by a call signed by the controller.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 116), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 54-59).
- Ruled out: an upgrade: the source has no delegatecall and no proxy code; the address is the same code as another copy's.
- Ruled out: the controller has sent no transaction at the block (nonce 0), so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
