---
id: collectioncore-097fb79c-rotate-signer-before-migrating
format: 2
title: NFT mint signer must not move to real code while it is trusted
status: confirmed
severity: INFORMATIONAL
justification: Signed minting is off; reopened, it breaks only if the signer's account takes real code, and the
  key is replaceable.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  name: CollectionCore
  code: verified
  code_url: https://etherscan.io/address/0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e#code
  copies: 3
  family: 86941b2364bc1c03b30b87b4931c605c
  upgradeable: 'no'
  admin: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening signed minting, set a signer with setSignerAddress, and replace it before that account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  line: 145
  has: address addressWhoSigned = encodedRequest.recover(
  says: mintTokens recovers the voucher's signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  line: 148
  has: require(addressWhoSigned == signerAddress, "sig error");
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: mint-self
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  line: 136
  has: require(request.owner == msg.sender, "owner error");
  says: the user who holds the voucher submits it and receives the token
  for:
  - what
- id: ecrecover
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover and treats an empty result as an invalid signature
  for:
  - what
- id: setter
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  lines:
  - 72
  - 80
  has: ) external whenNotPaused isApprovedOBO {
  says: setSignerAddress, callable by an approved operator while not paused, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: obo-guard
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: OBOControl.sol
  line: 85
  has: return block.timestamp - createdAt > newAddressWaitPeriod;
  says: an operator acts once it has been approved for longer than the 1-day wait
  for:
  - action
  - evidence-2
- id: add-obo
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: OBOControl.sol
  line: 35
  has: function addApprovedOBO(address _oboAddress) external onlyOBOAdmin {
  says: the operator admin adds approved operators
  for:
  - action
  - evidence-2
  - what
- id: obo-admin
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: OBOControl.sol
  line: 21
  has: owner() == _msgSender() || oboAdmin == _msgSender(),
  says: the owner or oboAdmin is the operator admin
  for:
  - action
  - evidence-2
  - what
- id: flag-guard
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  line: 131
  has: require(enableExternalMinting == true, "minting disabled");
  says: signed minting needs enableExternalMinting
  for:
  - what
- id: pause-guard
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  lines:
  - 127
  - 130
  has: whenNotPaused
  says: mintTokens runs only while not paused
  for:
  - what
- id: signer
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block, so no signed mint can pass
  for:
  - what
- id: flag
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: enableExternalMinting()(bool)
  is: false
  says: signed minting is disabled at the block
  for:
  - what
- id: paused
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: paused()(bool)
  is: true
  says: the collection is paused at the block
  for:
  - what
- id: supply
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: totalSupply()(uint256)
  is: 13
  says: 13 tokens minted so far
  for:
  - notes
- id: cap
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: totalMediaSupply()(uint256)
  is: 100
  says: the fixed cap is 100, so it is not reached
  for:
  - notes
- id: owner
  call: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  fn: owner()(address)
  is: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  says: the owner, who appoints operators and can unpause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: empty
  says: the owner is a plain account that can act
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  has: 1626ba7e
  absent: true
  says: the deployed code has no ERC-1271 selector
  for:
  - notes
- id: unpause
  source: '0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e'
  file: CollectionCore.sol
  line: 208
  has: function unpause() external onlyOwner {
  says: the owner can unpause
  for:
  - evidence-2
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
- who: r-097fb79c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (confirmed): CollectionCore mints vouchers only when
    ECDSA recovers its one stored signer, which approved operators replace with setSignerAddress. Dormant: paused,
    minting off, no signer set, 13 of 100 minted; the owner, a plain account, can reopen it. The refuter agreed;
    the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokens requires ECDSA recover == stored signerAddress (CollectionCore.sol 145-148); node reads paused, flag off, signer zero, 13/100; owner (EOA) can unpause and appoint the OBO that sets signer"
  claims: "514cd89f598b272af5cb60275924ee88768b6c0b3ceb90ff1630df5d18457bea"
related: []
---

## What happens

Users mint this collection's tokens with a voucher signed by one stored ECDSA key. Signed minting is off now: the contract is paused, the flag is off and no signer is set; the owner can reopen it. A signer whose account takes real code would fail every signed mint; an EIP-7702 delegation works.

## Evidence

- [mintTokens](https://etherscan.io/address/0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e#code) recovers the voucher's ECDSA signature and requires it to match the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x097fb79cb44f85bbe8010813ab4d1b1b50438c8e#code) lets an approved operator set the signer; the owner appoints operators and unpauses.

## Reviewer notes

### Mechanism

mintTokens (CollectionCore.sol 127-151) is whenNotPaused, requires enableExternalMinting, the caller as request owner and totalSupply below the immutable totalMediaSupply; it recovers a signature over (tokenId, owner, this) with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns nothing, and requires the result to equal signerAddress, then mints to the caller. setSignerAddress (72-80, whenNotPaused, isApprovedOBO) sets the signer and the flag. Operators are added by the owner or oboAdmin (OBOControl.sol 19-40) and act after 1 day; the owner pauses and unpauses. At the block: paused, flag off, signer zero, 13 of 100 tokens minted, owner a plain account; so the path is dormant and the owner can reopen it (unpause, appoint an operator, set signer and flag).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature, and the deployed code lacks 1626ba7e.
- Ruled out: closed for good: the cap is not reached (13 of 100) and the owner is a plain account that can unpause and appoint an operator.
- Ruled out: PQ-19: oboMintTokens (153-163) lets an approved operator mint to anyone without a signature, but that is the operator's act, not the user's signed claim.
- Ruled out: PQ-14: the recovery is a plain ecrecover in ECDSA.sol line 139, with no gas amount fixed in the code.
- Ruled out: PQ-15: the voucher is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
