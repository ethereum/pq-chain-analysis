---
id: relaycontract-1dc1711e-fixed-signer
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
  address: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x1dc1711e5f5ced72d72e952645eec804ec95243d#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 6208
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of the wallet's WETH out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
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
  source: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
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
  source: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  file: src/RelayContract.sol
  line: 103
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  file: src/RelayContract.sol
  line: 116
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  fn: controller()(address)
  is: '0x05f4dbbb4485011337a04146fbe40858d5c56585'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: ctrlcode
  code: '0x05f4dbbb4485011337a04146fbe40858d5c56585'
  is: empty
  says: the controller's account has no code at the block
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  is: '3440000000000000000'
  says: the wallet's WETH balance at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1dc1711e5f5ced72d72e952645eec804ec95243d'
  is: '0'
  says: the wallet holds no ETH at the block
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
  note: "tools/verify_card.py, another model, from --prepare: RelayContract.sol:54,59 require the stored controller's ECDSA signature; setController (116) works only while unset; no ERC-1271 or owner path; node checks pass."
  claims: "e448ea83327b7bf90a5abbaeffae3ee6ec94494232af65920262b86f7a4e3852"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: executeTransaction is public (RelayContract.sol 87-89), and the controller whose ECDSA signature it recovers in the same call is the wallet's one owner, who loses if it fails: the controller sends executeTransaction itself and its wallet vouches first; the call forwards all gas to a target the controller signs (line 103). Read by #3437."
related: []
---

## What happens

The wallet runs any call only when the stored controller's ECDSA signature recovers. Nothing can replace the controller once it is set. It holds 3.44 WETH and no ETH; the controller's account has no real code today.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x1dc1711e5f5ced72d72e952645eec804ec95243d#code) requires the controller's ECDSA signature for every call; setController, initializer-only, sets it once, while unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (37-60) requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController (113-122) sets the controller only when the caller is the initializer and the controller is still zero (line 116); at the block the controller is set, so no function can replace it. The wallet's WETH leaves only through a call it makes, so it needs that signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 116), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 54-59).
- Ruled out: an upgrade: the source has no delegatecall or proxy, and the facts read none.
- Ruled out: this address differs from the parent card's contract: its controller is another account, and it holds WETH, not ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
