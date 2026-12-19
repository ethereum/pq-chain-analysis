---
id: gremlintown-247133f8-rotate-signer-before-migrating
format: 2
title: 'GremlinTown: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  name: GremlinTown
  code: verified
  code_url: https://etherscan.io/address/0x247133f8145bd1e42589e326e2f5baaecac6f1e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd12b8b90e7d4046d3e28f87006bc7caa0c960cf1'
value:
  usd: 563
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  file: GremlinTown.sol
  line: 1943
  has: return (keccak256(data).toEthSignedMessageHash().recover(signature) == signer);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  file: GremlinTown.sol
  line: 1959
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  fn: getSigner()(address)
  is: '0x4557674ea101c7594a68263d735bacd0ae57e569'
  says: The signer it keeps in storage is 0x4557674ea101c7594a68263d735bacd0ae57e569 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4557674ea101c7594a68263d735bacd0ae57e569'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  file: 'GremlinTown.sol'
  line: 1904
  has: 'require(SaleStatus, "Sale has not started");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  fn: 'SaleStatus()(bool)'
  is: false
  says: 'SaleStatus at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  file: 'GremlinTown.sol'
  lines: [1955, 1956]
  has: 'function setSaleStates(bool new_SaleStatus) external onlyOwner{ SaleStatus = new_SaleStatus;'
  says: 'the owner can turn it on with setSaleStates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x247133f8145bd1e42589e326e2f5baaecac6f1e8'
  fn: 'owner()(address)'
  is: '0xd12b8b90e7d4046d3e28f87006bc7caa0c960cf1'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (SaleStatus() read; GremlinTown.sol:1904); the owner can reopen it with setSaleStates (line 1955); recovery against the signer, no 1271 selector."
  claims: "df20243c1f3275f9abddef204127be6da8cc7e07a53be1bd93f23bebb7b6dab5"
related: []
---

## What happens

GremlinTown's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: SaleStatus is off. The owner can turn it on; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x247133f8145bd1e42589e326e2f5baaecac6f1e8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleStates](https://etherscan.io/address/0x247133f8145bd1e42589e326e2f5baaecac6f1e8#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x4557…e569](https://etherscan.io/address/0x4557674ea101c7594a68263d735bacd0ae57e569), an account without code.

## Reviewer notes

### Mechanism

verifySignature (GremlinTown.sol, line 1942) recovers a signer on line 1943 and tests it on line 1943 against the signer it keeps in storage (getSigner() returns 0x4557674ea101c7594a68263d735bacd0ae57e569). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (GremlinTown.sol, line 1959) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SaleStatus() is false at the block, so whitelistMint reverts (line 1904). The owner, an account without code that has sent transactions, can turn it on with setSaleStates (line 1955); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
