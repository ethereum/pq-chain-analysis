---
id: allocatedcrowdsale-d2cd43c4-rotate-signer-before-migrating
format: 2
title: A signer set for this dormant token sale stops counting under real code
status: confirmed
severity: INFORMATIONAL
justification: No signer is set today; one the owner sets later stops counting if it takes real code, and the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  name: AllocatedCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa#code
  copies: 1
  admin: '0x001349c512ec5798bc018b8757c4cedcefbfa1de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRequireSignedAddress before its account takes real code, if the sale reopens
  with signed buying.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  file: AllocatedCrowdsale.sol
  lines:
  - 628
  - 630
  has: if (ecrecover(hash, v, r, s) != signerAddress) throw;
  says: a signed purchase recovers the signer and must match the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  file: AllocatedCrowdsale.sol
  lines:
  - 702
  - 704
  has: signerAddress = _signerAddress;
  says: setRequireSignedAddress replaces the signer and sets whether signatures are required
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  file: AllocatedCrowdsale.sol
  line: 702
  has: function setRequireSignedAddress(bool value, address _signerAddress) onlyOwner {
  says: only the owner can set the signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  fn: owner()(address)
  is: '0x001349c512ec5798bc018b8757c4cedcefbfa1de'
  says: the owner who can set the signer
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x001349c512ec5798bc018b8757c4cedcefbfa1de'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x001349c512ec5798bc018b8757c4cedcefbfa1de'
  min: 5932
  says: the owner's key has sent thousands of transactions, so it is live
  for:
  - justification
- id: signer0
  call: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: reqfalse
  call: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  fn: requiredSignedAddress()(bool)
  is: false
  says: signed buying is not required at the block
  for:
  - what
- id: state
  call: '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  fn: getState()(uint8)
  is: 1
  says: the sale is in its Preparing state, so no purchase goes through
  for:
  - what
- id: pricing
  call: '0xc05f6b6ec994653a9fc8dc8eb27ec7cfb2f96cae'
  fn: isSane(address)(bool)
  args:
  - '0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa'
  is: false
  says: the sale's pricing strategy does not accept it, which keeps it preparing
  for:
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
- who: r-d2cd43c4, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: a dormant sale with no signer set; the live owner can set one and reopen it'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no signer is set and the sale is not open at the block; the live owner can set, replace and reopen: PQ-17, a dormant INFORMATIONAL notice."
  claims: "99070285c3af9199395ff979881a0546d9c0a044f9d11e59ede745e5388143df"
related: []
---

## What happens

This token sale can admit buyers by a signature over their address from a signer the owner sets. It is dormant: no signer is set, signing is not required, and the sale is not open. If reopened with a signer, it stops counting once its account takes real code; an EIP-7702 delegation still works.

## Evidence

- [investWithSignedAddress](https://etherscan.io/address/0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa#code) recovers the signer of the buyer's address and rejects any other than the stored signer.
- [setRequireSignedAddress](https://etherscan.io/address/0xd2cd43c4f6a6fa7bdfa44ee5bc486bae34f9a2aa#code) lets the owner require signatures and replace the signer; the signer reads zero at the block.

## Reviewer notes

### Mechanism

investWithSignedAddress (lines 628-633) hashes the buyer address with sha256, recovers it with ecrecover and throws unless the result equals the stored signerAddress; buyWithSignedAddress calls it for msg.sender. setRequireSignedAddress (lines 702-706, onlyOwner) sets both the requiredSignedAddress flag and signerAddress. When the flag is false, invest and buy (lines 647-685) admit buyers without any signature. At block 26,438,999 signerAddress is zero, requiredSignedAddress is false, and getState() returns 1 (Preparing) because the pricing strategy's isSane(this) answers false; endsAt is 1519750800 (February 2018). The owner, a live EOA with nonce 5932 and no code, can call setPricingStrategy, setEndsAt and setRequireSignedAddress, so the sale and its signed path can be reopened. investInternal sends the ETH on to the multisig wallet and takes tokens from the beneficiary by transferFrom, so the contract holds nothing by design.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: investWithSignedAddress has none (lines 628-633).
- Ruled out: the path closed for good: the signer is unset and the sale is not open, but the owner is a live EOA (nonce 5932, no code) that can set a new signer and reset the sale with onlyOwner setters.
- Ruled out: a fixed gas amount for the recovery: every CALL in the runtime code takes its gas from GAS, none from a constant 3,000.
- Ruled out: funds held: the contract holds no ETH and none of its sale token at the block; purchases forward ETH to the multisig and tokens come from the beneficiary.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
