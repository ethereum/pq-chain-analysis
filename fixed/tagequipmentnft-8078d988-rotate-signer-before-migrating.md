---
id: tagequipmentnft-8078d988-rotate-signer-before-migrating
format: 2
title: 'TAGEquipmentNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Redemption waits for the reveal. Once open, a signer with real code breaks it; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  name: TAGEquipmentNFT
  code: verified
  code_url: https://etherscan.io/address/0x8078d988daf81fd4ae089915c225f9fdc51678bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRedemptionSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: project/contracts/TAGEquipmentNFT.sol
  line: 340
  has: address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: project/contracts/TAGEquipmentNFT.sol
  line: 341
  has: if (recovered != redemptionSigner) revert InvalidRedemptionSignature(recovered, redemptionSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: project/contracts/TAGEquipmentNFT.sol
  line: 376
  has: function setRedemptionSigner
  says: setRedemptionSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: redemptionSigner()(address)
  is: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  says: The signer it keeps in storage is 0xe1455e6e48f452f30d5a661b308f4779ab8c91db at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: 'project/contracts/TAGEquipmentNFT.sol'
  line: 328
  has: 'if (!revealed) revert MetadataNotRevealed();'
  says: 'redeem fails until the metadata is revealed'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-revealed
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'revealed()(bool)'
  is: 'false'
  says: 'The metadata is not revealed at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-requested
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'revealRequested()(bool)'
  is: 'true'
  says: 'The reveal was requested'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-paused
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'paused()(bool)'
  is: 'true'
  says: 'The contract is paused at the block'
  for:
  - what
  - notes
- id: dormant-minted
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'totalMintedEver()(uint256)'
  is: '0'
  says: 'No token has been minted'
  for:
  - what
  - notes
- id: dormant-provider
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'randomnessProvider()(address)'
  is: '0x22a0d72595bed3deced6639dd424f12cd4264974'
  says: 'The randomness provider that may deliver the reveal'
  for:
  - what
  - notes
- id: dormant-provider-code
  code: '0x22a0d72595bed3deced6639dd424f12cd4264974'
  is: 'contract'
  says: 'The randomness provider is a contract'
  for:
  - notes
- id: dormant-provider-coordinator
  call: '0x22a0d72595bed3deced6639dd424f12cd4264974'
  fn: 'coordinator()(address)'
  is: '0xd7f86b4b8cae7d942340ff628f82735b7a20893a'
  says: 'The provider''s coordinator'
  for:
  - notes
- id: dormant-provider-only
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: 'project/contracts/TAGEquipmentNFT.sol'
  line: 306
  has: 'if (msg.sender != randomnessProvider) revert UnauthorizedRandomnessProvider(msg.sender);'
  says: 'Only the randomness provider delivers the reveal'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-setter
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: 'project/contracts/TAGEquipmentNFT.sol'
  line: 312
  has: 'revealed = true;'
  says: 'fulfillRandomness sets revealed'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-unpause
  source: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  file: 'project/contracts/TAGEquipmentNFT.sol'
  line: 365
  has: 'function unpause() external onlyOwner {'
  says: 'The owner unpauses once revealed'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x8078d988daf81fd4ae089915c225f9fdc51678bc'
  fn: 'owner()(address)'
  is: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xe1455e6e48f452f30d5a661b308f4779ab8c91db'
  min: 1
  says: 'The owner has sent transactions by the block'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: redeem checks ECDSA.recover against the stored redemptionSigner (lines 340-341) with no 1271 path; setRedemptionSigner (line 376) is owner-only; signer 0xe145\u202691db has no code."
  claims: "0ca4be8da42bb5f7c4c144de79189c3392dc58b5390dc29c408cfb9d123daa03"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem needs reveal (requested, provider-only) and unpause (owner); ECDSA.recover vs redemptionSigner (no code), setRedemptionSigner; checks ok"
  claims: "ec4774cc127a4e499302537c1cde91a7304ac6d034a07d7593e805b88664f439"
related: []
---

## What happens

TAGEquipmentNFT's redeem is dormant: metadata is not revealed and no token is minted. The reveal is requested from its randomness provider; once delivered and the owner unpauses, redeem needs the stored signer's ECDSA signature and fails on real code. The owner can replace the signer first.

## Evidence

- [redeem](https://etherscan.io/address/0x8078d988daf81fd4ae089915c225f9fdc51678bc#code) needs the metadata revealed and the contract unpaused, then checks an ECDSA signature against the stored redemption signer.
- [fulfillRandomness and unpause](https://etherscan.io/address/0x8078d988daf81fd4ae089915c225f9fdc51678bc#code) reveal the metadata (randomness provider only) and open minting (owner only).
- The reveal is requested, not delivered; the owner is [0xe145…91db](https://etherscan.io/address/0xe1455e6e48f452f30d5a661b308f4779ab8c91db), an account without code.

## Reviewer notes

### Mechanism

redeem (project/contracts/TAGEquipmentNFT.sol, line 320) recovers a signer on line 340 and tests it on line 341 against the signer it keeps in storage (redemptionSigner() returns 0xe1455e6e48f452f30d5a661b308f4779ab8c91db). Neither isValidSignature selector is in the code, so that account is never asked. setRedemptionSigner (project/contracts/TAGEquipmentNFT.sol, line 376) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: revealed is false (line 328), the contract is paused and totalMintedEver is 0. requestReveal already ran (revealRequested is true); only the randomness provider 0x22a0…4974, a contract whose coordinator() is 0xd7f8…893a, can set revealed (lines 306-312), and the owner, an account without code that has sent transactions, can then unpause (line 365); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unrevealed, paused state that holds redeem and the provider's reveal and owner's unpause that reopen it; migration notice and rating stand.
