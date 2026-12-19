---
id: factorycontract-872654ba-rotate-signer-before-migrating
format: 2
title: Collection factory stops if its verifier key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x872654ba9def5842218042f9151e23d0798f2003'
  name: FactoryContract
  code: verified
  code_url: https://etherscan.io/address/0x872654ba9def5842218042f9151e23d0798f2003#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new verifier with setAdminVerifier before the current verifier's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/FactoryContract.sol
  lines:
  - 107
  - 110
  has: return recover == adminVerifier;
  says: the signer recovered with ECDSA must equal the stored adminVerifier
  for:
  - evidence-1
  - justification
  - what
- id: child
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/FactoryContract.sol
  line: 62
  has: Backer1155 newContract = new Backer1155(
  says: createContract deploys a new Backer1155 contract
  for:
  - what
- id: erc1155
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/Backer1155.sol
  line: 9
  has: contract Backer1155 is ERC1155, IBacker1155 {
  says: Backer1155 is an ERC-1155 token contract
  for:
  - what
- id: verifier
  storage: '0x872654ba9def5842218042f9151e23d0798f2003'
  slot: 1
  is: '0xc06216b29f863e284433854c6c3802facdfc1f4d'
  says: slot 1, adminVerifier, holds the verifier key at the block
  for:
  - evidence-1
  - what
- id: verifiercode
  code: '0xc06216b29f863e284433854c6c3802facdfc1f4d'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/FactoryContract.sol
  lines:
  - 44
  - 46
  has: function setAdminVerifier(address _adminVerifier) external onlyOwner {
  says: setAdminVerifier, owner only, replaces the stored verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x872654ba9def5842218042f9151e23d0798f2003'
  slot: 2
  is: '0x73048751a7bf56bb1a9c149bbf96d50c7c440062'
  says: slot 2, owner, holds the account that can call setAdminVerifier
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x73048751a7bf56bb1a9c149bbf96d50c7c440062'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: owneryes
  call: '0x872654ba9def5842218042f9151e23d0798f2003'
  data: '0x50451769000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x73048751a7bf56bb1a9c149bbf96d50c7c440062'
  is: ''
  says: setAdminVerifier called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerno
  call: '0x872654ba9def5842218042f9151e23d0798f2003'
  data: '0x50451769000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xa99a9f17'
  says: setAdminVerifier from another caller reverts UnauthorizedCallerNotOwner
  for:
  - evidence-2
- id: badsig
  call: '0x872654ba9def5842218042f9151e23d0798f2003'
  data: '0x108262a9000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410aa0b984b9157fd5d15a38f3d1fed92adc9f8b29d5b4ac708be238c469abe3ce7525ff9106eac7f0820dc4d3ac303523528184523fbf48e164e18d0a0721527e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026f3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026931000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: createContract signed by a key other than the verifier reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: live
  call: '0x872654ba9def5842218042f9151e23d0798f2003'
  data: '0x108262a9000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410aa0b984b9157fd5d15a38f3d1fed92adc9f8b29d5b4ac708be238c469abe3ce7525ff9106eac7f0820dc4d3ac303523528184523fbf48e164e18d0a0721527e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026f3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026931000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x872654ba9def5842218042f9151e23d0798f2003':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x000000000000000000000000efd2643e03df8669b15950fc1d470a9fff3f2dd2'
  says: with slot 1 set to the signing key, the same call deploys a collection
  for:
  - what
- id: none
  call: '0x872654ba9def5842218042f9151e23d0798f2003'
  fn: allDeployedContractLength()(uint256)
  is: 0
  says: the factory records no deployed collection at the block
  for:
  - what
- id: no1271
  selector: '0x872654ba9def5842218042f9151e23d0798f2003'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the factory code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: order
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/FactoryContract.sol
  line: 54
  has: excutedOrderIds[_orderId].checkOrderExecuted();
  says: createContract first rejects an order id already used
  for:
  - notes
- id: minter
  source: '0x872654ba9def5842218042f9151e23d0798f2003'
  file: contracts/Backer1155.sol
  line: 28
  has: if (!minters[_msgSender()]) {
  says: Backer1155 mints and burns only for minter addresses, by msg.sender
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
- who: r-872654ba, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only deploy check against the stored verifier, live (no pause or cap), owner
    can replace the verifier; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createContract requires ECDSA recover == adminVerifier (FactoryContract.sol:107-110), badsig reverts, live override deploys; owner (no code) can call setAdminVerifier, others revert"
  claims: "ed1f2ae61eec5bb7a62ea4040ddd511cf3d7a619139faa73a2939bec8aea2d2c"
related: []
---

## What happens

This factory deploys an ERC-1155 collection for a caller with an ECDSA signature from its stored verifier key. No pause or cap applies at the block, and it has deployed none yet. If the verifier's account takes real code, deployment reverts until the owner, an account without code, sets a new key.

## Evidence

- [createContract](https://etherscan.io/address/0x872654ba9def5842218042f9151e23d0798f2003#code) recovers the signature with ECDSA and reverts unless it matches the stored verifier.
- The [owner](https://etherscan.io/address/0x73048751a7bf56bb1a9c149bbf96d50c7c440062) can replace the verifier with setAdminVerifier; another caller is refused.

## Reviewer notes

### Mechanism

createContract rejects a used order id (line 54), recovers the signer of the order hash with OpenZeppelin ECDSA and requires it to equal adminVerifier (lines 107-110), then deploys a Backer1155 collection (line 62). adminVerifier is slot 1, an account without code; setAdminVerifier, onlyOwner, replaces it (lines 44-46). owner is slot 2, an account without code, and its call to setAdminVerifier succeeds while another caller's reverts. A call signed by another key reverts InvalidSignature; with slot 1 overridden to that key the same call deploys a collection. allDeployedContractLength is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a key that is unset or already has code: slot 1 holds the verifier, an account without code.
- Ruled out: signatures in deployed collections: Backer1155 gates mint and burn by the minter role of msg.sender, and the factory records none deployed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
