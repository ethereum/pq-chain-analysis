---
id: xyzzybots-3d3940b0-rotate-signer-before-migrating
format: 2
title: 'XyzzyBots: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed presale is off while the public sale runs. If the owner turns it on, a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  name: XyzzyBots
  code: verified
  code_url: https://etherscan.io/address/0x3d3940b0d377755ae8745ece7760efa01c061025#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01b572b2eafa12b68db74c84ceee2794fb1a6310'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  file: contracts/XyzzyBots.sol
  line: 157
  has: return admin == _rawHash.recover(_sig);
  says: checkWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  file: contracts/XyzzyBots.sol
  line: 70
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3029cac2426d7a6b4862642f8d6b01fa9e9bcc24'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-branch
  source: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  file: 'contracts/XyzzyBots.sol'
  line: 140
  has: 'if (preSaleIsActive) {'
  says: 'mint checks the signature only while preSaleIsActive is true'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-limit
  source: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  file: 'contracts/XyzzyBots.sol'
  line: 143
  has: 'require(ownerTokenCount.add(numberOfTokens) <= nftPerAddressLimit, "Max NFT per address exceeded");'
  says: 'The signed presale caps a wallet at nftPerAddressLimit; the public branch has no such cap'
  for:
  - what
  - evidence-1
  - notes
- id: presale-limit-now
  call: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  fn: 'nftPerAddressLimit()(uint256)'
  is: 4
  says: 'The presale per-wallet limit is 4'
  for:
  - what
  - notes
- id: presale-off
  call: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  fn: 'preSaleIsActive()(bool)'
  is: 'false'
  says: 'preSaleIsActive is false at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-on
  call: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  fn: 'saleIsActive()(bool)'
  is: 'true'
  says: 'The public sale is on at the block'
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  file: 'contracts/XyzzyBots.sol'
  lines:
  - 81
  - 82
  has: 'function flipPreSaleState() public onlyOwner { preSaleIsActive = !preSaleIsActive;'
  says: 'The owner can turn the presale on'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3d3940b0d377755ae8745ece7760efa01c061025'
  fn: 'owner()(address)'
  is: '0x01b572b2eafa12b68db74c84ceee2794fb1a6310'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0x01b572b2eafa12b68db74c84ceee2794fb1a6310'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0x01b572b2eafa12b68db74c84ceee2794fb1a6310'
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
  note: "tools/verify_card.py, another model, from --prepare: preSaleIsActive false while public sale runs; owner EOA can flipPreSaleState and setAdmin; presale caps wallets at 4, so the public branch is other terms"
  claims: "f078aff8b13e26351ebac247fa8c16723f3ba27ad157f667135db0436af11f16"
related: []
---

## What happens

XyzzyBots' signed presale is dormant: preSaleIsActive is false and the public sale, with no per-wallet limit, runs instead. The owner can turn the presale on; then mints need the admin's ECDSA signature and fail if that account takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x3d3940b0d377755ae8745ece7760efa01c061025#code) checks the admin's signature and a per-wallet limit of 4 only while preSaleIsActive is true; the public branch has neither.
- [flipPreSaleState](https://etherscan.io/address/0x3d3940b0d377755ae8745ece7760efa01c061025#code) turns the presale on; only the owner can call it, and setAdmin replaces the signer.
- The presale is off and the public sale on; the owner is [0x01b5…6310](https://etherscan.io/address/0x01b572b2eafa12b68db74c84ceee2794fb1a6310), an account without code.

## Reviewer notes

### Mechanism

checkWhitelisted (contracts/XyzzyBots.sol, line 155) recovers a signer on line 157 and tests it on line 157 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (contracts/XyzzyBots.sol, line 70) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleIsActive is false (mint, line 140, signs only while it is true); the public sale runs without the presale limit of 4 per wallet (line 143), a different act. The owner, an account without code that has sent transactions, can turn the presale on with flipPreSaleState (line 81); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states preSaleIsActive off beside a public sale without its per-wallet limit, and the owner's flipPreSaleState that reopens it; migration notice and rating stand.
