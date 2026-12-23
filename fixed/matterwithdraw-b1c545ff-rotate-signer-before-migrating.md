---
id: matterwithdraw-b1c545ff-rotate-signer-before-migrating
format: 2
title: 'MatterWithdraw: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Withdrawals are paused at the block. If the pauser reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  name: MatterWithdraw
  code: verified
  code_url: https://etherscan.io/address/0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWithdrawSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  file: MatterWithdraw.sol
  line: 728
  has: require(message.recover(sig) == withdrawSigner, "request not signed by den");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  file: MatterWithdraw.sol
  line: 737
  has: function setWithdrawSigner
  says: setWithdrawSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  fn: withdrawSigner()(address)
  is: '0xe346699cf27e7fd6d9faca1f878319a39bd40940'
  says: The signer it keeps in storage is 0xe346699cf27e7fd6d9faca1f878319a39bd40940 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe346699cf27e7fd6d9faca1f878319a39bd40940'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  file: 'MatterWithdraw.sol'
  line: 719
  has: ') public nonReentrant whenNotPaused() {'
  says: 'withdraw reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: withdraw is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  file: 'MatterWithdraw.sol'
  lines: [169, 170]
  has: 'function unpause() public onlyPauser whenPaused { _paused = false;'
  says: 'the pauser can unpause them with unpause'
  for: [what, evidence-2, notes]
- id: shut-pauser
  call: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  fn: 'isPauser(address)(bool)'
  args: ['0x3f1421cb6f1c12d7bdc4b99b474e5a0678696530']
  is: true
  says: '0x3f14…6530 is a pauser'
  for: [what, notes]
- id: shut-pauser-unpause
  call: '0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8'
  data: '0x3f4ba83a'
  from: '0x3f1421cb6f1c12d7bdc4b99b474e5a0678696530'
  is: '0x'
  says: 'unpause succeeds from that pauser, an account without code'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (line 728) checks an ECDSA recovery against the stored withdrawSigner, an account with no code; setWithdrawSigner (line 737) replaces it; neither isValidSignature selector is in the code."
  claims: "5c80fb5a48a7a521079e96a4ebb723b216d444af28228c2ccadf12d795758ebc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is shut at the block (paused() read; MatterWithdraw.sol:719); the pauser can reopen it with unpause (line 169); recovery against the signer, no 1271 selector."
  claims: "36bcbabb048fc26ba3b9401e1b92c96146cca4b238af897f36d42c39ec7c436b"
related: []
---

## What happens

MatterWithdraw's withdraw checks the stored signer's ECDSA signature, and at the block withdraw is shut: withdrawals are paused. The pauser can unpause them; then a signer that takes real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [withdraw](https://etherscan.io/address/0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWithdrawSigner and unpause](https://etherscan.io/address/0xb1c545ff800536410ebe1e3b4cc8cee0291a50c8#code) change the signer and reopen withdraw, which is shut at the block.
- The signer at the block is [0xe346…0940](https://etherscan.io/address/0xe346699cf27e7fd6d9faca1f878319a39bd40940), an account without code.

## Reviewer notes

### Mechanism

withdraw (MatterWithdraw.sol, line 714) recovers a signer on line 728 and tests it on line 728 against the signer it keeps in storage (withdrawSigner() returns 0xe346699cf27e7fd6d9faca1f878319a39bd40940). Neither isValidSignature selector is in the code, so that account is never asked. setWithdrawSigner (MatterWithdraw.sol, line 737) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so withdraw, which is whenNotPaused (line 719), reverts. The pauser, an account without code that has sent transactions, can unpause it (line 169); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
