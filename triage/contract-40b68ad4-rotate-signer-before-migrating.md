---
id: contract-40b68ad4-rotate-signer-before-migrating
format: 2
title: "The paymaster's gas sponsorships stop when its signer's account takes code"
status: candidate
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
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified ERC-4337 paymaster accepts a user operation only with a signature from the signer it stores. The signer is unset at the block, so no signed path runs today; once the owner sets one, a signer whose account takes real code stops the signed path until the owner sets another.

## Evidence

- [The paymaster](https://etherscan.io/address/0x40b68ad4e74d91d2406351f44005b53957cf45a3#code) recovers the signature with ECDSA and requires the signer stored at slot 4, read by signer(); setSigner is owner-only.

## Reviewer notes

### Mechanism

The runtime (10,984 bytes, unverified) holds an OpenZeppelin-style ECDSA.recover: the low-s bound against half of the secp256k1 order, the (v, r, s) layout in memory, and a STATICCALL to the ecrecover precompile (pc 0x200e). The caller of that recovery compares the recovered address, masked, with the address at storage slot 4 (the byte pattern 600454…911614), and signer() reads slot 4: both are zero at the block. The dispatcher holds setSigner(address) (0x6c19e783) and transferOwnership(address); a setSigner call from an unrelated account reverts with OwnableUnauthorizedAccount(address), so the owner rotates the signer. The recovery runs in validatePaymasterUserOp (0x52b7512c), which only the v0.7 entry point may call: it hashes the operation and the paymaster data under the Ethereum signed-message prefix, recovers with tryRecover, and sets the signature-failed bit of the validation data it packs with the validity times unless the recovery succeeds and matches slot 4. No ERC-1271 call is made to the signer. Every operation the paymaster pays for goes through this check, so with the signer unset the paymaster is dormant; the owner (0x899c9031…, an EOA with an EIP-7702 delegation, nonce 238) can set one, and setSigner from the owner succeeds. Once a signer is set, real code at it stops sponsorships until the owner sets another; a delegation still recovers. Users deposit the token (LCX) with transferFrom into per-user balances, and the paymaster pays gas from its entry point deposit, so the money is mixed; it holds nothing at the block.

### Checks

- Header facts at block 26,590,000; row 309 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2140e71d`, 1 address of the sweep runs this code.
- A second recovery in validatePaymasterUserOp, linking a sender to a payer under an EIP-712 hash, compares with an address from the call, not with slot 4; it is not this card's key.

### Questions

- Is this paymaster in use? At the block its signer is unset and it holds no ETH, LCX or entry point deposit; if it was never set up it is not affected, though its live owner could still set a signer.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): named the signed path (validatePaymasterUserOp, entry point v0.7) in place of the open sentence, called it a paymaster in title, body and evidence, set whose to mixed, and added checks for the owner setting a signer, the owner's live delegated key, the entry point and the deposits.
- 2026-12-10: fradamt-agent:01a25ac4-782a (Claude): left a candidate; a second check judged the code unused here (signer unset, no deposit or holdings), which the card's facts do not settle.
