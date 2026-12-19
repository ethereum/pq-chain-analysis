---
id: contract-747303ef-fixed-gas-recovery
format: 2
title: A cosigner wallet's signed payouts fail on a fixed 3,000-gas ecrecover
status: candidate
severity: LOW
justification: The gas is fixed in code, but the owner and three cosigners can still release the whole balance by
  direct calls.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  code: decompiled
  code_url: code/0xb62b095054f76733610f0ec73149c3c0a51b729096213f2e26356d3ae2cfe77e.sol
  copies: 3
  family: a6a478278c0c7743438833db7e04beac
  upgradeable: 'no'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have three cosigners call approveDisband (0x3bf2b4cd), then the owner 0x4a1d...51c9 calls disbandTo (0xd41097e3)
  to move the ETH out.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  has: 8160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: owner
  storage: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  slot: '0x2'
  is: '0x0000000000000000000000004a1d6f9bb9a1ad869b9f60873897e524820951c9'
  says: the wallet's owner is 0x4a1d...51c9
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  is: 12
  says: the owner has sent transactions
  for:
  - action
- id: ncos
  storage: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: eight cosigners are stored
  for:
  - justification
  - what
  - whose
- id: cos0
  storage: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x000000000000000000000000a893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  says: the first cosigner is 0xa893...87af
  for:
  - action
  - whose
- id: cos0code
  code: '0xa893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  is: empty
  says: that cosigner is an account with no code
  for:
  - action
- id: noapprovals
  storage: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no disband approvals are recorded yet
  for:
  - action
- id: approve
  call: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  data: '0x3bf2b4cd'
  from: '0xa893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  is: 0x
  says: a stored cosigner can approve a disband by direct call
  for:
  - action
  - justification
  - what
- id: disbandsel
  selector: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  fn: disbandTo(address)
  says: the code has the disband function
  for:
  - action
- id: disbandthr
  bytecode: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  has: '600682111561'
  says: disbandTo compares the cosigner count with six before choosing the approval threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandbc
  bytecode: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  has: 6108fc3073ffffffffffffffffffffffffffffffffffffffff1631
  says: disbandTo sends the contract's whole balance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandowner
  call: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  fn: disbandTo(address)()
  args:
  - '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  from: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  reverts: true
  says: the owner cannot disband before cosigners approve
  for:
  - notes
- id: paysel
  bytecode: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  has: 806391f34dbd14
  says: the signed payout selector 0x91f34dbd is in the dispatcher
  for:
  - what
- id: cossel
  bytecode: '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  has: 8063a0175b9614
  says: the signed cosigner-replacement selector 0xa0175b96 is in the dispatcher
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x747303efe6b7caf07e35657bb72a077720c5cfc6'
  is: '6000000000000000'
  says: the wallet holds 0.006 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-747303ef, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified eight-cosigner wallet: signed payout and replace-cosigner functions recover through
    a fixed 3,000 gas, but the live owner with three cosigners'' approvals moves the whole 0.006 ETH with the signature-free
    disbandTo, a path without the recovery: LOW by the PQ-14 rule. Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

This wallet's owner sends payments and replaces its eight cosigners only with cosigner signatures, recovered through a call that gives ecrecover a fixed 3,000 gas. Under EIP-8151 those calls fail for every signature; a disband approved by direct calls still moves the whole balance.

## Evidence

- [Runtime code](https://etherscan.io/address/0x747303efe6b7caf07e35657bb72a077720c5cfc6#code) calls address 1 with a constant 3,000 gas (0x0bb8).
- [Runtime code](https://etherscan.io/address/0x747303efe6b7caf07e35657bb72a077720c5cfc6#code): with more than six cosigners, the owner's disband needs three cosigner approvals and sends the whole balance.

## Reviewer notes

### Mechanism

Unverified code (disassembly; names from the decompiler's selector lookup). Slot 2 holds the owner 0x4a1d...51c9, slot 3 the cosigner array (eight entries), slot 4 the disband approvals (empty). Two owner-only functions, 0x91f34dbd (pay out to listed addresses) and 0xa0175b96 (replace the cosigner list), recover each cosigner signature through an internal helper that does CALL(0x0bb8, 0x01, ...) at offset 0x119c and compares the result with the stored cosigner; a mismatch reverts. Under EIP-8151 a recovery costs 3,200 to 6,100 gas, so the precompile call runs out of gas and both functions revert for every signature. No function sets that gas and the code has no DELEGATECALL, so the gas cannot change. approveDisband (0x3bf2b4cd) lets a stored cosigner record its approval by direct call (CALLER compared with slot 3 entries, pushed to slot 4). disbandTo(address) (0xd41097e3) requires CALLER == slot 2, and with more than six cosigners at least three approvals (PUSH1 0x06 GT, then PUSH1 0x02 GT, offsets 0xbc2-0xbd8), then transfers address(this).balance to the address given, with no recovery on that path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: CRITICAL (no update path): the owner and three cosigners can still move the whole balance through the disband path, which needs no signature recovery.
- Ruled out: Locked funds: the owner is an account with no code that has sent transactions, and an eth_call of approveDisband from the first stored cosigner succeeds.
- Ruled out: A wrong verdict: a failed recovery reverts the call; nothing is paid on a bad signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
