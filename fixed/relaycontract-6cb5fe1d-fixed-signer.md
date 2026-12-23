---
id: relaycontract-6cb5fe1d-fixed-signer
format: 2
title: RelayContract wallet locks its ETH if its one controller takes real code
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
  address: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 10292
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the controller sign a transfer of the wallet's funds out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  file: src/RelayContract.sol
  line: 54
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  file: src/RelayContract.sol
  line: 59
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  file: src/RelayContract.sol
  line: 103
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  file: src/RelayContract.sol
  line: 116
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  fn: controller()(address)
  is: '0x4fa66cdf24716edd855eee0e2525d09177d81c91'
  says: the controller is set at the block
  for:
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69'
  is: '5703227644562721330'
  says: the wallet's ETH balance at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6cb5fe1d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: setController requires no signature (initializer-only, while unset); the bullet should
    say isVerifiedController requires the controller''s ECDSA signature and setController, initializer-only, sets
    the controller only while unset (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RelayContract wallet (5.7 ETH; 5,074 addresses run this code): every call it makes needs the stored
    controller''s ECDSA signature, and the controller, set once by the initializer, cannot be replaced; no upgrade,
    no ERC-1271. INFORMATIONAL PQ-17, moved to fixed-signer (nothing replaces the key), funds-locked if the controller
    migrates unprepared. The refuter''s one objection (setController takes no signature) is fixed in evidence-1;
    its other reads held.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: executeTransaction is public (RelayContract.sol 87-89), and the controller whose ECDSA signature it recovers in the same call is the wallet's one owner, who loses if it fails: the controller sends executeTransaction itself and its wallet vouches first; the call forwards all gas to a target the controller signs (line 103). Read by #3437."
related: []
---

## What happens

The wallet runs any call (ETH included) only when the stored controller's ECDSA signature recovers. The controller was set once and cannot be replaced; the contract has no upgrade. If the controller's account takes real code, the wallet's 5.7 ETH lock.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x6cb5fe1d0b5adf12362b0fbb203b0a7898c7ec69#code) requires the controller's ECDSA signature for every call the wallet makes; setController, open only to the initializer, sets the controller once, while it is unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (37-60) requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController (113-122) sets the controller only when the caller is the initializer and the controller is still zero (line 116); at the block the controller is 0x4fa66cdf…1c91, an account with no code, so no function can replace it. The contract has no other way to send value; it accepts ETH through its payable fallback (line 131).

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 116), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 54-59).
- Ruled out: an upgrade: the contract has no delegatecall or proxy (source, 132 lines).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
