---
id: relaycontract-f90bbf5d-fixed-signer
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
  address: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  name: RelayContract
  code: verified
  code_url: https://etherscan.io/address/0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c#code
  copies: 5074
  family: fe57b600c32505cc9ff2679aa59b968b
  upgradeable: 'no'
value:
  usd: 3194
  basis: held
activity: {}
impact: funds-locked
action: Have the controller sign a transfer of the wallet's funds out before moving its account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  file: src/RelayContract.sol
  line: 55
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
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
  source: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  file: src/RelayContract.sol
  line: 104
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - action
  - what
- id: once
  source: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  file: src/RelayContract.sol
  line: 117
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl
  call: '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  fn: controller()(address)
  is: '0xE9FbD763c996eBC5ECA1DEfcFeC0a9f5DBb85679'
  says: the controller is set at the block
  for:
  - justification
  - what
- id: ctrlcode
  code: '0xe9fbd763c996ebc5eca1defcfec0a9f5dbb85679'
  is: empty
  says: the controller's account has no code at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c'
  is: '1770000000000000000'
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
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction (RelayContract.sol:88-112) sends value only if ecrecover equals the stored controller (55,60); setController (117) works once; no other exit exists."
  claims: "18624bc4fd1f6d8ee4f6cdda1aa402083f7c8e87ed66b469fdfe524f45bf81db"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s ETH is its controller''s, the only key it trusts (RelayContract.sol:55,60); executeTransaction is open to any caller (88-112), so the migrated controller sends the transaction itself, its own wallet vouches first, and the full-gas call (104) has no 2,300-gas push; relayers sent past calls, and nothing else gates the exit.'
related: []
---

## What happens

The wallet runs any call, ETH included, only when the stored controller's ECDSA signature recovers. The controller was set once and cannot be replaced; the contract has no upgrade. If the controller's account takes real code, the wallet's 1.77 ETH lock.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0xf90bbf5d9bcf95ce5aa5c28ce175541a288b599c#code) requires the controller's ECDSA signature for every call; setController sets it only while unset.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 88-112), callable by anyone, runs to.call.value(value)(data) only if isVerifiedController returns true. isVerifiedController (38-61) requires the named signer to equal the stored controller (line 55) and the ecrecover of the prefixed hash of (to, data, value) to equal it (line 60). setController (114-123) sets the controller only when the caller is the initializer and the controller is still zero (line 117); at the block the controller is set to an account with no code. The contract has no other way to send value; it accepts ETH through its payable fallback (line 132).

### Checks

- Header facts: this address alone, at block 26,438,999; 5,074 addresses run this code.
- Ruled out: a rotation path: setController works only while the controller is zero (line 117), and it is set at the block.
- Ruled out: an ERC-1271 path or a direct call by the controller: executeTransaction always goes through ecrecover (lines 55-60).
- Ruled out: an upgrade: the contract has no delegatecall or proxy (source, 133 lines).
- Ruled out: this address's code hash differs from the parent card's contract; its own verified source was read, not the parent's.
- Ruled out: state: the ETH balance was 104.3 ETH at block 20,000,000 and is 1.77 ETH at the block, so the wallet has been used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
