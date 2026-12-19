---
id: bythencard-b012a29d-rotate-signer-before-migrating
format: 2
title: 'BythenCard: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed mints are live and need a MINTER_ROLE signature. A minter with real code breaks them; another can be granted.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  name: BythenCard
  code: verified
  code_url: https://etherscan.io/address/0xb012a29d07f9078d7ccc7bec776c62fe51a60727#code
  copies: 2
  family: 3c249e4989556fa69284c0e9132672df
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 134
  has: signer = ECDSA.recover(_hashTypedDataV4(keccak256(_encodeRedeemRequest(req))), signature);
  says: _processRedeemRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 135
  has: if (!hasRole(REDEEMER_ROLE, signer)) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-entry
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 218
  has: 'function mintWithSignature(MintRequest calldata _req, bytes calldata _signature) external payable {'
  says: mintWithSignature takes a signed mint request from anyone
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-recover
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 367
  has: 'signer = ECDSA.recover(_hashTypedDataV4(keccak256(_encodeMintRequest(req))), signature);'
  says: _processRequest recovers the mint signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-match
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 369
  has: 'if (!hasRole(MINTER_ROLE, signer)) {'
  says: the recovered mint signer must hold MINTER_ROLE
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: not-paused
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: minter-count
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account holds MINTER_ROLE
  for:
  - evidence-2
  - notes
- id: minter
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c'
  says: the MINTER_ROLE holder is the latest signer on record
  for:
  - what
  - evidence-2
  - notes
- id: minter-live
  nonce: '0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c'
  min: 5999
  says: the minter's account has sent 5,999 transactions
  for:
  - evidence-2
  - notes
- id: redeemer-count
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  is: 0
  says: no account holds REDEEMER_ROLE
  for:
  - notes
- id: redeem-gate
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 102
  has: 'if(!isAllowToRedeem) {'
  says: redeem stops before its signature while redemption is not allowed
  for:
  - what
  - evidence-3
  - notes
- id: redeem-shut
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: isAllowToRedeem()(bool)
  is: false
  says: redemption is not allowed at the block
  for:
  - what
  - evidence-3
  - notes
- id: redeem-setter
  source: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  file: contracts/BythenCard.sol
  line: 201
  has: 'function allowToRedeem(bool _isAllow) external onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: the admin can allow redemption
  for:
  - what
  - evidence-3
  - notes
- id: admin
  call: '0xb012a29d07f9078d7ccc7bec776c62fe51a60727'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf6c44b7c18b858ad280155f50ed52943eb026eb3'
  is: true
  says: the admin at the block
  for:
  - notes
- id: admin-code
  code: '0xf6c44b7c18b858ad280155f50ed52943eb026eb3'
  is: empty
  says: the admin's account has no code
  for:
  - notes
- id: admin-live
  nonce: '0xf6c44b7c18b858ad280155f50ed52943eb026eb3'
  min: 1
  says: the admin's account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature (BythenCard.sol:218) recovers at 367 and needs MINTER_ROLE at 369; one minter, an EOA with 5,999 txs; not paused; no cap; grantRole present"
  claims: "732ae9586e893d77270002428e220951d37c001ea9fff9c69f7f89f481a859d7"
related: []
---

## What happens

BythenCard's mintWithSignature, live at the block, checks an ECDSA signature and accepts only a MINTER_ROLE holder. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign. Signed redeem is shut until the admin allows it.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xb012a29d07f9078d7ccc7bec776c62fe51a60727#code) recovers the signature with ECDSA and accepts only a MINTER_ROLE holder; the code never asks that account.
- [grantRole](https://etherscan.io/address/0xb012a29d07f9078d7ccc7bec776c62fe51a60727#code) changes who may sign. The one minter is [0xcf3e…5d6c](https://etherscan.io/address/0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c), an account without code that has sent 5,999 transactions.
- At the block the contract is not paused; [redeem](https://etherscan.io/address/0xb012a29d07f9078d7ccc7bec776c62fe51a60727#code) is shut (isAllowToRedeem false) until the admin allows it.

## Reviewer notes

### Mechanism

mintWithSignature (contracts/BythenCard.sol, line 218) calls _processRequest, which recovers a signer on line 367 and tests it on line 369 against MINTER_ROLE. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed mint is live: the contract is not paused and one account, 0xcf3ef7c4547903396a1e23638e47ad28b6a25d6c (no code, nonce 5999, the latest signer on record), holds MINTER_ROLE. redeem (line 101) is shut: isAllowToRedeem is false (line 102) and REDEEMER_ROLE has no holder; the admin 0xf6c44b7c18b858ad280155f50ed52943eb026eb3, an account without code that has sent transactions, can allowToRedeem (line 201). 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading names mintWithSignature, live at the block, as the signed path; redeem is shut until the admin allows it; migration notice and rating stand.
