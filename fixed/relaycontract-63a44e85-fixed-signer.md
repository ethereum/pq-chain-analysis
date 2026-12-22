---
id: relaycontract-63a44e85-fixed-signer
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
  address: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0x63a44e85f452dceaf77be48e0992725e8ad65d17#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 2849
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a call moving the wallet's WETH out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  file: src/RelayContract.sol
  line: 55
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  file: src/RelayContract.sol
  line: 60
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  file: src/RelayContract.sol
  line: 104
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  file: src/RelayContract.sol
  line: 117
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  fn: controller()(address)
  is: '0x1f599Ab187883A0b54bD2aB81272b49E03212a3f'
  says: the controller is set at the block
  for:
  - action
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63a44e85f452dceaf77be48e0992725e8ad65d17'
  is: '1579000000000000000'
  says: the wallet's WETH balance at the block
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction (RelayContract.sol:88-112) moves funds only via ecrecover == stored controller (55,60); setController (117) sets it once; no ERC-1271, owner or timed exit exists."
  claims: "9b3110bee0f71f8e43f22eb69c8a09ce5edbe6e67e02213ff59449776eef6452"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s WETH is its controller''s, the only key it trusts (RelayContract.sol:55,60); executeTransaction is open to any caller (88-112), so the migrated controller sends the transaction itself, its own wallet vouches first, and the call (104) moves WETH with all gas; relayers sent past calls, and nothing else gates the exit.'
related: []
---

## What happens

The wallet runs a call only when its stored controller's ECDSA signature recovers. The controller was set once and nothing replaces it. If the controller's account takes real code, the wallet's 1.579 WETH lock.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x63a44e85f452dceaf77be48e0992725e8ad65d17#code) requires the controller's ECDSA signature for every call; setController, open only to the initializer, sets it only while unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 88-112), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController requires the named signer to equal the stored controller (line 55) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 60). setController sets the controller only when the caller is the initializer and the controller is still zero (line 117). At the block the controller is 0x1f599ab1...2a3f, an account with no code and nonce 0, and the contract holds 0 ETH and 1.579 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 117), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 55-60).
- Ruled out: a different controller from the parent card's: this address has its own controller and holds WETH, not ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
