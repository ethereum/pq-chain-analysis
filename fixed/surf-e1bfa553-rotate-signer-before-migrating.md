---
id: surf-e1bfa553-rotate-signer-before-migrating
format: 2
title: 'Surf: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: It is sold out. If the owner raises the supply, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  name: Surf
  code: verified
  code_url: https://etherscan.io/address/0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa46b3fadb461e386cffb8c00c5c08d3414e55c49'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: contracts/Surf.sol
  line: 74
  has: .recover(signature);
  says: _verifyPresaleWhitelistSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: contracts/Surf.sol
  line: 75
  has: return (recoveredAddress != address(0) && recoveredAddress == signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: contracts/Surf.sol
  line: 78
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  fn: signer()(address)
  is: '0x220118434bf4c2af1234c984702203454fa8be21'
  says: The signer it keeps in storage is 0x220118434bf4c2af1234c984702203454fa8be21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x220118434bf4c2af1234c984702203454fa8be21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: 'contracts/Surf.sol'
  lines:
  - 48
  - 52
  has: 'totalSupply() + quantity <= presaleSupply,'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  fn: 'presaleSupply()(uint256)'
  is: 6000
  says: 'At the block presaleSupply() is 6000, the number already minted, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: 'contracts/Surf.sol'
  lines:
  - 187
  - 188
  has: 'function setPresaleSupply(uint256 _presaleSupply) external onlyOwner {'
  says: 'The owner can raise the supply with setPresaleSupply'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  fn: 'owner()(address)'
  is: '0xa46b3fadb461e386cffb8c00c5c08d3414e55c49'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: total-supply
  call: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  fn: 'totalSupply()(uint256)'
  is: 6000
  says: '6000 tokens are minted'
  for:
  - what
  - evidence-2
  - notes
- id: max-supply
  call: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  fn: 'maxSupply()(uint256)'
  is: 6000
  says: 'maxSupply is 6000'
  for:
  - what
  - evidence-2
  - notes
- id: max-setter
  source: '0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0'
  file: 'contracts/Surf.sol'
  line: 182
  has: 'function setMaxSupply(uint256 _maxSupply) external onlyOwner {'
  says: 'The owner can raise maxSupply with setMaxSupply'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Surf.sol:74-75 accepts only the stored signer, recovered with ECDSA and with no ERC-1271 path; setSigner (line 78) is owner-only; the signer and the owner have no code."
  claims: "faded9dc0f2e1a8fc3013aa4af41554d7950af705de98e5db46478cc69895b1b"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: presaleMint, the signed entry, reverts unless this guard holds; At the block presaleSupply() is 6000, the number already minted, so the guard fails; The owner can raise the supply with setPresaleSupply; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "e678ca047a96f9ffc7cc2fbe460eb8afc59ea9305ab950596b4730557ebe23ab"
related: []
---

## What happens

Surf checks the signer's ECDSA signature for presale mints, but it is sold out. The owner can raise the supply; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyPresaleWhitelistSignature](https://etherscan.io/address/0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresaleSupply](https://etherscan.io/address/0xe1bfa55317bdf6063fa119ec98811b4aa40e29b0#code) change the signer and raise the supply, which is sold out; only the owner can call them.
- The signer at the block is [0x2201…be21](https://etherscan.io/address/0x220118434bf4c2af1234c984702203454fa8be21), an account without code.

## Reviewer notes

### Mechanism

_verifyPresaleWhitelistSignature (contracts/Surf.sol, line 67) recovers a signer on line 74 and tests it on line 75 against the signer it keeps in storage (signer() returns 0x220118434bf4c2af1234c984702203454fa8be21). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Surf.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 6000, equal to presaleSupply() and maxSupply(), so presaleMint, the signed entry, reverts at lines 48-52. The owner, an account without code that has sent transactions, can raise both with setPresaleSupply (line 187) and setMaxSupply (line 182); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
