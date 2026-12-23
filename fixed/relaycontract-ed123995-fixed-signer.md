---
id: relaycontract-ed123995-fixed-signer
format: 2
title: RelayContract wallet locks what it holds if its one controller takes real code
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
  address: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0xed12399571c2d8f7fb7db7ee050ba996e5554592#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of whatever the wallet holds out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
  file: src/RelayContract.sol
  line: 54
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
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
  source: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
  file: src/RelayContract.sol
  line: 103
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
  file: src/RelayContract.sol
  line: 116
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
  fn: controller()(address)
  is: '0x3182d88cf822d80742741Bf29BD54708Ce20C14E'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed12399571c2d8f7fb7db7ee050ba996e5554592'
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
  note: "tools/verify_card.py, another model, from --prepare: RelayContract.sol 54/59/103/116: only the stored controller's ECDSA signature runs calls; setController works only while unset; no ERC-1271, owner or exit path."
  claims: "896ab4bc202d34afe921937bbd3851e7be9b22b34f5ff0b43f3efebdac0b22e3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: executeTransaction is public (RelayContract.sol 87-89), and the controller whose ECDSA signature it recovers in the same call is the wallet's one owner, who loses if it fails: the controller sends executeTransaction itself and its wallet vouches first; the call forwards all gas to a target the controller signs (line 103). Read by #3445."
related: []
---

## What happens

The wallet runs a call (ETH included) only when the stored controller's ECDSA signature recovers. The controller was set once and nothing replaces it. At the block the wallet holds no ETH.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0xed12399571c2d8f7fb7db7ee050ba996e5554592#code) requires the controller's ECDSA signature for every call; setController, open only to the initializer, sets it only while unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87-110), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController is true. That function requires the named signer to equal the stored controller (line 54) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 59). setController sets the controller only when the caller is the initializer and the controller is zero (line 116). The payable fallback accepts ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 116), and it is set at the block
- Ruled out: an ERC-1271 path or direct call by the controller: executeTransaction always goes through ecrecover
- Ruled out: same code as the parent card relaycontract-6cb5fe1d (code bytes equal); this address holds no ETH, the parent holds 5.7 ETH

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
