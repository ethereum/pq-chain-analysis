---
id: sapphirenft-dab3c6cb-rotate-signer-before-migrating
format: 2
title: 'SapphireNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Purchase is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  name: SapphireNFT
  code: verified
  code_url: https://etherscan.io/address/0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdee0519f7c7cb0f9843fa1e93b99255c89507a9c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  file: contracts/Sapphire.sol
  line: 40
  has: return _signerAddress == hash.recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  file: contracts/Sapphire.sol
  line: 138
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  file: 'Sapphire.sol'
  line: 44
  has: 'require(STATE == 1, "NOT_LIVE");'
  says: 'purchase reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  fn: 'STATE()(uint8)'
  is: 0
  says: 'STATE at the block: purchase is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  file: 'Sapphire.sol'
  lines: [130, 131]
  has: 'function startSale() external onlyOwner { STATE = 1;'
  says: 'the owner can set the state it needs with startSale'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14'
  fn: 'owner()(address)'
  is: '0xdee0519f7c7cb0f9843fa1e93b99255c89507a9c'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: purchase is shut at the block (STATE() read; Sapphire.sol:44); the owner can reopen it with startSale (line 130); recovery against the signer, no 1271 selector."
  claims: "a7336f6b640da26ca471f7fc032d8f062ba0f9b935ce03863b27e4754feb5523"
related: []
---

## What happens

SapphireNFT's purchase checks the stored signer's ECDSA signature, and at the block purchase is shut: STATE is not in the state purchase needs. The owner can set the state it needs; then a signer that takes real code breaks purchase. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14#code) changes the signer; only the owner can call it.
- At the block STATE is not in the state purchase needs; the owner can set the state it needs with [startSale](https://etherscan.io/address/0xdab3c6cb3482c8c0c352b4715ac031c37cfe2f14#code).

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/Sapphire.sol, line 39) recovers a signer on line 40 and tests it on line 40 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Sapphire.sol, line 138) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: STATE() is 0 at the block, so purchase reverts (line 44). The owner, an account without code that has sent transactions, can set the state it needs with startSale (line 130); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
