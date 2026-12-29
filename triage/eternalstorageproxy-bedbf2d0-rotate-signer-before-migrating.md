---
id: eternalstorageproxy-bedbf2d0-rotate-signer-before-migrating
format: 2
title: Bridge proxy never set up; validators moving to real code could not sign
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code
  proxy_of: '0x1fe164132a01281d2261e77f5f603c04b78f5359'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b878ba97bae92fc0aa6133edbf2f58d52350d65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set up the bridge with validators that can be replaced, before relying on it.
evidence_level: source
checks:
- id: impl
  call: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  fn: implementation()(address)
  is: '0x1fe164132a01281d2261e77f5f603c04b78f5359'
  says: the proxy delegates to ForeignBridge 0x1fe16413
  for:
  - proxy_of
  - what
- id: slot8
  storage: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  slot: '0x8'
  is: '0x0000000000000000000000001fe164132a01281d2261e77f5f603c04b78f5359'
  says: the implementation slot holds the ForeignBridge address
  for:
  - evidence-3
  - proxy_of
  - what
- id: pimpl
  source: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  file: EternalStorageProxy.sol
  line: 59
  has: address _impl = implementation();
  says: the proxy's fallback delegates to its stored implementation
  for:
  - proxy_of
- id: pupgrade
  source: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  file: EternalStorageProxy.sol
  line: 248
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: owner
  call: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  fn: upgradeabilityOwner()(address)
  is: '0x5b878ba97bae92fc0aa6133edbf2f58d52350d65'
  says: the proxy owner is 0x5b878ba9
  for:
  - admin
  - upgradeable
- id: slot6
  storage: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  slot: '0x6'
  is: '0x0000000000000000000000005b878ba97bae92fc0aa6133edbf2f58d52350d65'
  says: the owner slot holds 0x5b878ba9
  for:
  - admin
- id: ownerlive
  nonce: '0x5b878ba97bae92fc0aa6133edbf2f58d52350d65'
  min: 789
  says: the owner is an account that has sent transactions
  for:
  - admin
  - upgradeable
- id: version
  storage: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy is at version 1: one upgrade'
  for:
  - evidence-3
- id: upgtx
  tx: '0xfdd5fb104582e0d11e2abedcbbbe8aaa34d0420e1da482b0067154ecff74f172'
  to: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  ok: true
  says: the upgrade transaction to the proxy, block 11,050,945 (October 2020), succeeded
  for:
  - evidence-3
- id: init
  call: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  fn: isInitialized()(bool)
  is: false
  says: the bridge has never been set up
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vc
  call: '0xbedbf2d05237af8595039760d14fec731c78ac62'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator contract is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbedbf2d05237af8595039760d14fec731c78ac62'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: fbsubmit
  source: '0x1fe164132a01281d2261e77f5f603c04b78f5359'
  file: ForeignBridge.sol
  line: 520
  has: function submitSignature(bytes signature, bytes message) external onlyValidator {
  says: a validator submits its withdrawal signature
  for:
  - evidence-1
  - what
- id: fbrecover
  source: '0x1fe164132a01281d2261e77f5f603c04b78f5359'
  file: ForeignBridge.sol
  line: 523
  has: require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message));
  says: the signature must recover to the validator sending it
  for:
  - evidence-1
  - justification
  - what
- id: fbecrecover
  source: '0x1fe164132a01281d2261e77f5f603c04b78f5359'
  file: ForeignBridge.sol
  line: 137
  has: return ecrecover(hashMessage(message), uint8(v), r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bedbf2d0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL, dormant: nothing has been set up here and no validator contract is set,
    so the signed path does not run today; a dormant notice, not a removal, as the lead ruled for a proxy in this
    state. Refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ForeignBridge.sol:523 requires msg.sender to equal a plain ecrecover (line 137); node reads isInitialized false and validatorContract zero, so the card's dormant state holds"
  claims: "911848669c3c4dbbe73d14dfb30d99f4cc348a1dcc6185868efdf1017895c941"
related: []
---

## What happens

This bridge proxy's validators submit withdrawal signatures that must recover with ECDSA to the sender's own address. It has never been set up: no validator contract is set and it holds no ETH. A validator whose account takes real code could not submit; an EIP-7702 delegation keeps working.

## Evidence

- [submitSignature](https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code) requires the signature to recover with ECDSA to the validator that sends it.
- [The proxy](https://etherscan.io/address/0xbedbf2d05237af8595039760d14fec731c78ac62#readProxyContract) reports isInitialized false and no validator contract.
- [Its one upgrade](https://etherscan.io/tx/0xfdd5fb104582e0d11e2abedcbbbe8aaa34d0420e1da482b0067154ecff74f172), in October 2020, pointed it at the bridge code.

## Reviewer notes

### Mechanism

The proxy delegates every call to the address in its implementation slot (slot 8), ForeignBridge 0x1fe16413. submitSignature (lines 520-549) is onlyValidator (lines 312-315: validatorContract().isValidator(msg.sender)) and requires msg.sender to equal Message.recoverAddressFromSignedMessage (line 523), a plain ecrecover (line 137). Once enough validators have submitted, it emits CollectedSignatures for relay to the other chain. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a validator fails at line 523. deposit (lines 485-512) is onlyValidator with no recovery. The validator contract is read from eternal storage and written only by initialize (lines 365-388). At the block isInitialized() is false and validatorContract() is zero, so no validator can call either function. The proxy owner 0x5b878ba9 is an account with 789 sent transactions; upgradeTo (proxy line 248) is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: submitSignature has none (lines 520-523).
- Ruled out: hasEnoughValidSignatures (lines 147-166) recovers a list of signatures, but no function of this bridge calls it.
- Ruled out: a rated issue: nothing here fails under the change with nobody migrating, since no validator is set and the bridge has no gas amount fixed for the recovery (line 137 is a plain ecrecover).

### Questions

- Holdings of tokens outside the priced list were not read (no list of tokens it received was available); only ETH and the priced tokens are shown to be zero.
- Can the validators be replaced by a direct call? No validator contract is set at the block, so there is no call to run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: no validator contract is set at the block, so no replacing call could be run. Moved from `fixed/` to `triage/`.
