---
id: mendernft-883e9ef3-rotate-signer-before-migrating
format: 2
title: 'MenderNFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'contriSigner and teamSigner are both the zero address; the owner can set live keys with setSigner to reopen contriMint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  name: MenderNFT
  code: verified
  code_url: https://etherscan.io/address/0x883e9ef3391a43daba2dff04b64b1f2921e55c1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b15354ad1657b13c51c599fa1c81cefe9316c4e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  file: MenderNFT.sol
  line: 1748
  has: ).recover(signature),
  says: contriMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  file: MenderNFT.sol
  line: 1752
  has: contriMinted[msg.sender] = true;
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  file: MenderNFT.sol
  line: 1840
  has: function setSigner(address contriSigner_,address teamSigner_) external onlyOwner
  says: setSigner changes both signers; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-zero
  storage: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  slot: 20
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'contriSigner (slot 20) is the zero address at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: team-signer-zero
  storage: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  slot: 21
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'teamSigner (slot 21) is also the zero address at the block'
  for:
  - what
  - notes
- id: owner
  call: '0x883e9ef3391a43daba2dff04b64b1f2921e55c1a'
  fn: 'owner()(address)'
  is: '0x5b15354ad1657b13c51c599fa1c81cefe9316c4e'
  says: 'The owner can call setSigner to replace both signers'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x5b15354ad1657b13c51c599fa1c81cefe9316c4e'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x5b15354ad1657b13c51c599fa1c81cefe9316c4e'
  min: 1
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
  note: "tools/verify_card.py, another model, from --prepare: contriSigner (slot 20) and teamSigner (slot 21) are zero at the block; setSigner (MenderNFT.sol:1840) is onlyOwner and the owner is a codeless EOA"
  claims: "d1e67b05e7345c3c7d996e26f210a8ab4de044b3a71030e9c475fdc08992cd33"
related: []
---

## What happens

MenderNFT's contriMint is dormant: contriSigner, the signer it checks, is the zero address, so no signature matches; teamSigner is zero too. The owner can set both with setSigner. A signer whose account later takes real code has its signatures refused; an EIP-7702 delegation keeps working.

## Evidence

- [contriMint](https://etherscan.io/address/0x883e9ef3391a43daba2dff04b64b1f2921e55c1a#code) checks the signature against contriSigner, the zero address at the block.
- [setSigner](https://etherscan.io/address/0x883e9ef3391a43daba2dff04b64b1f2921e55c1a#code) sets contriSigner and teamSigner; only the owner can call it.
- The owner is [0x5B15…6C4E](https://etherscan.io/address/0x5b15354ad1657b13c51c599fa1c81cefe9316c4e), an account without code.

## Reviewer notes

### Mechanism

contriMint (MenderNFT.sol, line 1739) recovers a signer on line 1748 and tests it on line 1752 against contriSigner, the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (MenderNFT.sol, line 1840) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: contriSigner (slot 20) and teamSigner (slot 21) are both the zero address, so ECDSA.recover's result (never address(0) for a valid signature) can never match either. The owner, an account without code that has sent transactions, can set both with setSigner (line 1840); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both signers are the zero address and the owner's setSigner that reopens them; the action and notes name setSigner, not contriMint, as the function that changes the signers; migration notice and rating stand.
