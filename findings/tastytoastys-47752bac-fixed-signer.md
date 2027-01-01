---
id: tastytoastys-47752bac-fixed-signer
format: 2
title: 'TastyToastys: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  name: TastyToastys
  code: verified
  code_url: https://etherscan.io/address/0x47752bac7be8f132333de2fb2040cd23c317b568#code
  copies: 2
  family: '1ee86660547d49baa6f6d985b2252eeb'
  upgradeable: 'no'
  admin: '0xd8a73af160efcf021835f72513e832f1f21332ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  file: contracts/TastyToastys.sol
  line: 61
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  file: contracts/TastyToastys.sol
  line: 18
  has: address private _signerAddress = 0x5F732aA85B34904bd8d6418aF8b6F534E354d5D4;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dormant-condition
  source: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  file: 'contracts/TastyToastys.sol'
  line: 149
  has: 'require(hasSaleStarted, "Sale has not started");'
  says: 'Mint needs the sale flag on'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-flag
  call: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  fn: 'hasSaleStarted()(bool)'
  is: 'false'
  says: 'The sale flag is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-supply
  call: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  fn: 'totalSupply()(uint256)'
  is: '0'
  says: 'No token is minted'
  for:
  - what
  - notes
- id: dormant-max
  source: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  file: 'contracts/TastyToastys.sol'
  line: 25
  has: 'uint public constant MAX_SUPPLY = 7600;'
  says: 'The supply cap is 7600'
  for:
  - notes
- id: dormant-setter
  source: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  file: 'contracts/TastyToastys.sol'
  line: 169
  has: 'function flipSaleState() public onlyOwner {'
  says: 'The owner can turn the sale on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x47752bac7be8f132333de2fb2040cd23c317b568'
  fn: 'owner()(address)'
  is: '0xd8a73af160efcf021835f72513e832f1f21332ce'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xd8a73af160efcf021835f72513e832f1f21332ce'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xd8a73af160efcf021835f72513e832f1f21332ce'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
  - notes
- id: "who-sends"
  source: "0x47752bac7be8f132333de2fb2040cd23c317b568"
  file: "contracts/TastyToastys.sol"
  line: 160
  has: "_safeMint(msg.sender, mintIndex);"
  says: "Mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: hasSaleStarted false, owner flipSaleState reopens; signer constant written at deployment, no setter; recover checks ok"
  claims: "747e2a3ee1e1a610e787b1e9f30f65d3d0c89fc70b3020d6bf9f69a0a5fe8eb8"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "5e8c12ff48d24d9c320a1f186dcc3ba4fa55a213011eb79a342cb6e55753a9a5"
related: []
---

## What happens

TastyToastys' signed Mint is dormant: the sale flag is off and no token is minted. The owner can turn it on; mints then need an ECDSA signature of a signer fixed at deployment and fail if that account takes real code. Minters cannot make it vouch. No function replaces the signer.

## Evidence

- [Mint](https://etherscan.io/address/0x47752bac7be8f132333de2fb2040cd23c317b568#code) needs the sale flag on, then checks an ECDSA signature against a signer fixed at deployment.
- [flipSaleState](https://etherscan.io/address/0x47752bac7be8f132333de2fb2040cd23c317b568#code) turns the sale on or off; only the owner can call it.
- The sale flag is off; the owner is [0xd8a7…32ce](https://etherscan.io/address/0xd8a73af160efcf021835f72513e832f1f21332ce), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/TastyToastys.sol, line 60) recovers a signer on line 61 and tests it on line 61 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 18 of contracts/TastyToastys.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: hasSaleStarted is false, so Mint fails at line 149; totalSupply is 0 of 7600. The owner, an account without code that has sent transactions, can turn it on with flipSaleState (line 169); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale flag that is off and the owner's flipSaleState that reopens Mint; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
