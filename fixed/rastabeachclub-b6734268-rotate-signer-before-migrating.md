---
id: rastabeachclub-b6734268-rotate-signer-before-migrating
format: 2
title: 'RastaBeachClub: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb67342688ca1fc5962172f8c297583b891340e55'
  name: RastaBeachClub
  code: verified
  code_url: https://etherscan.io/address/0xb67342688ca1fc5962172f8c297583b891340e55#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20682203537bd2a16dca66c5874f6aacf26f54bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: If a signer is set again, replace it with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb67342688ca1fc5962172f8c297583b891340e55'
  file: src/contracts/RastaBeachClub.sol
  line: 43
  has: address recover = recoverSignerAddress(msg.sender, signature);
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb67342688ca1fc5962172f8c297583b891340e55'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb67342688ca1fc5962172f8c297583b891340e55'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb67342688ca1fc5962172f8c297583b891340e55'
  file: src/contracts/RastaBeachClub.sol
  line: 44
  has: require(recover == signer, "Address not whitelisted for sale");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb67342688ca1fc5962172f8c297583b891340e55'
  file: src/contracts/RastaBeachClub.sol
  line: 102
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb67342688ca1fc5962172f8c297583b891340e55'
  fn: getSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb67342688ca1fc5962172f8c297583b891340e55'
  file: 'RastaBeachClub.sol'
  line: 42
  has: 'require(isPreSale, "Private Sale is not active");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb67342688ca1fc5962172f8c297583b891340e55'
  fn: 'isPreSale()(bool)'
  is: false
  says: 'isPreSale at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb67342688ca1fc5962172f8c297583b891340e55'
  file: 'RastaBeachClub.sol'
  lines: [118, 119]
  has: 'function togglePreSale() external onlyOwner { isPreSale = !isPreSale;'
  says: 'the owner can turn it on with togglePreSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb67342688ca1fc5962172f8c297583b891340e55'
  fn: 'owner()(address)'
  is: '0x20682203537bd2a16dca66c5874f6aacf26f54bd'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (isPreSale() read; RastaBeachClub.sol:42); the owner can reopen it with togglePreSale (line 118); recovery against the signer, no 1271 selector."
  claims: "c31dc775fd1647037f6c31a2a641acfb1fe7855ed3963b4ee8ce805801c0b0e4"
related: []
---

## What happens

RastaBeachClub's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: isPreSale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xb67342688ca1fc5962172f8c297583b891340e55#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePreSale](https://etherscan.io/address/0xb67342688ca1fc5962172f8c297583b891340e55#code) change the signer and reopen presaleMint, which is shut at the block.
- No signer is set at the block: [getSigner()](https://etherscan.io/address/0xb67342688ca1fc5962172f8c297583b891340e55#readContract) returns the zero address.

## Reviewer notes

### Mechanism

presaleMint (src/contracts/RastaBeachClub.sol, line 41) recovers a signer on line 43 and tests it on line 44 against the signer it keeps in storage (getSigner() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/contracts/RastaBeachClub.sol, line 102) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPreSale() is false at the block, so presaleMint reverts (line 42). The owner, an account without code that has sent transactions, can turn it on with togglePreSale (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
