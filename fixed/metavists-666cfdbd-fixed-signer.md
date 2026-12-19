---
id: metavists-666cfdbd-fixed-signer
format: 2
title: 'Metavists: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale stage is over. If the owner sets it back, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  name: Metavists
  code: verified
  code_url: https://etherscan.io/address/0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41253eeaf77263afcba5141dd4524aef8796a71b'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  file: Metavists.sol
  line: 1488
  has: return dummy == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  file: Metavists.sol
  line: 1416
  has: address private dummy = 0x80E4929c869102140E69550BBECC20bEd61B080c;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  file: 'Metavists.sol'
  line: 1522
  has: 'require(contractState != ContractState.PUBLIC && contractState != ContractState.OFF, "Invalid state");'
  says: 'mintPresale, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  fn: 'contractState()(uint8)'
  is: 2
  says: 'At the block contractState() is 2, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  file: 'Metavists.sol'
  lines:
  - 1547
  - 1553
  has: 'function setContractState(uint contractState_) external onlyOwner {'
  says: 'The owner can set it back with setContractState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac'
  fn: 'owner()(address)'
  is: '0x41253eeaf77263afcba5141dd4524aef8796a71b'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(contractState != ContractState.PUBLIC && contractState != ContractState.OF) that fails at the block ( fn: 'contractState()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function setContractState(uint contractState_) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "b71ab10104ac3aa4d3bf2675155b2cfaa2b68cd3f6f17126bf55f70d31157900"
related: []
---

## What happens

Metavists checks the signer's ECDSA signature for presale mints, but the sale is in its public stage. The owner can set it back; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x666cfdbd5ee63150ced65b5842fdaf16d48e40ac#code) and nothing rewrites it; the presale stage is over, and the owner can set it back with setContractState.

## Reviewer notes

### Mechanism

isValidAccessMessage (Metavists.sol, line 1486) recovers a signer on line 1488 and tests it on line 1488 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. dummy is written on line 1416 of Metavists.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: contractState() is 2, PUBLIC, so mintPresale, the signed entry, reverts at line 1522. The owner, an account without code that has sent transactions, can set it back with setContractState (line 1547); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
