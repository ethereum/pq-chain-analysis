---
id: metabountyhuntress-128da201-rotate-signer-before-migrating
format: 2
title: 'MetaBountyHuntress: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply cap is reached. If the owner raises it, a signer with real code breaks mints until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  name: MetaBountyHuntress
  code: verified
  code_url: https://etherscan.io/address/0x128da201549e4b17f23a41fdf095fd9428e7be7d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x865feb779303e846fadaf9821163ba56609449db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  file: contracts/MetaBountyHuntress.sol
  line: 147
  has: address signerOwner = signatureWallet(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  file: contracts/MetaBountyHuntress.sol
  line: 153
  has: 'require(signerOwner == signerAddress, "MBH II: Not authorized to mint");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  file: contracts/MetaBountyHuntress.sol
  line: 261
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe8f515990db3ef189c781021a64f14ac6e42de27'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  file: contracts/MetaBountyHuntress.sol
  line: 138
  has: 'require(total + _tokenAmount <= MAX_ELEMENTS, "MBH II: Max limit");'
  says: 'mint needs the minted count plus the amount within MAX_ELEMENTS, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: total
  call: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  fn: totalToken()(uint256)
  is: 8888
  says: '8,888 tokens are minted'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max
  call: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  fn: MAX_ELEMENTS()(uint256)
  is: 8888
  says: 'The supply cap is 8,888, so no positive amount fits'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: mint-reverts
  call: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  fn: mint(uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '0x'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'MBH II: Max limit'
  says: 'A mint of one token stops at this check (the sale itself is open)'
  for:
  - what
  - notes
- id: cap-setter
  source: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  file: contracts/MetaBountyHuntress.sol
  lines:
  - 200
  - 201
  has: 'function setMaxElement(uint256 _max) public onlyOwner { MAX_ELEMENTS = _max;'
  says: 'The owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x128da201549e4b17f23a41fdf095fd9428e7be7d'
  fn: owner()(address)
  is: '0x865feb779303e846fadaf9821163ba56609449db'
  says: 'The owner can raise the cap and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x865feb779303e846fadaf9821163ba56609449db'
  is: empty
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x865feb779303e846fadaf9821163ba56609449db'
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
  note: "tools/verify_card.py, another model, from --prepare: mint (MetaBountyHuntress.sol:147-153) checks stored signer, no 1271; 8888/8888 (Max limit revert); owner can setMaxElement and updateSignerAddress"
  claims: "1af037c6ccb848ba1a95e0a42b24c8a225a7baffa7343f400f747b22d1852a17"
related: []
---

## What happens

MetaBountyHuntress's mint, its only signed function, is dormant: all 8,888 tokens of the cap are minted. The owner can raise the cap; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x128da201549e4b17f23a41fdf095fd9428e7be7d#code) needs the amount to fit under the cap and checks an ECDSA signature against the stored signer.
- [setMaxElement and updateSignerAddress](https://etherscan.io/address/0x128da201549e4b17f23a41fdf095fd9428e7be7d#code) raise the cap and replace the signer; only the owner can call them.
- 8,888 of 8,888 tokens are minted; the owner is [0x865f…49db](https://etherscan.io/address/0x865feb779303e846fadaf9821163ba56609449db), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MetaBountyHuntress.sol, line 131) recovers a signer on line 147 and tests it on line 153 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MetaBountyHuntress.sol, line 261) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalToken() and MAX_ELEMENTS are both 8,888, and mint (line 138) needs total + amount within the cap; the sale is not paused, and a one-token mint reverts with "MBH II: Max limit". An amount of zero reaches the signature but mints nothing. The owner, an account without code that has sent no transaction, so presumed able to act, can raise the cap with setMaxElement (line 200); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the reached supply cap and the owner's setMaxElement that reopens it; migration notice and rating stand.
