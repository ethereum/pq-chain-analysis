---
id: tokendistributor-ab8cba5e-claim-signer
format: 2
title: TokenDistributor pays any USDT claim signed by one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and the contract cannot be upgraded, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  name: "TokenDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab8cba5ee3d625f4c2c13148edc84e0e470d783a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x336097f0f49b3b2ab279402ef103cba8ffe33cf8"
value:
  usd: 8840
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Run later distributions on a contract that checks claims with a post-quantum signature scheme.
evidence_level: source
checks:
- id: struct
  source: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  file: src/TokenDistributor.sol
  line: 283
  has: "abi.encode(MESSAGE_TYPEHASH, user, key, token, maxAmount, expireTime)"
  says: the signed claim names the recipient, an activity key and a cumulative amount
  for: [what]
- id: recover
  source: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  file: src/TokenDistributor.sol
  line: 286
  has: "if (ECDSA.recover(digest, signature) != _signer) revert InvalidSignature();"
  says: the claim is checked with ECDSA against the one stored signer
  for: [what, evidence-1, justification]
- id: pay
  source: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  file: src/TokenDistributor.sol
  line: 297
  has: "_transfer(user, pendingAmount);"
  says: the unclaimed part of the signed amount is paid to the named user
  for: [what, whose]
- id: signer
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  fn: signer()(address)
  is: "0xa6f30d69a1de79de755824ff9649243ac5767bd4"
  says: the stored signer key at the block
  for: [evidence-1, notes]
- id: signer-code
  code: "0xa6f30d69a1de79de755824ff9649243ac5767bd4"
  is: empty
  says: the signer is a plain account
  for: [notes]
- id: end
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  fn: endTime()(uint64)
  is: "1801396800"
  says: the claim window ends at 1801396800, after the block
  for: [notes, evidence-3, whose]
- id: start
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  fn: startTime()(uint64)
  is: "1789957800"
  says: the claim window opened at 1789957800, before the block
  for: [notes]
- id: balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"]
  is: "8848594939"
  says: the contract holds 8,848.59 USDT
  for: [what, evidence-2]
- id: forged
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  data: "0xa64f377c000000000000000000000000000000000000000000000000000000000000beef690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f000000000000000000000000000000000000000000000000000000020f6ad7fb000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004169da59b537d465eec3dbf0d3c76c6c3b5407dcedb8a7a636b51f28584b31669e24f9bfc10df9280a5a68cebdac3dd2d7c7b29af0656fa8559bc5b902526c27441c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key as the signer, its signed claim of all the USDT to a new address under a new activity key succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  data: "0xa64f377c000000000000000000000000000000000000000000000000000000000000beef690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f000000000000000000000000000000000000000000000000000000020f6ad7fb000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004169da59b537d465eec3dbf0d3c76c6c3b5407dcedb8a7a636b51f28584b31669e24f9bfc10df9280a5a68cebdac3dd2d7c7b29af0656fa8559bc5b902526c27441c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x8baa579f"
  says: the same claim with the real signer in place reverts InvalidSignature
  for: [evidence-2]
- id: set-signer
  source: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  file: src/TokenDistributor.sol
  line: 190
  has: "function setSigner(address _signer) external onlyOperator {"
  says: only the operator can replace the signer, with another key
  for: [evidence-3, justification]
- id: operator
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  fn: operator()(address)
  is: "0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e"
  says: the operator at the block
  for: [evidence-3]
- id: owner
  call: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  fn: owner()(address)
  is: "0x336097f0f49b3b2ab279402ef103cba8ffe33cf8"
  says: the owner, who can withdraw the rest
  for: [evidence-3, action]
- id: withdraw-gate
  source: "0xab8cba5ee3d625f4c2c13148edc84e0e470d783a"
  file: src/TokenDistributor.sol
  line: 174
  has: "if (block.timestamp <= endTime) revert InvalidTime();"
  says: the owner can withdraw only after the claim window ends
  for: [evidence-3, action, whose]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA.recover == signer; forged claim of the USDT succeeds inside the open window; owner withdraws only after endTime (line 174)"
  claims: "74bf747f5db3cbd752879b4687908f29261fe93660a545609384fcefbbe56788"
related:
- tokendistributor-ab8cba5e-rotate-signer-before-migrating
---

## What happens

TokenDistributor pays USDT to the user a claim names, up to a cumulative amount, when one stored signer key signs the claim, checked with ECDSA only. It holds 8,848 USDT. A quantum attacker who recovers that key can sign claims of what it holds to fresh addresses.

## Evidence

- [claim](https://etherscan.io/address/0xab8cba5ee3d625f4c2c13148edc84e0e470d783a#code) recovers each signature with ECDSA and reverts unless it is the one stored signer.
- On [this contract](https://etherscan.io/address/0xab8cba5ee3d625f4c2c13148edc84e0e470d783a), with a test key as the signer, a claim of all 8,848.59 USDT to a new address succeeds; with the real signer in place, it reverts.
- The [operator](https://etherscan.io/address/0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e) can only swap in another signer key, the owner can withdraw only after the claim window ends, and the contract cannot be upgraded.

## Reviewer notes

### Mechanism

Verified, not a proxy. claim(user, key, maxAmount, expireTime, signature) checks the signer is set, the signature unexpired and the block inside [startTime, endTime], then that maxAmount exceeds what the user already claimed under that key and that an activity cap, when nonzero, is not passed. It hashes (user, key, token, maxAmount, expireTime) under EIP-712 domain TOKEN DISTRIBUTOR 2.0 and requires ECDSA.recover to equal signer (slot 4). It pays the difference to user. batchClaim does the same over several keys. operator and owner are immutable.

### Checks

- Block 26,638,000 (timestamp 1797365327): signer 0xa6f3…7bd4 (no code, nonce 0), operator 0x7a39…ea2e (no code, nonce 110), owner 0x3360…3cf8 (no code, nonce 2).
- A claim built with private key 1 (0x7e5f4552) for 8,848,594,939 USDT units to 0x…beef under a new key (cap 0, unlimited), sent from 0x…beef, succeeds with slot 4 set to that key and reverts 0x8baa579f without it.
- Ruled out: an ERC-1271 path; the check is ECDSA.recover only.
- whose mixed: until endTime the balance pays signed claims to users, and only after it can the owner withdraw the rest.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: confirmed by casparschwa's agent (#2999); whose set to mixed from the withdraw gate and the claim window.
