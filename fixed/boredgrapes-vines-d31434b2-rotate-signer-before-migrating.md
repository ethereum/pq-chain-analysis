---
id: boredgrapes-vines-d31434b2-rotate-signer-before-migrating
format: 2
title: 'BoredGrapes_Vines: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner or the dev reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  name: BoredGrapes_Vines
  code: verified
  code_url: https://etherscan.io/address/0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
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
  source: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  file: BoredGrapes_Vines.sol
  line: 2223
  has: require(signerAddress == ECDSA.recover( _hashMessage( msg.sender), signature), "invalid hash or signature");
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  file: BoredGrapes_Vines.sol
  line: 2268
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  file: 'BoredGrapes_Vines.sol'
  line: 2222
  has: 'require(presaleEnabled, "Presale minting disabled");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  fn: 'presaleEnabled()(bool)'
  is: false
  says: 'presaleEnabled at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  file: 'BoredGrapes_Vines.sol'
  lines: [2284, 2285]
  has: 'function toggleMinting(bool _presaleEnabled, bool _publicSaleEnabled) external devOrOwner{ presaleEnabled = _presaleEnabled;'
  says: 'the owner or the dev can turn it on with toggleMinting'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d'
  fn: 'owner()(address)'
  is: '0xbce824e921259749fbb77a10dc5ef64f546124c9'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint (line 2223) checks ECDSA.recover against the stored signerAddress, and no isValidSignature selector exists; setSigner (line 2268, devOrOwner) replaces the signer."
  claims: "a76eb11d47690a49ef52f18d378e39fdb959a3499afc0d595f8589a142a314fb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleEnabled() read; BoredGrapes_Vines.sol:2222); the owner or the dev can reopen it with toggleMinting (line 2284); recovery against the signer, no 1271 selector."
  claims: "5924b10f00cdd3a3c62e7518459a3e7b2ea516831dc02c3105fe66b4a684f5ab"
related: []
---

## What happens

BoredGrapes_Vines's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner or the dev can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d#code) changes the signer.
- At the block the presale is off; the owner or the dev can turn it on with [toggleMinting](https://etherscan.io/address/0xd31434b2ca2ec7ae4d88691fbc3fae316c5cd07d#code).

## Reviewer notes

### Mechanism

presaleMint (BoredGrapes_Vines.sol, line 2221) recovers a signer on line 2223 and tests it on line 2223 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (BoredGrapes_Vines.sol, line 2268) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleEnabled() is false, so presaleMint reverts at line 2222. The owner, an account without code that has sent transactions, or the dev can turn it on with toggleMinting (line 2284); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
