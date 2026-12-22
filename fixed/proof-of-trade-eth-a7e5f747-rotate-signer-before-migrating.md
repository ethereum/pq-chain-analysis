---
id: proof-of-trade-eth-a7e5f747-rotate-signer-before-migrating
format: 2
title: 'Proof_of_Trade_ETH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claim is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  name: Proof_of_Trade_ETH
  code: verified
  code_url: https://etherscan.io/address/0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c#code
  copies: 2
  family: 3a0679470a5864a008e85c9e635d68f3
  upgradeable: 'no'
  admin: '0xb3e1eff55300058f03bab6177bed4194b83a450e'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with SetSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  file: Proof_of_Trade_ETH.sol
  line: 551
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  file: Proof_of_Trade_ETH.sol
  line: 429
  has: function SetSigner
  says: SetSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x960a4406d23cb0cced0584b769bde13de60f27c5'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  file: 'Proof_of_Trade_ETH.sol'
  line: 444
  has: 'require(Pause == false, "Contract is paused");'
  says: 'Claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  fn: 'Pause()(bool)'
  is: true
  says: 'Pause at the block: Claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  file: 'Proof_of_Trade_ETH.sol'
  lines: [435, 436]
  has: 'function SetPause(bool _status) external onlyOwner{ Pause = _status;'
  says: 'the owner can turn it off with SetPause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c'
  fn: 'owner()(address)'
  is: '0xb3e1eff55300058f03bab6177bed4194b83a450e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claim is shut at the block (Pause() read; Proof_of_Trade_ETH.sol:444); the owner can reopen it with SetPause (line 435); recovery against the signer, no 1271 selector."
  claims: "9d9e0869910fc2c100d585b3b1e19600af7b880a80cf00a890ab82924d44b73b"
related: []
---

## What happens

Proof_of_Trade_ETH's Claim checks the stored signer's ECDSA signature, and at the block Claim is shut: Pause is on. The owner can turn it off; then a signer that takes real code breaks Claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidData](https://etherscan.io/address/0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [SetSigner and SetPause](https://etherscan.io/address/0xa7e5f7471d673fccd38606fcd6c3dcbde807d95c#code) change the signer and turn off Claim, which is shut at the block; only the owner can call them.
- The address recovered in its latest signature check on record is [0x960a…27c5](https://etherscan.io/address/0x960a4406d23cb0cced0584b769bde13de60f27c5), an account without code.

## Reviewer notes

### Mechanism

isValidData (Proof_of_Trade_ETH.sol, line 549) recovers a signer on line 551 and tests it on line 551 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. SetSigner (Proof_of_Trade_ETH.sol, line 429) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: Pause() is true at the block, so Claim reverts (line 444). The owner, an account without code that has sent transactions, can turn it off with SetPause (line 435); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
