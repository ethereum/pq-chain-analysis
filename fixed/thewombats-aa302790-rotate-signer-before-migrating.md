---
id: thewombats-aa302790-rotate-signer-before-migrating
format: 2
title: 'TheWombats: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public sale is on, which shuts the presale. If the owner toggles it off, a signer with real code breaks preMint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa30279047196598f8645a2356a065213b4a1bac'
  name: TheWombats
  code: verified
  code_url: https://etherscan.io/address/0xaa30279047196598f8645a2356a065213b4a1bac#code
  copies: 1
  admin: '0xf502dbe9ec39e44fddb6c69e15ef6d6d63503adc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Replace the signer with setWhiteListSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaa30279047196598f8645a2356a065213b4a1bac'
  file: TheWombats.sol
  line: 1521
  has: require(recover(hash,signature) == WHITELIST_SIGNER, "Invalid Signature");
  says: preMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaa30279047196598f8645a2356a065213b4a1bac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaa30279047196598f8645a2356a065213b4a1bac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaa30279047196598f8645a2356a065213b4a1bac'
  file: TheWombats.sol
  line: 1482
  has: function setWhiteListSigner
  says: setWhiteListSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xaa30279047196598f8645a2356a065213b4a1bac'
  fn: WHITELIST_SIGNER()(address)
  is: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  says: The signer it keeps in storage is 0x5fb0cb478cda3e95467045f7a256094094fa19e1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xaa30279047196598f8645a2356a065213b4a1bac'
  file: TheWombats.sol
  line: 1508
  has: 'require(saleIsActive == false, "Impossible Pre-Mint a Wombat when sale is active");'
  says: 'preMint runs only while the public sale is off, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0xaa30279047196598f8645a2356a065213b4a1bac'
  fn: 'saleIsActive()(bool)'
  is: true
  says: 'The public sale is on at the block, so preMint reverts'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xaa30279047196598f8645a2356a065213b4a1bac'
  file: TheWombats.sol
  line: 1486
  has: 'function toggleSale() public onlyOwner {'
  says: 'Only the owner can reopen it with toggleSale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xaa30279047196598f8645a2356a065213b4a1bac'
  fn: 'owner()(address)'
  is: '0xf502dbe9ec39e44fddb6c69e15ef6d6d63503adc'
  says: 'The owner can switch the sale and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xf502dbe9ec39e44fddb6c69e15ef6d6d63503adc'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xf502dbe9ec39e44fddb6c69e15ef6d6d63503adc'
  min: 1
  says: 'The owner has sent transactions, so its key can still call toggleSale'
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
  note: "tools/verify_card.py, another model, from --prepare: preMint needs saleIsActive false (true at block); owner's toggleSale reopens, setWhiteListSigner rotates; signer has no code; no 1271"
  claims: "eb9d34422f0ffc3c30c8b8f1d3f72613598791db04044b3dc43aca35c77d9a46"
related: []
---

## What happens

TheWombats' preMint is dormant: it needs the public sale off, and the sale is on. The owner can switch it off with toggleSale; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [preMint](https://etherscan.io/address/0xaa30279047196598f8645a2356a065213b4a1bac#code) needs saleIsActive false, then checks an ECDSA signature over the buyer and its allowance against the stored signer.
- [toggleSale](https://etherscan.io/address/0xaa30279047196598f8645a2356a065213b4a1bac#code) switches the public sale; only the owner can call it.
- saleIsActive is true at the block; the owner is [0xf502…3adc](https://etherscan.io/address/0xf502dbe9ec39e44fddb6c69e15ef6d6d63503adc), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

preMint (TheWombats.sol, line 1505) recovers a signer on line 1521 and tests it on line 1521 against the signer it keeps in storage (WHITELIST_SIGNER() returns 0x5fb0cb478cda3e95467045f7a256094094fa19e1). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (TheWombats.sol, line 1482) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsActive is true and preMint (line 1508) needs it false. The owner, an account without code that has sent transactions, can switch it with toggleSale (line 1486). The public mint has no signed per-buyer allowance, so it is a different act.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public sale that shuts the presale and how it reopens; migration notice and rating stand.
