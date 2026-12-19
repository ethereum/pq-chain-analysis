---
id: bridgeeth-e0579e00-rotate-signer-before-migrating
format: 2
title: 'BridgeEth: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge is paused. If the owner unpauses it, a signer with real code breaks signed bridge transfers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd132b0a0a82906cbfac226eaebb87297bac4509'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeEth.sol
  line: 18
  has: require(recoverSigner(message, signature) == admin, 'wrong signature');
  says: burn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeBase.sol
  line: 31
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: admin()(address)
  is: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  says: The signer it keeps in storage is 0xa810f74c7df59dd4504a34f28a686cae23417b47 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: 'contracts/BridgeEth.sol'
  line: 66
  has: 'require(!paused(), "ERC20Pausable: token transfer while contract paused");'
  says: 'burn, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block paused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: 'contracts/BridgeBase.sol'
  lines:
  - 60
  - 61
  has: 'function unPauseContract() external virtual onlyOwner {'
  says: 'The owner can unpause it with unPauseContract'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: 'owner()(address)'
  is: '0xbd132b0a0a82906cbfac226eaebb87297bac4509'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burn (BridgeEth.sol:18) accepts only ecrecover == stored admin, no 1271 selector; owner-only setAdmin rotates it; admin 0xa810\u20267b47 has no code; owner is a live account."
  claims: "eabbc00bcff8ea83f68bc942f88e388f89f301210a6c886f314d43f9dc643338"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: burn, the signed entry, reverts unless this guard holds; At the block paused() is true, so the guard fails; The owner can unpause it with unPauseContract; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "bcc29517f0e216341a254e0b0ae3f1732e944d823e3c94e9177337ad90f36943"
related: []
---

## What happens

BridgeEth checks the signer's ECDSA signature for signed bridge transfers, but the bridge is paused. The owner can unpause it; then a signer that takes real code breaks signed bridge transfers. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [burn](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin and unPauseContract](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) change the signer and unpause the bridge, which is paused; only the owner can call them.
- The signer at the block is [0xa810…7b47](https://etherscan.io/address/0xa810f74c7df59dd4504a34f28a686cae23417b47), an account without code.

## Reviewer notes

### Mechanism

burn (contracts/BridgeEth.sol, line 9) recovers a signer on line 18 and tests it on line 18 against the signer it keeps in storage (admin() returns 0xa810f74c7df59dd4504a34f28a686cae23417b47). Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (contracts/BridgeBase.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so burn and mint, the signed entries, revert in _beforeTokenTransfer at line 66. The owner, an account without code that has sent transactions, can unpause the bridge with unPauseContract (BridgeBase.sol, line 60); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
