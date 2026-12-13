---
id: degenerategrannyretirementclub-a4c92e38-rotate-signer-before-migrating
format: 2
title: DegenerateGrannyRetirementClub mint signers must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Minting is paused; a reopened signed phase fails once its signer has real code. The owner can replace
  signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  name: DegenerateGrannyRetirementClub
  code: verified
  code_url: https://etherscan.io/address/0xa4c92e381a1a57f3de945523f91ab89ebb2dc063#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e43c5cd104f9787efaae87b4256eb19d97f9945'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Replace each mint signer with setFreeMintAddress or its presale setter before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  line: 100
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  line: 99
  has: referenceAddress ==
  says: the recovered address is compared with the reference signer
  for:
  - evidence-1
  - what
- id: use-free
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 139
  - 144
  has: freeMintAddress,
  says: freeMint checks the signature against freeMintAddress
  for:
  - what
- id: use-priv
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 165
  - 170
  has: privatePresaleAddress,
  says: privatePresaleMint checks the signature against privatePresaleAddress
  for:
  - what
- id: use-pub
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 195
  - 200
  has: publicPresaleAddress,
  says: publicPresaleMint checks the signature against publicPresaleAddress
  for:
  - what
- id: slot-free
  storage: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  slot: 15
  is: '0x000000000000000000000000b176a50074c5f91de893e25acadfbbcf35736ebc'
  says: the stored free mint signer
  for:
  - what
- id: slot-priv
  storage: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  slot: 16
  is: '0x0000000000000000000000002b793a6c3a5cfb8bb1318152075a1d3597c2a81a'
  says: the stored private presale signer
  for:
  - what
- id: slot-pub
  storage: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  slot: 17
  is: '0x000000000000000000000000f88c22d209887389c79f9a5c567b535acdc0dfd4'
  says: the stored public presale signer
  for:
  - what
- id: sig-free-code
  code: '0xb176a50074c5f91de893e25acadfbbcf35736ebc'
  is: empty
  says: the free mint signer has no code
  for:
  - notes
- id: set-free
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 325
  - 328
  has: freeMintAddress = _newAddress;
  says: setFreeMintAddress, owner-only, replaces the free mint signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-priv
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 330
  - 333
  has: privatePresaleAddress = _newAddress;
  says: setPrivatePresaleAddress, owner-only, replaces the private presale signer
  for:
  - action
  - evidence-2
  - what
- id: set-pub
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 335
  - 338
  has: publicPresaleAddress = _newAddress;
  says: setPublicPresaleAddress, owner-only, replaces the public presale signer
  for:
  - action
  - evidence-2
  - what
- id: reopen
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  lines:
  - 289
  - 299
  has: workflow = WorkflowStatus.PublicPresale;
  says: owner-only setUp functions set each signed phase again
  for:
  - evidence-2
  - what
- id: only-owner
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions need the owner as caller
  for:
  - evidence-2
  - what
- id: paused
  call: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  fn: workflow()(uint8)
  is: '6'
  says: the workflow is in its seventh state at the block
  for:
  - evidence-3
  - justification
  - what
- id: paused-enum
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  line: 62
  has: Paused
  says: the seventh workflow state (6) is Paused
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  fn: owner()(address)
  is: '0x5e43c5cd104f9787efaae87b4256eb19d97f9945'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x5e43c5cd104f9787efaae87b4256eb19d97f9945'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x5e43c5cd104f9787efaae87b4256eb19d97f9945'
  min: 1
  says: the owner has sent transactions
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: payees
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  line: 74
  has: PaymentSplitter(team_, teamShares_)
  says: the ETH the contract holds is split among the team payees
  for:
  - whose
- id: team
  source: '0xa4c92e381a1a57f3de945523f91ab89ebb2dc063'
  file: contracts/RetirementClub.sol
  line: 25
  has: uint256[] private teamShares_ = [20, 20, 20, 20, 20];
  says: five fixed team payees share the proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4c92e38, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Degenerate Granny Retirement Club: the free mint and both presales check an ECDSA signature (OZ ECDSA,
    no ERC-1271) against one of three stored signers, each replaceable by the live owner. PQ-17, INFORMATIONAL;
    whose is the operator''s (proceeds go to five team payees fixed in code). Minting is paused at the block (workflow
    6) and the owner can reopen it; no signed phase is closed by a cap. Kept as the author wrote it; the refuter
    agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner (RetirementClub.sol:93-101) compares ECDSA recovery with stored phase signers; owner-only setters (325-338) replace them; workflow 6 (Paused) stated as dormant"
  claims: "25c95680da00d1753ee8be91bac3d7efbad14d9485a952878699f5fc56a4e69e"
related: []
---

## What happens

The free mint and two presales each need an ECDSA signature from a signer address the contract stores. Minting is paused; the owner can reopen a phase and replace its signer. A reopened phase whose signer's account has real code refuses every buyer; an EIP-7702 delegation still works.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xa4c92e381a1a57f3de945523f91ab89ebb2dc063#code) recovers the signature with ECDSA and compares it with the phase's stored signer.
- [setFreeMintAddress and the presale setters](https://etherscan.io/address/0xa4c92e381a1a57f3de945523f91ab89ebb2dc063#code) replace each signer; only the owner can call them or reopen minting.
- Minting is paused at the block; the owner is [0x5e43…9945](https://etherscan.io/address/0x5e43c5cd104f9787efaae87b4256eb19d97f9945), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

freeMint (line 132), privatePresaleMint (line 158) and publicPresaleMint (line 188) each call verifyAddressSigner (lines 93-101), which recovers keccak256(max, msg.sender) as an eth-signed message with OpenZeppelin ECDSA and compares the result with freeMintAddress, privatePresaleAddress or publicPresaleAddress (storage slots 15, 16 and 17). A mismatch reverts with SIGNATURE_VALIDATION_FAILED. Each signer is replaced by an owner-only setter (lines 325-338). The phase is chosen by workflow, which is 6 (Paused) at the block, so every signed mint reverts today; the owner can set any phase again with setUpFreemint, setUpPrivatePresale or setUpPublicPresale (lines 289-299). The owner is an account without code with 404 transactions. The three signer accounts have no code and have never sent a transaction. Under EIP-8151 a signer whose account takes real code recovers nothing, so its phase refuses every buyer; an EIP-7702 delegation still recovers. Mint ETH is split among five fixed team payees (lines 18-25, 74).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and verifyAddressSigner has no code branch (lines 93-101).
- Ruled out: path closed for good: workflow is Paused, but the owner is a live account without code and the setUp functions reopen each signed phase.
- Ruled out: a direct path for the same act: publicSaleMint (line 223) mints without a signature, but only in the Sale phase at publicSalePrice; it does not open the free mint or the presale allowances.
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover with all gas, no fixed gas amount; the dossier lists no replay for this code.
- Ruled out: recent use of the signed path: the public table shows its recoveries end at block 14,366,494 (2022); the latest traced transactions are NFT approvals and trades that recover nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
