---
id: mintedverseteddies-5c0c047a-rotate-signer-before-migrating
format: 2
title: Voucher signer must be handed over before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A voucher must recover to the owner; the owner can hand ownership over before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  name: MintedVerseTeddies
  code: verified
  code_url: https://etherscan.io/address/0x5c0c047a4e25c0000e3b567b4127acc19336443c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf55042e5ebf6c229ade2bf30461cdbf60b7c0a41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: contracts/MintedVerseTeddies.sol
  line: 16
  has: contract MintedVerseTeddies is
  says: the contract's declared name
  for:
  - name
- id: recover
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: contracts/MintedVerseTeddies.sol
  lines:
  - 433
  - 436
  has: ECDSA.recover(digest, voucher.signature)
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: contracts/MintedVerseTeddies.sol
  line: 200
  has: require(owner() == signer
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: claim-guard
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: contracts/MintedVerseTeddies.sol
  line: 196
  has: require(CLAIM_ENABLED
  says: safeMintVoucher requires the claim flag
  for:
  - notes
- id: claim-setter
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: contracts/MintedVerseTeddies.sol
  line: 289
  has: function setClaimEnabled(bool claimEnabled) external onlyOwner
  says: the owner sets the claim flag
  for:
  - evidence-2
- id: claim
  call: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  fn: CLAIM_ENABLED()(bool)
  is: false
  says: the claim flag reads false
  for:
  - what
- id: supply
  call: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: owner
  call: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  fn: owner()(address)
  is: '0xf55042e5ebf6c229ade2bf30461cdbf60b7c0a41'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0xf55042e5ebf6c229ade2bf30461cdbf60b7c0a41'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: transfer
  source: '0x5c0c047a4e25c0000e3b567b4127acc19336443c'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.6.0/contracts/access/Ownable.sol
  line: 62
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to a new address
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5c0c047a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A voucher must recover to the owner; the owner can hand ownership over before
    its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMintVoucher (sol:191-200) recovers via ECDSA (433-436) and requires owner()==signer; CLAIM_ENABLED false, supply 0 and owner code empty were read, so the dormant state is stated."
  claims: "672fdc4acbf84bc46971a79ed8ec01bbdecee3dad7c893b724c81cfadf49f7e6"
related: []
---

## What happens

safeMintVoucher recovers a voucher's signature with ECDSA and requires the recovered address to equal owner(). At the block the claim flag reads false, total supply reads 0, and the owner's account holds no code.

## Evidence

- [safeMintVoucher](https://etherscan.io/address/0x5c0c047a4e25c0000e3b567b4127acc19336443c#code) compares the recovered address with owner().
- [setClaimEnabled](https://etherscan.io/address/0x5c0c047a4e25c0000e3b567b4127acc19336443c#code) is the owner's function for the claim flag.

## Reviewer notes

### Mechanism

recover and compare show the signature is recovered with ECDSA and compared with owner(); claim-guard shows the claim flag is required; transfer shows the owner can hand ownership over.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: claim reads false and supply reads 0 at the block; claim-setter shows an owner function sets the flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
