---
id: contract-95fba410-fixed-signer
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  code: bytecode
  code_url: https://etherscan.io/address/0x95fba41008f1fdd363fd5fd739970064cdaa3c87#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Keep the owner key off real code (an EIP-7702 delegation is fine), or claim the ETH out first; no function
  replaces that key.
evidence_level: bytecode
checks:
- id: owner
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() reads the owner key at the block
  for:
  - evidence-2
  - what
  - whose
- id: slot0
  storage: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  slot: 0
  is: '0x000000000000000000000000000000000000000000000000000000000000001b'
  says: slot 0 holds v = 27 of the stored signature that owner() recovers
  for:
  - what
- id: slot1
  storage: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  slot: 1
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: slot 1 holds s of the stored signature
  for:
  - what
- id: slot2
  storage: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  slot: 2
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: slot 2 holds r of the stored signature
  for:
  - what
- id: zero
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the stored signature recovers nothing (slot 0 zeroed, as EIP-8151 does for an owner with real code),
    owner() reads the zero address
  for:
  - justification
  - what
- id: keycode
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner key is a plain account with no code
  for:
  - evidence-2
  - what
- id: keynonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner key has sent 3,700 transactions
  for:
  - evidence-2
  - what
- id: bad
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: today a claim whose signature recovers nothing is refused with the bad-signature error
  for:
  - evidence-1
  - what
- id: ownerdirect
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000003ef438c34ce51a697a24247fe033c4562c94f0fd'
  from: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  reverts_with: '0x5cd5d233'
  says: 'the owner calling the claim itself with a wrong signature is refused too: the signature is always required'
  for:
  - notes
- id: caller
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6faf04c8e7d4b9651203f2abbfc28b26948e7f95492b6e3b6bea31ac3a1ad4cbb822d7e27781b9f4fc65b45f1f8f697cc02284dc3bc65e89fe31f49bdc1d454bac000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
  reverts_with: '0x3cb9597b'
  says: a claim sent by anyone but the caller named in it is refused
  for:
  - notes
- id: stubok
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6faf04c8e7d4b9651203f2abbfc28b26948e7f95492b6e3b6bea31ac3a1ad4cbb822d7e27781b9f4fc65b45f1f8f697cc02284dc3bc65e89fe31f49bdc1d454bac000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
  is: 0x
  says: with a test key's signature stored as the owner's, a claim that key signs passes
  for:
  - action
  - evidence-1
  - what
- id: stubpay
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6faf04c8e7d4b9651203f2abbfc28b26948e7f95492b6e3b6bea31ac3a1ad4cbb822d7e27781b9f4fc65b45f1f8f697cc02284dc3bc65e89fe31f49bdc1d454bac000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x7954a79a6d7c0c1397612dcec7075566dec87056f7b30e1de2fc767e465a89f4'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x260a6206599bb289e7352076d2a2cd5abed83713413cc6c072eac5f416730ea6'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x5f5ffd'
  reverts: true
  says: 'the same claim reverts when the owner''s code refuses ETH: the payout goes to the owner'
  for:
  - action
  - what
  - whose
- id: hypo
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: when owner() reads zero, a claim whose signature recovers nothing passes and pays the zero address
  for:
  - justification
  - what
- id: no1271
  selector: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
- id: noxfer
  selector: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function
  for:
  - action
  - justification
  - what
- id: nosetowner
  selector: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: setOwner(address)
  absent: true
  says: no setOwner function
  for:
  - action
  - justification
  - what
- id: nochange
  selector: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function
  for:
  - action
  - justification
  - what
- id: claimfn
  bytecode: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  has: 6356c91c6f
  says: the claim function 0x56c91c6f is in the code
  for:
  - evidence-1
- id: allgas
  bytecode: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  has: 60015afa
  says: the precompile is called with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - evidence-3
- id: fund
  tx: '0x015eee90af9837e5e67cdfbcc97d2fb3433a6b39affafd5479ab4185c0e5f694'
  to: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  ok: true
  says: the transaction that sent it 150,000,000 wei succeeded
  for:
  - evidence-3
- id: batch-today
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000051111111111111111111111111111111111111111ffff2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: today a batch with a bad signature does not reach the batch calls
  for:
  - what
- id: batch-zero
  call: '0x95fba41008f1fdd363fd5fd739970064cdaa3c87'
  data: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000051111111111111111111111111111111111111111ffff2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x95fba41008f1fdd363fd5fd739970064cdaa3c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: with owner() reading zero, the same bad-signature batch reaches the batch calls
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95fba410, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the contract holds and was funded with 150,000,000 wei = 0.00000000015 ETH, not 0.00000015
    ETH.; what-3 / evidence-1: the card misses the fallback batch executor, a second owner-signed ECDSA-only path;
    once owner() reads zero a bad signature passes it too and anyone could make calls of their choosing as the contract.
    The card should name both paths. (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer, PQ-17 INFORMATIONAL. Corrected after filing: with the owner reading zero,
    a signature that recovers nothing passes, not any signature.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers a fixed stored signature; zero and hypo show a junk claim passes once it reads zero, and an archive call with a well-formed batch confirms the fallback calls then too; key is live"
  claims: "229f3ef28b7538f7e95a1756f0f7a7008a72c91bb0b96238df4f0a6beae21cd7"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "cd640a0f281b2c3436b78e385d4fbce5acc564e25b892cff12144943f0632814"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from slots 0-2, no setter or ERC-1271; bad refused today, hypo passes with owner zero; funding tx 0x015e...f694 and 150,000,000 wei balance both checked"
  claims: "8a5fc7c1e8d7b54768f104349cd7fdec237434b80b55f597cb1520290bf5d884"
related: []
---

## What happens

It pays its ETH to its owner, or makes calls, only on that owner's ECDSA signature; the key is fixed at deployment. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass.

## Evidence

- [Code](https://etherscan.io/address/0x95fba41008f1fdd363fd5fd739970064cdaa3c87#code): the claim recovers the signer with ECDSA, compares it with the owner, and never asks ERC-1271.
- [Owner key](https://etherscan.io/address/0x3ef438c34ce51a697a24247fe033c4562c94f0fd) is a plain account that has sent 3,700 transactions.
- [Funding](https://etherscan.io/tx/0x015eee90af9837e5e67cdfbcc97d2fb3433a6b39affafd5479ab4185c0e5f694) sent it the 0.00000000015 ETH it holds.

## Reviewer notes

### Mechanism

owner() recovers an address with ECDSA from a constant digest and v, r, s kept in storage slots 0 to 2; at the block it reads the owner key. The claim function 0x56c91c6f(r, s, v, nonce, caller) refuses any sender but the named caller, then refuses any signature that does not recover to owner(), including when the owner sends it itself. With a test key's signature put in slots 0 to 2, a claim that key signs passes, and it reverts when the owner's code refuses ETH: the whole balance goes to owner(). With slot 0 zeroed, the stored signature recovers nothing, owner() reads zero, and a claim whose signature recovers nothing passes: this is what EIP-8151 does once the owner key has real code. The precompile gets all remaining gas. Amended text: owner() returns the owner only where the owner's code ran first and vouched; a stranger's transaction runs none, and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the isValidSignature selector is absent.
- Ruled out: a direct call by the owner without a signature: the owner's own call with a wrong signature is refused.
- Ruled out: a setter for the owner: transferOwnership, setOwner and changeOwner are absent.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas, and today a signature that recovers nothing is refused.

### Questions

- Whose funds this contract holds or can move (who sent its ETH, any tokens or allowances to it) is not established: no check reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
- 2026-12-26: census reader on #5648: no check shows whose ETH this is, so the claim that it is the owner's own moved to Questions; the card stays a candidate.
