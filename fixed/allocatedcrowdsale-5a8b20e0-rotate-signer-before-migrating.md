---
id: allocatedcrowdsale-5a8b20e0-rotate-signer-before-migrating
format: 2
title: Crowdsale buyer-approval signer must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: a signer the owner sets stops counting once its account takes real code; the owner can replace
  it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  name: AllocatedCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1#code
  copies: 4
  family: 49fcbd585aa98eae35fb2930068f2639
  admin: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account takes real code, replace that signer with setRequireSignedAddress.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  file: AllocatedCrowdsale.sol
  line: 439
  has: if (ecrecover(hash, v, r, s) != signerAddress) throw;
  says: the approval is recovered with ecrecover and must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  file: AllocatedCrowdsale.sol
  lines:
  - 536
  - 538
  has: function setRequireSignedAddress(bool value, address _signerAddress) onlyOwner {
  says: setRequireSignedAddress, owner only, writes the flag and the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invest-src
  source: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  file: AllocatedCrowdsale.sol
  lines:
  - 456
  - 459
  has: if(requiredSignedAddress) throw;
  says: plain invest is refused only while the flag or the customer-id rule is on
  for:
  - what
- id: halt-guard
  source: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  file: AllocatedCrowdsale.sol
  line: 351
  has: stopInEmergency private
  says: every investment path runs investInternal, which stops while halted
  for:
  - notes
- id: ends-src
  source: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  file: AllocatedCrowdsale.sol
  lines:
  - 562
  - 567
  has: function setEndsAt(uint time) onlyOwner {
  says: setEndsAt, owner only, sets a new end time in the future
  for:
  - notes
- id: owner
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: owner()(address)
  is: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  min: 411
  says: the owner has sent at least 411 transactions
  for:
  - notes
- id: signer-zero
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the signer is unset (zero) at the block
  for:
  - evidence-2
  - what
- id: flag-off
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: requiredSignedAddress()(bool)
  is: false
  says: signed approval is not required at the block
  for:
  - what
- id: custid-off
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: requireCustomerId()(bool)
  is: false
  says: a customer id is not required at the block
  for:
  - what
- id: halted
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: halted()(bool)
  is: false
  says: the sale is not halted at the block
  for:
  - notes
- id: state
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: getState()(uint8)
  is: 4
  says: the sale state is 4 (Success), not Funding
  for:
  - evidence-2
  - what
- id: ends
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: endsAt()(uint256)
  is: 1499652000
  says: the sale end time is 1499652000, in July 2017
  for:
  - evidence-2
  - what
- id: signed-reverts
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1a49803b00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a call of investWithSignedAddress reverts at the block
  for:
  - what
- id: set-owner
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  from: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  data: '0xed68ff2c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: the owner can set a new signer with setRequireSignedAddress
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xed68ff2c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  reverts: true
  says: setRequireSignedAddress from another account reverts
  for:
  - action
  - what
- id: ends-owner
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  from: '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  data: '0x6e50eb3f00000000000000000000000000000000000000000000000000000000713fb300'
  is: 0x
  says: the owner can set the end time to 2030 with setEndsAt
  for:
  - what
- id: ends-other
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x6e50eb3f00000000000000000000000000000000000000000000000000000000713fb300'
  reverts: true
  says: setEndsAt from another account reverts
  for:
  - what
- id: ends-slot
  storage: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  slot: 8
  is: '0x000000000000000000000000000000000000000000000000000000005962dfa0'
  says: slot 8 holds endsAt (1499652000)
  for:
  - notes
- id: reopens
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  data: '0x1865c57d'
  override:
    '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x00000000000000000000000000000000000000000000000000000000713fb300'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: with endsAt set to 2030 (slot 8), getState reads 3 (Funding)
  for:
  - what
- id: gas
  bytecode: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  has: 6161da5a03f1
  says: the precompile calls pass the gas left minus 25,050, not a constant
  for:
  - notes
- id: no-1271
  bytecode: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: ppt
  call: '0xd4fa1460f537bb9085d22c7bccb5dd450ef28e3a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  is: 0
  says: the contract holds none of its sale token
  for:
  - notes
- id: token
  call: '0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1'
  fn: token()(address)
  is: '0xd4fa1460f537bb9085d22c7bccb5dd450ef28e3a'
  says: the sale token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5a8b20e0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AllocatedCrowdsale, a 2017 sale whose signer is unset; its live owner can reopen it and set one.
    PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed investing needs ecrecover to equal the signer the owner sets; unset today and the sale ended in 2017, as the checks show; the live owner can reopen and replace: dormant notice."
  claims: "9e182d6a3e0d7e0d626a5cefd51be27b48d18cfb77cc09409cf213b89bb48a0f"
related: []
---

## What happens

Buyers can invest with an ECDSA approval from a signer the owner sets and can replace. Dormant: the signer is unset and the sale ended in July 2017; the owner can reopen it with a new end time. Today plain invest needs no approval.

## Evidence

- [investWithSignedAddress](https://etherscan.io/address/0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1#code) compares the ecrecover result with signerAddress, which the owner sets with setRequireSignedAddress.
- [Read Contract](https://etherscan.io/address/0x5a8b20e070e82b4e3fb97ecbd71b587a74f2ecc1#readContract): signerAddress is zero and getState is 4 (Success); the sale ended in July 2017.

## Reviewer notes

### Mechanism

investWithSignedAddress hashes the buyer address with sha256, recovers it with ecrecover and throws unless the result equals signerAddress (line 439), then runs investInternal, which carries stopInEmergency (line 351) and needs state PreFunding or Funding. buyWithSignedAddress calls it for msg.sender. setRequireSignedAddress (onlyOwner, lines 536-538) writes the flag and the signer together. At the block signerAddress is zero, requiredSignedAddress and requireCustomerId are false, halted is false and getState is 4 (Success): endsAt is 1499652000 (July 2017). A call of investWithSignedAddress reverts. The owner, an account without code that has sent transactions, can call setEndsAt with a future time (lines 562-567); with endsAt in 2030 getState reads 3 (Funding), since the finalize agent and pricing are sane and the beneficiary's allowance to the sale is not used up. setRequireSignedAddress and setEndsAt revert from another account.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: both precompile calls pass the gas left minus 25,050 (bytecode 6161da5a03f1), not a constant.
- Ruled out: an ERC-1271 path for a signer with real code: the selector 0x1626ba7e is absent from the code, and the signed function has none (line 439).
- Ruled out: held value: the contract holds no ETH and none of its sale token (PPT) at the block; tokens move from the beneficiary by transferFrom.
- Ruled out: the dossier names no copies of this code to compare; the row's note speaks of 3 more addresses running it, which are not listed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
