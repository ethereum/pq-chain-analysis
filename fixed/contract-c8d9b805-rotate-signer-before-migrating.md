---
id: contract-c8d9b805-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the other owners can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  code: bytecode
  code_url: https://etherscan.io/address/0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73#code
  copies: 5
  family: b507d8646057e2eefa82a72ceda7ff2a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 324
impact: liveness
action: Replace an owner's key with setOwners, through a two-of-five execute, before that owner's account takes
  real code.
evidence_level: executed
checks:
- id: threshold
  call: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: threshold()(uint256)
  is: '2'
  says: two owner signatures are needed for a call
  for:
  - action
  - justification
  - what
- id: owners
  call: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: owners()(address[])
  is:
  - '0x812B6E69bb119DaDfbd51e205Ef80fb04757349B'
  - '0x90249b71c9e30d4825079c1Ed7eE5c0dC479c869'
  - '0xBd5ad37A292D902B083F80534d3D3581c23B3F1b'
  - '0xCce0D0939f0412a5050401092A9BAC704B9A20B5'
  - '0xF455A0DD89C775D0B77B8cde94C4Dc329a1c5Da0'
  says: the five owners at the block
  for:
  - action
  - justification
  - what
- id: nonce
  call: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: nonce()(uint256)
  is: '397'
  says: the wallet's nonce is 397, one per signed execution
  for:
  - notes
- id: owner-signer
  storage: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  slot: '0x34694b3d2f3517f1cf369cf1b3abef4b8daafaa9564be77f0151dc2c7b2e2368'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer of the replayed call is in the stored owner mapping
  for:
  - evidence-1
  - what
- id: not-owner
  storage: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  slot: '0x27bdd6983525938399c9d65cb3c81ba5247cb1a1b6825d3beb6e884dbc768955'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account that sends these calls is not an owner
  for:
  - notes
- id: exec-batch
  selector: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: executeBatch(uint8[],bytes32[],bytes32[],address[],uint256[],bytes[],address,uint256)
  says: the batch entry the real calls use is in the code
  for:
  - what
- id: setter
  selector: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: setOwners(uint256,address[])
  says: setOwners, which replaces the owner set and the threshold, is in the code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ec
  bytecode: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  has: 5b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL given all gas, so no fixed amount
  for:
  - evidence-1
  - what
- id: owner-read
  bytecode: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  has: 6001600160a01b0381165f9081526002602052604090205460ff1615
  says: after the recovery the code reads the slot-2 mapping for the recovered address
  for:
  - evidence-1
  - what
- id: owner-write
  bytecode: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  has: 5f60025f60038481548110610dd6
  says: setOwners keys that same slot-2 mapping with each address of the owners array at slot 3
  for:
  - evidence-1
- id: setter-self
  call: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: setOwners(uint256,address[])()
  args:
  - 2
  - - '0x812B6E69bb119DaDfbd51e205Ef80fb04757349B'
    - '0x90249b71c9e30d4825079c1Ed7eE5c0dC479c869'
  from: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  is: 0x
  says: the wallet calling itself can replace the owner set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-other
  call: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  fn: setOwners(uint256,address[])()
  args:
  - 1
  - - '0x812B6E69bb119DaDfbd51e205Ef80fb04757349B'
  from: '0x812B6E69bb119DaDfbd51e205Ef80fb04757349B'
  reverts_with: '0x007c3a9b'
  says: an owner calling setOwners itself is refused
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbd5ad37a292d902b083f80534d3d3581c23b3f1b'
  is: empty
  says: the owner whose signature the replayed call uses has no code at the block
  for:
  - evidence-2
- id: tx
  tx: '0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9'
  to: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  ok: true
  says: a real two-owner call went to this wallet and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9'
  run: today
  ok: true
  says: the same transaction reproduces its receipt unmodified
  for:
  - evidence-2
- id: replay-code
  replay: '0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9'
  run: eip8151_signer_code
  ok: false
  says: with real code at its signer the same transaction reverts
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer it still succeeds
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  is: '0'
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: replay-price
  replay: '0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9'
  run: eip8151
  ok: true
  says: with only the new price of a recovery the same transaction still succeeds
  for:
  - evidence-2
  - what
- id: setter-gate
  bytecode: '0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73'
  has: 5b333014610aae57604051627c3a9b60e01b
  says: setOwners reverts 0x7c3a9b unless the caller is the wallet itself
  for:
  - action
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8d9b805, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 2-of-5 multisig; moved from wallets-fixed-signers to rotate-signer-before-migrating (PQ-17,
    INFORMATIONAL). executeBatch recovers each of exactly threshold signatures and requires each recovered address
    to be a set owner (slot-2 mapping); setOwners rewrites the owner set and threshold and runs only from a self-call,
    which executeBatch can make, so the owners can rotate a key before it migrates. The study''s replay succeeds
    today and with an EIP-7702 delegation at owner 0xbd5ad37a and reverts only with real code at that owner. Refuter
    re-read the disassembly and all 13 attempts and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified 2-of-5 multisig read from bytecode: executeBatch recovers each of exactly threshold signatures and requires each recovered address to be a set owner; setOwners rewrites the set from a self-call, so an owner whose account takes real code can be rotated out first. INFORMATIONAL PQ-17."
  claims: "b9687b71a06ac4f609084ac57695b3537d35286db1aa8fc6f328ed27679b4bd9"
related: []
---

## What happens

A wallet with five owners runs its calls when two of them sign it; each signature is recovered on chain and must be a stored owner. An owner whose account takes real code stops counting (an EIP-7702 delegation works); the others can replace its key with setOwners, which only the wallet can call.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73#code) recovers each signature and counts it only for a stored owner.
- [A two-of-five execute](https://etherscan.io/tx/0x2f9c17f46a436bc17906407dfa0eebe62ddc96125e0bd2e69436ef66f4dc2cd9) runs today; reverts if a signing owner has real code, and runs with a delegation.
- [setOwners](https://etherscan.io/address/0xc8d9b8052b59c8f0f496b3c2e1403ca441192d73#code) replaces the owner set, and runs only when the wallet itself calls it.

## Reviewer notes

### Mechanism

Unverified code. Two entries take owner signatures: executeBatch (0x99bd11d1, the batch the real calls use) and execute (0xa0ab9653). Each requires sigR.length == threshold (storage slot 1), requires executor == msg.sender or zero, hashes the call under the EIP-712 domain (DOMAIN_SEPARATOR is the constant 0xb445def0..., nonce in slot 0), then runs the loop at 0x0c26: every signature is recovered by a STATICCALL to ecrecover with all gas, the recovered address must be greater than the previous one and its flag in the mapping at slot 2 must be set, else revert 0x48607662. Then the nonce increments and the destinations are called. setOwners (0xf3182e85) reverts 0x007c3a9b unless msg.sender == address(this); it rewrites the slot-2 flags from the owners array at slot 3 and sets the threshold, so the owner set changes only through a call the wallet makes to itself, which needs two owner signatures. At block 26,438,999: threshold 2, five owners, nonce 397, no ETH. The replayed transaction's signer 0xbd5ad37a... is an owner with no code; the account that sends it, 0xd0f6c33d..., is not an owner. With real code at the signer the same transaction reverts after 219,100 gas, inside the recovery loop, before any destination is called.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the loop compares the recovered address only with the stored owner flags, and the replay with real code at the signer reverts instead of asking it.
- Ruled out: a direct call that replaces a key: setOwners from an owner's own account reverts 0x007c3a9b, while the same call from the wallet itself succeeds.
- Ruled out: a fixed gas amount at the recovery: the code forwards all gas, and the same transaction under EIP-8151 alone reproduces its receipt using 6,200 more gas, well inside its gas limit.
- Ruled out: a break with nobody migrating: the eip8151 run of the replayed transaction succeeds, using 6,200 more gas inside its gas limit.
- Ruled out: a path closed for good: the wallet is in use (nonce 397) and the owner whose signature the replayed call uses has no code at the block.
- Ruled out: what it holds: the wallet holds no ETH at the block, so nothing is locked today; what it moves is what its owners sign.
- Ruled out: the copies: the study counts five addresses with this code; this card states this address's own threshold, owners and nonce, and nothing about the other four.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
