---
id: contract-8d94b4d8-signed-shortcut-lost
format: 2
title: Account's signed operations stop if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d94b4d8bf8397152253fa8efece7fe33072d951#code
  proxy_of: '0x323e8114855a13cedbf84fa1ac51294ef46038c1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
value:
  usd: 322
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly from the owner once it has real code, or upgrade first to code that asks the owner
  by ERC-1271.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x323e8114855a13cedbf84fa1ac51294ef46038c1'
  says: the proxy runs the account code at 0x323e…38c1
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x323e8114855a13cedbf84fa1ac51294ef46038c1'
  has: 5b60015473ffffffffffffffffffffffffffffffffffffffff908116911614610e51576001915050
  says: the recovered signer is compared with the address in slot 1 (the owner); a mismatch returns 1, a failed
    validation
  for:
  - evidence-1
  - justification
  - what
- id: stranger
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0x0F46c65C17AA6b4102046935F33301f0510B163A'
  data: '0x0825d1fc00000000000000000000000000000000000000000000000000000000000000801111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008d94b4d8bf8397152253fa8efece7fe33072d9510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'validateUserOp from the entry point, with a valid signature of another key (private key 1), returns 1:
    the operation fails validation'
  for:
  - evidence-1
  - what
- id: entry
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  fn: entryPoint()(address)
  is: '0x0F46c65C17AA6b4102046935F33301f0510B163A'
  says: the account's entry point
  for:
  - what
- id: owner
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  fn: owner()(address)
  is: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  says: the owner key of the account
  for:
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  is: empty
  says: the owner is an account without code today
  for:
  - whose
- id: noerc
  selector: '0x323e8114855a13cedbf84fa1ac51294ef46038c1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account code has no ERC-1271 function
  for:
  - action
  - evidence-1
  - what
- id: execowner
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  data: '0xb61d27f6000000000000000000000000e5809d85ef88d2706509d4735075fb49d4978be8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  says: 'execute(owner, 1 wei, empty) called directly by the owner succeeds: the owner moves the account''s ETH
    without a signature'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execother
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f6000000000000000000000000e5809d85ef88d2706509d4735075fb49d4978be8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from any other caller is refused
  for:
  - evidence-2
  - what
- id: upgowner
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0xe5809d85ef88d2706509d4735075fb49d4978be8'
  data: '0x3659cfe6000000000000000000000000323e8114855a13cedbf84fa1ac51294ef46038c1'
  is: ''
  says: upgradeTo called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgother
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0x000000000000000000000000000000000000dEaD'
  fn: upgradeTo(address)()
  args:
  - '0x323e8114855a13cedbf84fa1ac51294ef46038c1'
  reverts_with: only owner
  says: upgradeTo from any other caller is refused
  for:
  - evidence-2
  - what
- id: init
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  from: '0x000000000000000000000000000000000000dEaD'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: already initialized
  says: initialize, the only writer of the owner slot, cannot run again
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  is: 178381194352981994
  says: the account holds 0.178 ETH
  for:
  - evidence-3
  - what
  - whose
- id: nonce
  call: '0x8d94b4d8bf8397152253fa8efece7fe33072d951'
  fn: nonce()(uint256)
  is: 1
  says: the account's own nonce() counter reads 1
  for:
  - notes
- id: createtx
  tx: '0xb5f97558e5640c3a7782437b1d587033f79aa48bdc92c25e3a7abeb7e0702cf6'
  to: '0x0F46c65C17AA6b4102046935F33301f0510B163A'
  ok: true
  says: the creation transaction went to the entry point and succeeded
  for:
  - notes
- id: uop
  logs: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000008d94b4d8bf8397152253fa8efece7fe33072d951'
  from: 16634153
  to: 16634153
  count: 1
  says: the entry point ran one user operation of this account in block 16,634,153 (it passed validation)
  for:
  - notes
- id: r-uops
  logs: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000008d94b4d8bf8397152253fa8efece7fe33072d951'
  from: 16634153
  to: 16634170
  count: 2
  says: the entry point ran two user operations of this account, not one
  for:
  - evidence-3
- id: r-uop2
  logs: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000008d94b4d8bf8397152253fa8efece7fe33072d951'
  from: 16634170
  to: 16634170
  count: 1
  has: 0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000c7f79011163e2
  says: the second user operation, in block 16,634,170, after the creation transaction, succeeded (success flag
    1)
  for:
  - evidence-3
- id: r-tx2
  tx: '0x7c9317b24f87e0b505f086735fbe061621dea1af0b2ab3359b30b65d2aad165c'
  to: '0x0F46c65C17AA6b4102046935F33301f0510B163A'
  ok: true
  says: the second operation's handleOps transaction went to the entry point and succeeded
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0f46c65c17aa6b4102046935f33301f0510b163a'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the account's entry point 0x0f46c65c... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d94b4d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: a second signed user operation ran in tx 0x7c9317b2…165c (block 16,634,170) and succeeded;
    the creation-transaction op''s call failed. The bullet should say it ran two signed operations in February 2023,
    the last in that transaction, and holds 0.178 ETH. (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An ERC-4337 account (EIP-1967 proxy to the unverified UUPS implementation 0x323e8114) whose owner
    0xe580…8be8, a key without code, signs user operations by ECDSA with no ERC-1271 path. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL PQ-19: if the owner''s account takes real code only the signed path through
    the entry point is lost; the owner can still call execute and upgradeTo directly, so the 0.178 ETH it holds
    stays reachable. Reader corrections: on the refuter''s objection, the account ran two signed operations in February
    2023, not one (the second, tx 0x7c9317b2…, succeeding), with the refuter''s log and tx checks; on the card reader''s
    note, the nonce check now says only that nonce() reads 1. Settled again after that last correction, which reopened
    the row.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: validateUserOp rejects a non-owner signature (stranger, cmp), no isValidSignature (noerc), and the owner's direct execute and upgradeTo succeed (execowner, upgowner)."
  claims: "85beb48b0c7fbe79dfaef38d560bb0f8779cbea2bc7184ed1e34f64c0fe73a0c"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "b6f2684e93ec2473e3e34db9ac1b4103637edef8dfda730d5b9b79897dbf6845"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "3fc03cbd574156fa339a1aaca3ea628e87e99712c6df196f9666e7f65abafdd5"
related: []
---

## What happens

This account runs operations from its entry point only with an ECDSA signature of its owner key; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to the entry point: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account code](https://etherscan.io/address/0x323e8114855a13cedbf84fa1ac51294ef46038c1#code) fails an operation whose recovered signer is not the stored owner; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xe5809d85ef88d2706509d4735075fb49d4978be8) can call execute and upgradeTo directly; other callers are refused.
- It ran two signed operations in February 2023, the last in [this transaction](https://etherscan.io/tx/0x7c9317b24f87e0b505f086735fbe061621dea1af0b2ab3359b30b65d2aad165c); it holds 0.178 ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified ERC-4337 account code (0x323e…38c1). validateUserOp accepts calls from the entry point 0x0F46…163A, checks the account nonce, recovers the signer of the eth-signed user operation hash with ecrecover (the precompile call forwards all remaining gas) and compares it with the owner in slot 1 (bytecode at 0x0e25: SLOAD 1, mask, EQ); a mismatch returns 1, a failed validation. A call from the entry point with a valid signature of another key returns 1 at the block. execute and executeBatch accept the entry point or the owner as caller (revert 'account: not Owner or EntryPoint'); upgradeTo, upgradeToAndCall and withdrawDepositTo are owner-only (revert 'only owner'), and calls from the owner succeed at the block. Slot 1 is written only by initialize, which reverts 'already initialized', so the owner key is replaced only by an upgrade, which the owner itself can make by a direct call. Under EIP-8151 an owner whose account takes real code no longer recovers, so signed user operations fail, but its direct calls to execute and upgradeTo keep working: the signed shortcut is lost, nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (a key only an upgrade replaces): the owner keeps direct calls to execute and upgradeTo, so the lost part is the signed path alone (execowner, upgowner).
- Ruled out: an ERC-1271 path for an owner with code: selector 0x1626ba7e is absent from the account code (noerc).
- Ruled out: a fixed gas amount to the precompile: the ecrecover STATICCALL at 0x1842 takes GAS, all remaining gas.
- Ruled out: an unused implementation: this proxy is initialized (initialize reverts), holds 0.178 ETH and validated one operation (nonce 1).
- Ruled out: a sender gas limit failure: no call to this address in the 90 days to the block and no replay in the dossier; a new signed operation sets its own verification gas limit.
- Covered by the amended text: the signer can be its own bundler: the account's entry point 0x0f46c65c... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
