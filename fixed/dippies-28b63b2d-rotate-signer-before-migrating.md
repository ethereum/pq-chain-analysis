---
id: dippies-28b63b2d-rotate-signer-before-migrating
format: 2
title: 'Dippies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale is live at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  name: Dippies
  code: verified
  code_url: https://etherscan.io/address/0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe83b366c26fa0112ddd493a4567419116bd9348d'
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
  source: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  file: contracts/Dippies.sol
  line: 47
  has: 'require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, quantity, state, nonce)), signature) == _signer, '
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  file: contracts/Dippies.sol
  line: 94
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  file: 'Dippies.sol'
  line: 45
  has: 'require((state == Status.SALE_LIVE || state == Status.PRESALE_LIVE), "Dippies: Sale Not Live");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  fn: 'state()(uint8)'
  is: 0
  says: 'state at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  file: 'Dippies.sol'
  lines: [62, 63]
  has: 'function setSaleState(Status _state) external onlyOwner { state = _state;'
  says: 'the owner can open a sale with setSaleState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964'
  fn: 'owner()(address)'
  is: '0xe83b366c26fa0112ddd493a4567419116bd9348d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks an ECDSA recovery against stored _signer (Dippies.sol:47), no 1271 selector in code, and the owner (live EOA, nonce 116) can replace it via setSigner (line 94)"
  claims: "bc4650d4d2333dcf73b752f572020a8397ed87336df268b48f41bd38c5f4528e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (state() read; Dippies.sol:45); the owner can reopen it with setSaleState (line 62); recovery against the signer, no 1271 selector."
  claims: "7a1743a438f36eac1af13b7ad6a2112cb43e0d21b9e851957e5872460d5e15bc"
related: []
---

## What happens

Dippies's mint checks the stored signer's ECDSA signature, and at the block mint is shut: no sale is live. The owner can open a sale; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964#code) changes the signer; only the owner can call it.
- At the block no sale is live; the owner can open a sale with [setSaleState](https://etherscan.io/address/0x28b63b2dbb5a757e5b9e45b5a6e37e334f03e964#code).

## Reviewer notes

### Mechanism

mint (contracts/Dippies.sol, line 44) recovers a signer on line 47 and tests it on line 47 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Dippies.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state() is 0 at the block, so mint reverts (line 45). The owner, an account without code that has sent transactions, can open a sale with setSaleState (line 62); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
