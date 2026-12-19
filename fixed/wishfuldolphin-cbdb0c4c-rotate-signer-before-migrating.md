---
id: wishfuldolphin-cbdb0c4c-rotate-signer-before-migrating
format: 2
title: 'WishfulDolphin: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale type is General. If the owner switches it to Whitelist, a signer with real code then breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  name: WishfulDolphin
  code: verified
  code_url: https://etherscan.io/address/0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  file: contracts/WishfulDolphin.sol
  line: 107
  has: require( messageSigner(messageHash, signature) == _signer, "Signature validation failed");
  says: mintNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  file: contracts/WishfulDolphin.sol
  line: 201
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: type-condition
  source: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  file: contracts/WishfulDolphin.sol
  line: 104
  has: require( currentSalesType == salesType.Whitelist, "Whitelist sales is not available at the moment.");
  says: mintNFT (whitelist) requires the Whitelist sale type, before messageSigner is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: type-is-general
  call: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  fn: contractStatus()(uint256,uint256,uint256,uint256,uint256[5],uint8,uint8,uint8)
  is:
  - '8'
  - '0'
  - '10'
  - '5'
  - - '0'
    - '292'
    - '1700'
    - '3000'
    - '5000'
  - '1'
  - '2'
  - '0'
  says: currentSalesType is 0 (General), not Whitelist, while the sale is in round 1 and in progress
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sales-setter
  source: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  file: contracts/WishfulDolphin.sol
  lines:
  - 69
  - 73
  has: 'function updateSales(uint8 sRound, uint8 sStatus, uint8 sType) external onlyOwner { currentSalesRound = salesRound(sRound);'
  says: The owner can set any round, status and type with no guard
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce'
  fn: owner()(address)
  is: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  says: The owner is a live account that can switch the sale type and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: mintNFT needs Whitelist type and checks stored _signer (WishfulDolphin.sol:104,107); type is General; owner EOA can updateSales and updateSigner (:201)"
  claims: "d1921867716c8722feda042759da5c8118ed78a732aeec79d192fa3df1b412c4"
related: []
---

## What happens

WishfulDolphin's signed whitelist mint, mintNFT, is dormant: the sale type is General. The owner can switch it; the mint then needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace it first.

## Evidence

- [mintNFT](https://etherscan.io/address/0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce#code) requires the Whitelist sale type, then recovers the signature with ECDSA against the stored signer.
- [updateSigner and updateSales](https://etherscan.io/address/0xcbdb0c4cfaf00a57e6e2dbd36b0a3ba35288e5ce#code) replace the signer and set any round, status or type; only the owner can call them.
- The sale type is General, round 1, in progress; the owner is [0xdf5b…2e317](https://etherscan.io/address/0xdf5b3a5cebb78a15a5017d056a260969c902e317), an account without code.

## Reviewer notes

### Mechanism

mintNFT (contracts/WishfulDolphin.sol, line 99) recovers a signer on line 107 and tests it on line 107 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/WishfulDolphin.sol, line 201) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentSalesType is 0 (General) while currentSalesRound is 1 and currentSalesStatus is 2 (Progress); mintNFT (line 104) requires type Whitelist. The owner, an account without code that has sent transactions, can reopen it with updateSales (line 69), unguarded; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the General sale type while running, and the owner's updateSales that reopens whitelist; migration notice and rating stand.
