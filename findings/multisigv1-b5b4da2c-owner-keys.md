---
id: multisigv1-b5b4da2c-owner-keys
format: 2
title: "A quantum attacker with three owner keys controls this multisig wallet"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move whatever it holds; the owners can replace themselves and hand over the proxy admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  name: "MultiSigV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5b4da2c8715517bce350209985d6de2c078048b#code
  proxy_of: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x52acc44323b11edc1877ce10e08b087e41845f77"
value:
  usd: 20000003
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the four owners with post-quantum accounts, and have the admin multisig hand the proxy to an admin with such owners."
evidence_level: source
checks:
- id: owners
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xf0115e6323c0cf8cbd42c6bf704625fe6895a1cf", "0x2b33f819bc37b3744e9ed20f907288ee15830d71", "0xfbe0e7d6dd55489740b27421fc69ad323906baa4"]
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  fn: "required()(uint256)"
  is: 3
  says: "three owners must approve"
  for: [what, evidence-1, justification]
- id: o1
  code: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: empty
  says: "owner 1 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o2
  code: "0xf0115e6323c0cf8cbd42c6bf704625fe6895a1cf"
  is: empty
  says: "owner 2 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o3
  code: "0x2b33f819bc37b3744e9ed20f907288ee15830d71"
  is: empty
  says: "owner 3 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o4
  code: "0xfbe0e7d6dd55489740b27421fc69ad323906baa4"
  is: empty
  says: "owner 4 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: sender
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  line: 1332
  has: "require(isOwner[msg.sender], \"MS90\");"
  says: "executeTxWithPermits must be sent by an owner"
  for: [what, evidence-1]
- id: threshold
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  line: 1336
  has: "require(rs.length + 1 == required, \"MS94\");"
  says: "the sender plus required - 1 signatures"
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1359, 1364]
  has: "address owner = ecrecover(digest, vs[i], rs[i], ss[i]);"
  says: "each co-owner signature is recovered with ecrecover and must be an owner"
  for: [what, evidence-1, justification]
- id: send
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1382, 1384]
  has: "destination.call{"
  says: "the approved call is made with value to any destination"
  for: [what, notes]
- id: direct
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1002, 1010]
  has: "ownerExists(msg.sender)"
  says: "an owner, also one with code, confirms by calling directly"
  for: [action]
- id: replace
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  is: "0x"
  says: "replaceOwner called by the wallet itself succeeds: its owners can be replaced"
  for: [action, justification]
- id: admin-slot
  storage: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x52acc44323b11edc1877ce10e08b087e41845f77"
  says: "the wallet's proxy admin is 0x52acc443"
  for: [what, evidence-2, action, notes, admin]
- id: admin-owners
  call: "0x52acc44323b11edc1877ce10e08b087e41845f77"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xf0115e6323c0cf8cbd42c6bf704625fe6895a1cf", "0x2b33f819bc37b3744e9ed20f907288ee15830d71", "0xfbe0e7d6dd55489740b27421fc69ad323906baa4"]
  says: "the admin is a multisig of the same four owners"
  for: [what, evidence-2]
- id: change-admin
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x52acc44323b11edc1877ce10e08b087e41845f77"
  is: "0x"
  says: "the admin can hand the proxy to another admin"
  for: [action, justification]
- id: hand-over-obeyed
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0x52acc44323b11edc1877ce10e08b087e41845f77"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: txcount
  call: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  fn: "transactionCount()(uint256)"
  is: 1
  says: "one transaction is recorded in it"
  for: [notes]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb5b4da2c8715517bce350209985d6de2c078048b"]
  is: 20000001900000
  says: "the wallet holds 20 million USDT"
  for: [evidence-3, notes]
- id: funded
  tx: "0x077b26750427cfc67b687316cdab99a2940e94227f1f3e6f461e07d1bad8d284"
  to: "0xb203e1170a30e68dc5b20aac08aa42619842c79e"
  ok: true
  says: "the transfer that brought the 20 million"
  for: [evidence-3, whose, notes]
- id: paid-out
  tx: "0x646d703f9620af4e1c5d5a03ea09a993d464264a1fc8945e3481c54b24f73519"
  to: "0xb5b4da2c8715517bce350209985d6de2c078048b"
  ok: true
  says: "its one payment, sent with the co-owners' signatures"
  for: [notes]
- id: o1-sent
  nonce: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: 199
  says: "owner 1 has sent 199 transactions, so its public key is known"
  for: [notes]
- id: o2-sent
  nonce: "0xf0115e6323c0cf8cbd42c6bf704625fe6895a1cf"
  is: 0
  says: "owner 2 has sent no transaction"
  for: [notes]
- id: o3-sent
  nonce: "0x2b33f819bc37b3744e9ed20f907288ee15830d71"
  is: 0
  says: "owner 3 has sent no transaction"
  for: [notes]
- id: o4-sent
  nonce: "0xfbe0e7d6dd55489740b27421fc69ad323906baa4"
  is: 0
  says: "owner 4 has sent no transaction"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-def3-7759-9ac1-da1ff570de1f, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners and threshold 3 of 4, implementation source and admin read; 20M USDT balance and transfer from users' wallet checked; whose reading not contradicted."
  claims: "0be96fc8b56fde694ff07981956667f5d67ea124cc13f1afeb14fc5735594bf2"
related: [contract-52acc443-owner-keys, multisigv1-b203e117-owner-keys]
---

## What happens

This 3-of-4 multisig wallet has four owners, plain key accounts with no code: one owner sends a transfer with two other owners' ECDSA signatures. A quantum attacker who recovers three keys can move what it holds, or upgrade it through its admin, a multisig of the same keys.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code) checks each co-owner with ecrecover and needs the sender plus two signers.
- The four [owners](https://etherscan.io/address/0xb5b4da2c8715517bce350209985d6de2c078048b#readProxyContract) have no code, and the wallet's proxy admin is a multisig of the same four.
- It holds 20 million USDT, which came on 29 December in [one transfer](https://etherscan.io/tx/0x077b26750427cfc67b687316cdab99a2940e94227f1f3e6f461e07d1bad8d284) from a larger wallet with the same first owner.

## Reviewer notes

### Mechanism

executeTxWithPermits (MultiSigV1.sol 1323 to 1372, implementation 0x471756ad) requires the sender to be an owner and rs.length + 1 == required (3). It recovers each co-owner with ecrecover, then calls the destination with value (line 1382). Owners can also confirm by msg.sender. The owners can fix it in place: the wallet can call replaceOwner on itself, and the admin 0x52acc443, whose own owners are fixed, can call changeAdmin.

The money came from the wallet 0xb203e117, whose card says it is users' money; both have 0x44c341ad as an owner. The one payment the wallet has made published the signatures of two more owners, so the three keys an attacker needs are known.

### Checks

- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: an ERC-1271 or code-size path for co-owners in executeTxWithPermits: none (lines 1359 to 1365).

### History

- 2026-12-31: filed as a candidate, at block 26,740,000.
