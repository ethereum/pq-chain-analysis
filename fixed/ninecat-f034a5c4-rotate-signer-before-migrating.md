---
id: ninecat-f034a5c4-rotate-signer-before-migrating
format: 2
title: 'NineCat: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  name: NineCat
  code: verified
  code_url: https://etherscan.io/address/0xf034a5c40975086c54f0af5d2fb1a86176831363#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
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
  source: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  file: contracts/NC/NineCat.sol
  line: 85
  has: return ECDSA.recover(hash, signature) == signer;
  says: checkPresaleEligibility recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  file: contracts/NC/NineCat.sol
  line: 132
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3daddaad4effe13fb5a99886b6477e8be615078f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  file: 'contracts/NC/NineCat.sol'
  line: 55
  has: 'require(presaleStarted, "e1");'
  says: 'mintPresale, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  fn: 'presaleStarted()(bool)'
  is: false
  says: 'At the block presaleStarted() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  file: 'contracts/NC/NineCat.sol'
  lines:
  - 136
  - 137
  has: 'function togglePresaleStarted() external onlyOwner {'
  says: 'The owner can turn it on with togglePresaleStarted'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf034a5c40975086c54f0af5d2fb1a86176831363'
  fn: 'owner()(address)'
  is: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleStarted, \"e1\");') that fails at the block ( fn: 'presaleStarted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function togglePresaleStarted() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "19386e2872de9fbbf3e279156e7fb89d4efe55c520889af90e3d5aff5ccad386"
related: []
---

## What happens

NineCat checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkPresaleEligibility](https://etherscan.io/address/0xf034a5c40975086c54f0af5d2fb1a86176831363#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePresaleStarted](https://etherscan.io/address/0xf034a5c40975086c54f0af5d2fb1a86176831363#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x3dad…078f](https://etherscan.io/address/0x3daddaad4effe13fb5a99886b6477e8be615078f), an account without code.

## Reviewer notes

### Mechanism

checkPresaleEligibility (contracts/NC/NineCat.sol, line 79) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/NC/NineCat.sol, line 132) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleStarted() is false, so mintPresale, the signed entry, reverts at line 55. The owner, an account without code that has sent transactions, can turn it on with togglePresaleStarted (line 136); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
