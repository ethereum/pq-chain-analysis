---
id: moonmuttz-796188b0-rotate-signer-before-migrating
format: 2
title: 'MoonMuttz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  name: MoonMuttz
  code: verified
  code_url: https://etherscan.io/address/0x796188b0ca32c129c0cc8a38356715f7b85a4476#code
  copies: 1
  admin: '0xce9f80168d2699d5bfd0bf5fe979e33b214fea89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  file: contracts/MoonMuttz.sol
  line: 82
  has: address signer = getSignerAddress(msg.sender, signature);
  says: buyTokensOnPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  file: contracts/MoonMuttz.sol
  line: 83
  has: 'require(signer != address(0) && signer == _signer, ''claim: Invalid signature!'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  file: contracts/MoonMuttz.sol
  line: 154
  has: function changeSignerAddress
  says: changeSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  file: 'contracts/MoonMuttz.sol'
  line: 70
  has: 'require(preSaleActive, ''Sale is closed at this moment'');'
  says: 'buyTokensOnPresale, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  fn: 'preSaleActive()(bool)'
  is: false
  says: 'At the block preSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  file: 'contracts/MoonMuttz.sol'
  lines:
  - 118
  - 121
  has: 'function triggerPresale() public onlyOwner {'
  says: 'The owner can turn it on with triggerPresale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x796188b0ca32c129c0cc8a38356715f7b85a4476'
  fn: 'owner()(address)'
  is: '0xce9f80168d2699d5bfd0bf5fe979e33b214fea89'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 83 requires the ECDSA-recovered address to equal stored _signer, the code has no 1271 selector, and owner-only changeSignerAddress (line 154) rotates it; the owner is a live account with no code."
  claims: "c41eccb2d3a744a035a5b7191393f712c3a67a5247b2279c5d38bd422055850e"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(preSaleActive, ''Sale is closed at this moment'');') that fails at the block ( fn: 'preSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function triggerPresale() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "932e19a62a477771666823c7ac722e15bd3a1d997d86ef61966b9be177b5840d"
related: []
---

## What happens

MoonMuttz checks the signer's ECDSA signature for presale buys, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyTokensOnPresale](https://etherscan.io/address/0x796188b0ca32c129c0cc8a38356715f7b85a4476#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSignerAddress and triggerPresale](https://etherscan.io/address/0x796188b0ca32c129c0cc8a38356715f7b85a4476#code) change the signer and turn the presale on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

buyTokensOnPresale (contracts/MoonMuttz.sol, line 69) recovers a signer on line 82 and tests it on line 83 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSignerAddress (contracts/MoonMuttz.sol, line 154) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleActive() is false, so buyTokensOnPresale, the signed entry, reverts at line 70. The owner, an account without code that has sent transactions, can turn it on with triggerPresale (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
