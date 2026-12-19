---
id: tamagotchiegg-26a1bcfa-rotate-signer-before-migrating
format: 2
title: 'TamagotchiEgg: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No egg is minted. If the owner mints eggs, a signer with real code breaks hatching.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  name: TamagotchiEgg
  code: verified
  code_url: https://etherscan.io/address/0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdff3d0b09dd719daf6ec032c0d8578d632d67560'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  file: contracts/TamagotchiEgg.sol
  line: 197
  has: if (digest.recover(sig) != hatchOracle) revert BadSignature();
  says: hatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  file: contracts/TamagotchiEgg.sol
  line: 232
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  fn: hatchOracle()(address)
  is: '0xbaaaf5b16028135b486da8f1e857badb03de13d7'
  says: The signer it keeps in storage is 0xbaaaf5b16028135b486da8f1e857badb03de13d7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbaaaf5b16028135b486da8f1e857badb03de13d7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  file: contracts/TamagotchiEgg.sol
  line: 191
  has: if (ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
  says: hatch, the signed entry, reverts before the signature unless the caller owns an existing egg
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  fn: totalMinted()(uint256)
  is: 0
  says: At the block no egg has been minted, so ownerOf reverts for every token and the guard fails
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  file: contracts/TamagotchiEgg.sol
  line: 94
  has: function ownerMint(address to, uint256 quantity) external onlyOwner {
  says: The owner can mint eggs with ownerMint
  for:
  - what
  - evidence-2
  - notes
- id: guard-cap
  call: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  fn: maxSupply()(uint256)
  is: 10000
  says: The supply cap is 10,000, so eggs can still be minted
  for:
  - notes
- id: owner
  call: '0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8'
  fn: owner()(address)
  is: '0xdff3d0b09dd719daf6ec032c0d8578d632d67560'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xdff3d0b09dd719daf6ec032c0d8578d632d67560'
  is: empty
  says: The owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xdff3d0b09dd719daf6ec032c0d8578d632d67560'
  min: 103
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: hatch (TamagotchiEgg.sol:197) compares an ECDSA recovery with the stored hatchOracle, which has no code; there is no 1271 path; the owner can replace it with setOracle (line 232)."
  claims: "cf6618888df374f394d8de6d2a884d6dc6a4f2ff6c7c16f434bf98dcb76cc7be"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hatch (TamagotchiEgg.sol:191) requires ownerOf(tokenId)==msg.sender before the recover on line 197; totalMinted is 0 so ownerOf reverts; ownerMint (line 94, onlyOwner) can mint under maxSupply 10000"
  claims: "f9e57a41b4a2da1f3f8aa3c1e671089e12f08fe5ddf8890596012fe0c0847aae"
related: []
---

## What happens

TamagotchiEgg checks the signer's ECDSA signature to hatch an egg, but no egg has been minted, so hatch cannot run. The owner can mint eggs; then a signer that takes real code breaks hatching. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [hatch](https://etherscan.io/address/0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle and ownerMint](https://etherscan.io/address/0x26a1bcfa059a8d48baea7b0f966d25bf4e836cc8#code) change the signer and mint the eggs that hatching, off while none exist, needs; only the owner can call them.
- The signer at the block is [0xbaaa…13d7](https://etherscan.io/address/0xbaaaf5b16028135b486da8f1e857badb03de13d7), an account without code.

## Reviewer notes

### Mechanism

hatch (contracts/TamagotchiEgg.sol, line 190) recovers a signer on line 197 and tests it on line 197 against the signer it keeps in storage (hatchOracle() returns 0xbaaaf5b16028135b486da8f1e857badb03de13d7). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (contracts/TamagotchiEgg.sol, line 232) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalMinted() is 0, so no egg exists and hatch, the signed entry, reverts at line 191 (ownerOf) before the signature. The owner, an account without code that has sent transactions, can mint eggs with ownerMint (line 94) under the cap of 10,000; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
