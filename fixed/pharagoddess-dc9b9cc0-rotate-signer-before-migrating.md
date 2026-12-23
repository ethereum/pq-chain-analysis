---
id: pharagoddess-dc9b9cc0-rotate-signer-before-migrating
format: 2
title: 'PharaGoddess: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale is open at the block. If the owner opens a presale, a signer with real code breaks presale mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  name: PharaGoddess
  code: verified
  code_url: https://etherscan.io/address/0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa58a1bb27eb2cdcc6b54c0cb4f9f6866206f9dfc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeDummy before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  file: PharaGoddess.sol
  line: 1974
  has: return dummy == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  file: PharaGoddess.sol
  line: 2058
  has: function changeDummy
  says: changeDummy changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  file: 'PharaGoddess.sol'
  line: 1980
  has: 'require(saleState == State.PreSale1 || saleState == State.PreSale2, "PreSale in not open yet!");'
  says: 'presaleMint runs only in a presale state'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState is NoSale at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  file: 'PharaGoddess.sol'
  lines: [1932, 1933]
  has: 'function switchToPreSale1(uint256 price, uint maxAmount) public onlyOwner { saleState = State.PreSale1;'
  says: 'the owner can open a presale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca'
  fn: 'owner()(address)'
  is: '0xa58a1bb27eb2cdcc6b54c0cb4f9f6866206f9dfc'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xa58a1bb27eb2cdcc6b54c0cb4f9f6866206f9dfc'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0xa58a1bb27eb2cdcc6b54c0cb4f9f6866206f9dfc'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage compares ecrecover with the stored dummy (line 1974), no 1271 selector; changeDummy (line 2058, onlyOwner) rotates it and the owner is a live account with no code."
  claims: "60aeaae6ec0f8aa06edff4d11eecadd2502c6badabe61f9dd503e1d39123e196"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: saleState() is 0 (NoSale) so presaleMint reverts at line 1980; switchToPreSale1 (line 1932) is onlyOwner, owner codeless with nonce"
  claims: "d90a5bae2f2c36e85fb57b2a160b7eaa15b3d3400f29737cd66627eeb69f05e0"
related: []
---

## What happens

PharaGoddess's presaleMint checks the stored signer's ECDSA signature and is shut at the block: no sale is open. If the owner opens a presale, a signer with real code breaks presale mints; EIP-7702 delegations still work.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeDummy and switchToPreSale1](https://etherscan.io/address/0xdc9b9cc080533bbd50c2f3e0da8fdae69993e3ca#code) change the signer and reopen presaleMint, which is shut at the block.

## Reviewer notes

### Mechanism

isValidAccessMessage (PharaGoddess.sol, line 1972) recovers a signer on line 1974 and tests it on line 1974 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeDummy (PharaGoddess.sol, line 2058) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0 (NoSale), so presaleMint reverts at line 1980. The owner, an account without code that has sent transactions, can open a presale with switchToPreSale1 (line 1932) or switchToPreSale2; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
