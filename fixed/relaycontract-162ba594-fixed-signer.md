---
id: relaycontract-162ba594-fixed-signer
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
  address: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x162ba594bffd6f6d6b8e0bfc5d465497d161a194#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 11380
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of the wallet's funds out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  file: src/RelayContract.sol
  line: 55
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  file: src/RelayContract.sol
  line: 60
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  file: src/RelayContract.sol
  line: 104
  has: if (to.call.value(value)(data)) {
  says: a verified transaction sends value and data to any address
  for:
  - action
  - what
- id: once
  source: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  file: src/RelayContract.sol
  line: 117
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: assign
  source: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  file: src/RelayContract.sol
  line: 118
  has: controller = candidate;
  says: this is the only assignment of the controller
  for:
  - justification
  - what
- id: ctrl
  call: '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  fn: controller()(address)
  is: '0x39a66946b7e352761fb1ae48efba7d5dafc71e61'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: ctrl-eoa
  code: '0x39a66946b7e352761fb1ae48efba7d5dafc71e61'
  is: empty
  says: the controller is an account with no code at the block
  for:
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  is: '6306000000000000000'
  says: the wallet's WETH balance at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x162ba594bffd6f6d6b8e0bfc5d465497d161a194'
  is: '0'
  says: the wallet's ETH balance at the block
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
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction (RelayContract.sol:87-110) needs the stored controller's ECDSA signature (line 54, 59); setController (116) sets it once; no ERC-1271, owner or timed exit."
  claims: "bd2a4baae99f980859213dd9fb70198d0b19cf69dc94e3655ccb4b2e924ae2da"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: executeTransaction is public (RelayContract.sol 88-90), and the controller whose ECDSA signature it recovers in the same call is the wallet's one owner, who loses if it fails: the controller sends executeTransaction itself and its wallet vouches first; the call forwards all gas to a target the controller signs (line 104). Read by #3437."
related: []
---

## What happens

The wallet makes any call only on the stored controller's ECDSA signature. The controller is set once and nothing replaces it. It holds 6.3 WETH and no ETH; if the controller takes real code, they are locked.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x162ba594bffd6f6d6b8e0bfc5d465497d161a194#code) requires the controller's ECDSA signature for every call; setController, open only to the initializer, sets the controller once.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (37-60) requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController (113-122) sets the controller only when the caller is the initializer and the controller is still zero (line 116); the controller is set at the block and has no code. This address runs the same code as the parent card's contract but has its own controller and holdings.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: controller is assigned only at line 117, behind the zero check at line 116.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 54-59).
- Ruled out: other copies (5,074 addresses run this code) are separate cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
