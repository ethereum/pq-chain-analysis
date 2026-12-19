---
id: mbh-fc2068c3-rotate-signer-before-migrating
format: 2
title: 'MBH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply cap is reached. If the owner raises it, an owner with real code breaks mints until ownership moves.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  name: MBH
  code: verified
  code_url: https://etherscan.io/address/0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  file: contracts/MBH.sol
  line: 119
  has: address signerOwner = signatureWallet(wallet,_tokenAmount,_timestamp,_signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  file: contracts/MBH.sol
  line: 120
  has: require(signerOwner == owner(), "Not authorized to mint");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: owner()(address)
  is: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
  says: Its owner is 0x999e4cea53a73f47b95d35f47cde1491194d61e8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  file: contracts/MBH.sol
  line: 114
  has: 'require(total + _tokenAmount <= MAX_ELEMENTS, "Max limit");'
  says: 'mint needs the minted count plus the amount within MAX_ELEMENTS, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: total
  call: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: totalToken()(uint256)
  is: 8888
  says: '8,888 tokens are minted'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max
  call: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: MAX_ELEMENTS()(uint256)
  is: 8888
  says: 'The supply cap is 8,888, so no positive amount fits'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: mint-reverts
  call: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: mint(uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '0x'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Max limit'
  says: 'A mint of one token stops at this check (the sale itself is open)'
  for:
  - what
  - notes
- id: cap-setter
  source: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  file: contracts/MBH.sol
  lines:
  - 169
  - 170
  has: 'function setMaxElement(uint256 _max) public onlyOwner{ MAX_ELEMENTS = _max;'
  says: 'The owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01'
  fn: owner()(address)
  is: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
  says: 'The owner can raise the cap; it is also the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
  is: empty
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x999e4cea53a73f47b95d35f47cde1491194d61e8'
  is: 0
  says: 'The owner''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: mint (MBH.sol:110) checks an owner ECDSA signature, no 1271; 8888/8888 minted (Max limit revert); setMaxElement and transferOwnership are onlyOwner, owner EOA"
  claims: "7fa0a1eb6cb0f4088393657d49f537673059ce57d4fbb0f88f6182af7dd7c262"
related: []
---

## What happens

MBH's mint, its only signed function, is dormant: all 8,888 tokens of the cap are minted. The owner can raise the cap; then mints need the owner's ECDSA signature, and fail if that account takes real code. EIP-7702 delegations still work. transferOwnership can move the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01#code) needs the amount to fit under the cap and checks an ECDSA signature against the owner.
- [setMaxElement and transferOwnership](https://etherscan.io/address/0xfc2068c3d47b575a60f6a4a7bf60dea0ac368e01#code) raise the cap and change the owner, who is the signer.
- 8,888 of 8,888 tokens are minted; the owner is [0x999e…61e8](https://etherscan.io/address/0x999e4cea53a73f47b95d35f47cde1491194d61e8), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MBH.sol, line 110) recovers a signer on line 119 and tests it on line 120 against its owner (owner() returns 0x999e4cea53a73f47b95d35f47cde1491194d61e8). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalToken() and MAX_ELEMENTS are both 8,888, and mint (line 114) needs total + amount within the cap; the sale is not paused, and a one-token mint reverts with "Max limit". An amount of zero reaches the signature but mints nothing. The owner, an account without code that has sent no transaction, so presumed able to act, can raise the cap with setMaxElement (line 169); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the reached supply cap and the owner's setMaxElement that reopens it; migration notice and rating stand.
