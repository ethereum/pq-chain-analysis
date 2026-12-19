---
id: arhotverse-d1a3f480-rotate-signer-before-migrating
format: 2
title: 'ARHOTVERSE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  name: ARHOTVERSE
  code: verified
  code_url: https://etherscan.io/address/0xd1a3f480597118725b89c43c3de9f5e3111d0f19#code
  copies: 1
  upgradeable: 'no'
  admin: '0x123456e22cef7b6f677c8544778f2fab04d6c305'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWL before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  file: contracts/ARHOTVERSE.sol
  line: 141
  has: address signer = digestSign(r, s, v, quota);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  file: contracts/ARHOTVERSE.sol
  line: 142
  has: require(signer == signerWL, "Incorrect signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  file: contracts/ARHOTVERSE.sol
  line: 77
  has: function setSignerWL
  says: setSignerWL changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  fn: signerWL()(address)
  is: '0xdaf2ff8ebe2396df7065835f631dce6feffa0c19'
  says: The signer it keeps in storage is 0xdaf2ff8ebe2396df7065835f631dce6feffa0c19 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdaf2ff8ebe2396df7065835f631dce6feffa0c19'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  file: 'ARHOTVERSE.sol'
  line: 133
  has: 'require(isWhitelistSale, "Whitelist sale not start yet");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  fn: 'isWhitelistSale()(bool)'
  is: false
  says: 'isWhitelistSale at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  file: 'ARHOTVERSE.sol'
  lines: [91, 92]
  has: 'function enableWhitelistSale() external onlyOwner{ isWhitelistSale = true;'
  says: 'the owner can turn it on with enableWhitelistSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd1a3f480597118725b89c43c3de9f5e3111d0f19'
  fn: 'owner()(address)'
  is: '0x123456e22cef7b6f677c8544778f2fab04d6c305'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint ecrecovers and requires the stored signerWL (lines 141-142, 182); owner-only setSignerWL (line 77) rotates it; signer 0xdaf2\u20260c19 has no code; no 1271 selector."
  claims: "3b41e1445ee95cc4341908e0ce132905e372574e483ce833cfecc4ae30b94d8d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (isWhitelistSale() read; ARHOTVERSE.sol:133); the owner can reopen it with enableWhitelistSale (line 91); recovery against the signer, no 1271 selector."
  claims: "147aabacffb3883ca6afe9b22748674e9da5189a4c5c32a759a6466def95c4f0"
related: []
---

## What happens

ARHOTVERSE's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: isWhitelistSale is off. The owner can turn it on; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xd1a3f480597118725b89c43c3de9f5e3111d0f19#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWL and enableWhitelistSale](https://etherscan.io/address/0xd1a3f480597118725b89c43c3de9f5e3111d0f19#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0xdaf2…0c19](https://etherscan.io/address/0xdaf2ff8ebe2396df7065835f631dce6feffa0c19), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/ARHOTVERSE.sol, line 131) recovers a signer on line 141 and tests it on line 142 against the signer it keeps in storage (signerWL() returns 0xdaf2ff8ebe2396df7065835f631dce6feffa0c19). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWL (contracts/ARHOTVERSE.sol, line 77) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelistSale() is false at the block, so whitelistMint reverts (line 133). The owner, an account without code that has sent transactions, can turn it on with enableWhitelistSale (line 91); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
