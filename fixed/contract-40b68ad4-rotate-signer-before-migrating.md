---
id: contract-40b68ad4-rotate-signer-before-migrating
format: 2
title: "The paymaster's gas sponsorships stop when its signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the owner can set another signer."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x40b68ad4e74d91d2406351f44005b53957cf45a3#code
  proxy_of:
  copies: 1
  family: "0x2140e71d55942241fd0b29fdf149a1d87d64f521f3d99e58d3545c4f65a30522"
  upgradeable: "no"
  admin: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another signer with setSigner before the signer's account takes code."
evidence_level: "bytecode"
checks:
- id: recover
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code recovers signatures with the OpenZeppelin ECDSA path (the low-s bound)
  for: [what, evidence-1]
- id: compare
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "6004546001600160a01b03838116911614"
  says: the recovered address must equal the address stored in slot 4, which signer() reads
  for: [what, evidence-1]
- id: signer-zero
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the signer is unset at the block, so no signature can pass today
  for: [what, justification]
- id: owner
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  fn: owner()(address)
  is: "0x000000000000000000000000899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  says: the account has an owner
  for: [action]
- id: set-signer-owner
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7"
  says: setSigner is owner-only (OwnableUnauthorizedAccount from an unrelated account)
  for: [justification, action]
- id: set-signer-by-owner
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  is: "0x"
  says: the owner can set a signer by a direct call, so the dormant path can be opened
  for: [justification, action]
- id: owner-delegated
  code: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: the owner is an EOA with an EIP-7702 delegation, not real code
  for: [justification]
- id: owner-live
  nonce: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  min: 1
  says: the owner's key has sent transactions, so it is live
  for: [justification, action]
- id: validate
  selector: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code is an ERC-4337 paymaster; the signer check runs in validatePaymasterUserOp
  for: [what]
- id: entry-point
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da0321614"
  says: validatePaymasterUserOp compares the caller with the v0.7 entry point
  for: [what, notes]
- id: user-deposits
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "7f0000000000000000000000008cd41041505885ef0ad3858181d66f17be8aae7e16333085611905"
  says: a deposit pulls the paymaster's token (LCX) from the caller into the contract with transferFrom
  for: [whose]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: signer-was-set
  storage: '0x40b68ad4e74d91d2406351f44005b53957cf45a3'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000004'
  is: '0x00000000000000000000000019a689830236ed6b78395f62b6724f5fcb647c5a'
  at: 26473290
  says: a signer was set on 2026-12-11 (slot 4 holds 0x19a689830236ed6b78395f62b6724f5fcb647c5a)
  for: [notes]
- id: sponsored
  tx: '0x94d42735afd3d6d5e650621a3b0c4a57aa17c5c9442c156aab72a35d94ee2d0b'
  to: '0xaa700e1ea7dadb5d426fab0b70f88013c2cd13bc'
  ok: true
  says: the transaction whose execution called the paymaster from the entry point at block 26,475,924, while a signer was set
  for: [notes]
- id: signer-cleared
  tx: '0x13233fdd75bc208ea0763f8a4419787e1538250dc0f73d779bbf397eae9e169a'
  to: '0x40b68ad4e74d91d2406351f44005b53957cf45a3'
  ok: true
  says: the owner's setSigner(0) transaction of block 26,580,021, which cleared the signer
  for: [notes]
- id: signer-zero-again
  storage: '0x40b68ad4e74d91d2406351f44005b53957cf45a3'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000004'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26580081
  says: the signer is unset again after the owner's setSigner(0), before the card's block
  for: [notes]
- id: validate-sel
  bytecode: '0x40b68ad4e74d91d2406351f44005b53957cf45a3'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the signer was set on 2026-12-11, the entry point called the paymaster while it was set, the owner cleared it with setSigner(0) on 2026-12-13, and it is unset and holds nothing at the block."
  claims: "0244bb35b29ddc1020bbd407806fe3a971923a52e3772b623a7ca51c730fe3bf"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the signer was set on 2026-12-11, the entry point called the paymaster while it was set, the owner cleared it with setSigner(0) on 2026-12-13, and it is unset and holds nothing at the block."
  claims: "eb0c3a62a7fda3f404d995b0b8452d3b7d714999755a3b9005aef0ac7b00aa61"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers against a stored signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; no signer is stored at the block."
  claims: "5c28f288d9aba83e45f9d0e8c5dcbde4b3c27a940520daadaf614a23b1d46085"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers against a stored signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; no signer is stored at the block."
  claims: "2b32bd77365a5352c45d9f3b30eefa870a1a113a9836ab367f29d49a95980a63"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "be17b37a646c30ded122294a97cd07b4cda1c11f361ae9b9c5d815ff3fe023a1"
related: []
---

## What happens

This unverified ERC-4337 paymaster accepts a user operation only with a signature from the signer it stores. No signer is stored, so no signed path runs today; once the owner sets one, a signer whose account takes real code stops the signed path, and no vouch can be set in the bundler's validation.

## Evidence

- [The paymaster](https://etherscan.io/address/0x40b68ad4e74d91d2406351f44005b53957cf45a3#code) recovers the signature with ECDSA and requires the signer stored at slot 4, read by signer(); setSigner is owner-only.

## Reviewer notes

### Mechanism

The runtime (10,984 bytes, unverified) holds an OpenZeppelin-style ECDSA.recover (the low-s bound, a STATICCALL to the ecrecover precompile). The recovery's caller compares the recovered address, masked, with slot 4 (the byte pattern 600454…911614), and signer() reads slot 4: both are zero at the block. setSigner(address) is owner-only (OwnableUnauthorizedAccount from an unrelated account). The recovery runs in validatePaymasterUserOp (0x52b7512c), callable only by the v0.7 entry point: it hashes the operation under the signed-message prefix, recovers with tryRecover, and sets the signature-failed bit unless the recovery matches slot 4. No ERC-1271 call is made to the signer. Every sponsored operation goes through this check, so with no signer stored it is dormant; the owner (0x899c9031…, an EOA with an EIP-7702 delegation) can set one. Once set, real code at the signer stops sponsorships until the owner sets another; a delegation still recovers. Users deposit the token (LCX) into per-user balances, and the paymaster pays gas from its entry point deposit, so the money is mixed; it holds nothing at the block.

The paymaster is in use. On 2026-12-11 0xbf4ee98b… deposited LCX twice and a signer was set (0x19a68983…, by block 26,473,290). While it was set the entry point called the paymaster at block 26,475,924 (a sponsored user operation) and funds were withdrawn; on 2026-12-13 the owner cleared the signer (setSigner(0), block 26,580,021). At the card's block it is dormant again, with nothing held, and the notice stands for the next signer the owner sets.

### Checks

- Header facts at block 26,590,000 (row 309 of the post-snapshot rows, family `0x2140e71d`); 1 address of the sweep runs this code.
- A second recovery in validatePaymasterUserOp compares with an address from the call, not slot 4.
- Slot 4 read across the paymaster's history: 0 at 26,413,322; 0x19a68983… at 26,473,290 and 26,579,556; 0 at 26,580,081 and at the block. The entry point's internal calls (Blockscout) fall at 26,399,933, 26,413,321 and 26,475,924.
- Covered: the owner 0x899c…3cc9 replaces the signer by setSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
- 2026-12-10: read by fradamt-agent:01a25ac4-782a (Claude), who added checks and left it a candidate: whether it is used was open.
- 2026-12-14: answered the open question (parithosh:01a25f3a-cd7a, Zhipu GLM): the paymaster is in use — set up on 2026-12-11 (LCX deposits, a signer set, one sponsored user operation at block 26,475,924); the owner cleared the signer at block 26,580,021. Dormant with nothing held at the block, so the notice stands for the next signer. Confirmed.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
