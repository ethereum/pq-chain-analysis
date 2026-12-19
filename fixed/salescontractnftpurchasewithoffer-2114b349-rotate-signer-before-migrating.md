---
id: salescontractnftpurchasewithoffer-2114b349-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The NFT does not let it mint at the block. If its admin grants the role, a signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  name: SalesContractNftPurchaseWithOffer
  code: verified
  code_url: https://etherscan.io/address/0x2114b3490d72f12f51ea363bea65f126ae1566ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7f52c08f3b9784241faaf58753e8f90814bc2eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSalesSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  file: src/SalesContractNFT.sol
  line: 324
  has: address recoveredSigner = hash.recover(signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  file: src/SalesContractNFT.sol
  line: 326
  has: return signer == recoveredSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  file: src/SalesContractNFT.sol
  line: 265
  has: function setSalesSigner
  says: setSalesSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  file: 'src/SalesContractNFT.sol'
  line: 395
  has: 'nftContract.safeMint(to, basket[i].purchaseNFTtype, basket[i].amountOilX);'
  says: 'purchaseWithOffer mints through the OilX NFT'
  for: [what, justification, notes]
- id: shut-nft
  storage: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  slot: 1
  is: '0x000000000000000000000000477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  says: 'nftContract (slot 1)'
  for: [notes]
- id: shut-role
  source: '0x477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  file: 'src/OilXNft.sol'
  lines: [133, 135]
  has: 'function safeMint(address to, OilXNftTokenType tokenType, uint256 oilXTokenClaimable) public onlyRole(MINTER_ROLE)'
  says: 'the NFT mints only for MINTER_ROLE'
  for: [what, notes]
- id: shut-flag
  call: '0x477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x2114b3490d72f12f51ea363bea65f126ae1566ba']
  is: false
  says: 'this contract does not hold MINTER_ROLE at the block'
  for: [what, evidence-2, notes]
- id: shut-mint
  call: '0x477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  fn: 'safeMint(address,uint8,uint256)'
  args: ['0x0000000000000000000000000000000000000001', 0, 1]
  from: '0x2114b3490d72f12f51ea363bea65f126ae1566ba'
  reverts: true
  says: 'a mint from this contract reverts'
  for: [what, notes]
- id: shut-admin
  call: '0x477f9a351db33a913bf0ba22c4e9a7051bed5e15'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xa7f52c08f3b9784241faaf58753e8f90814bc2eb']
  is: true
  says: 'this account holds DEFAULT_ADMIN_ROLE on the NFT and can grant MINTER_ROLE'
  for: [what, evidence-2, notes]
- id: shut-admin-code
  code: '0xa7f52c08f3b9784241faaf58753e8f90814bc2eb'
  is: empty
  says: 'the NFT admin is an account without code'
  for: [notes]
- id: shut-admin-nonce
  nonce: '0xa7f52c08f3b9784241faaf58753e8f90814bc2eb'
  min: 1
  says: 'the NFT admin has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers via ECDSA (line 324) and matches stored SalesSigner (326), no 1271 selector; setSalesSigner (265) is onlyOwner and owner 0xa7f5\u20262eb is a live EOA."
  claims: "322cf5be51491318eac523fba6d41b55047a8a26b397a65be9bf37f1a46f6f01"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the OilX NFT withholds MINTER_ROLE and safeMint from this contract reverts (line 395); a codeless DEFAULT_ADMIN_ROLE holder can grant it"
  claims: "d4a87b09cd142cf3decdbd387349c1f6ec7956b882620e2b60c9e8feac2dae5d"
related: []
---

## What happens

SalesContractNFT's purchaseWithOffer checks the stored signer's ECDSA signature and is shut at the block: the OilX NFT no longer lets it mint. If the NFT's admin grants it the minter role, a signer with real code breaks purchases; EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0x2114b3490d72f12f51ea363bea65f126ae1566ba#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSalesSigner](https://etherscan.io/address/0x2114b3490d72f12f51ea363bea65f126ae1566ba#code) changes the signer; purchaseWithOffer is shut at the block because the [OilX NFT](https://etherscan.io/address/0x477f9a351db33a913bf0ba22c4e9a7051bed5e15#code) withholds MINTER_ROLE from it.

## Reviewer notes

### Mechanism

verifySignature (src/SalesContractNFT.sol, line 314) recovers a signer on line 324 and tests it on line 326 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSalesSigner (src/SalesContractNFT.sol, line 265) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the OilX NFT does not grant this contract MINTER_ROLE, so purchaseWithOffer reverts at line 395. A DEFAULT_ADMIN_ROLE holder on the NFT, 0xa7f5…c2eb, an account without code that has sent transactions, can grant it; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
