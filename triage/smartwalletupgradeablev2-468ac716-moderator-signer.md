---
id: smartwalletupgradeablev2-468ac716-moderator-signer
format: 2
title: "One forged moderator key empties this payout wallet"
status: candidate
severity: LOW
justification: "One forged key takes everything; the Safe that administers the wallet can remove that key with one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x468ac716493c51184162681130035b61baff040b"
  name: "SmartWalletUpgradeableV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x468ac716493c51184162681130035b61baff040b#code
  proxy_of: "0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8ca471ca2a0d9b26dce045a42ed49efaba40430f"
value:
  usd: 61514
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Revoke the moderator role from the plain key and pay out through the Safe instead."
evidence_level: executed
checks:
- id: open
  source: "0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba"
  file: SmartWalletUpgradeable.sol
  line: 90
  has: "address to = msg.sender;"
  says: "a withdrawal pays whoever brings it"
  for: [evidence-1, what]
- id: role
  source: "0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba"
  file: SmartWalletUpgradeable.sol
  line: 140
  has: "hasRole(MODERATOR_ROLE, signer)"
  says: "the recovered address must be a moderator"
  for: [evidence-1, what, justification]
- id: threshold
  call: "0x468ac716493c51184162681130035b61baff040b"
  fn: getThreshold()(uint256)
  is: 0
  says: "no payment needs approvals"
  for: [evidence-1, what, justification]
- id: moderators
  call: "0x468ac716493c51184162681130035b61baff040b"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0x71f3d55856e4058ed06ee057d79ada615f65cdf5f9ee88181b914225088f834f"]
  is: 2
  says: "two accounts are moderators"
  for: [what, evidence-3]
- id: key-role
  call: "0x468ac716493c51184162681130035b61baff040b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x71f3d55856e4058ed06ee057d79ada615f65cdf5f9ee88181b914225088f834f", "0x7d8c603307490db85850f4d2365c0fc50bf5bcdb"]
  is: true
  says: "the plain account is one of them"
  for: [what]
- id: key-code
  code: "0x7d8c603307490db85850f4d2365c0fc50bf5bcdb"
  is: empty
  says: "that moderator is a plain key"
  for: [what, justification]
- id: safe-role
  call: "0x468ac716493c51184162681130035b61baff040b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x71f3d55856e4058ed06ee057d79ada615f65cdf5f9ee88181b914225088f834f", "0xe146146d5fdad043ed062e2f5b08179973b16338"]
  is: true
  says: "the Safe is the other"
  for: [evidence-3]
- id: safe-threshold
  call: "0xe146146d5fdad043ed062e2f5b08179973b16338"
  fn: getThreshold()(uint256)
  is: 2
  says: "it is a Safe that needs two owners"
  for: [evidence-3, justification]
- id: revoke
  call: "0x468ac716493c51184162681130035b61baff040b"
  data: "0xd547741f71f3d55856e4058ed06ee057d79ada615f65cdf5f9ee88181b914225088f834f0000000000000000000000007d8c603307490db85850f4d2365c0fc50bf5bcdb"
  from: "0xe146146d5fdad043ed062e2f5b08179973b16338"
  is: "0x"
  says: "the Safe can revoke the key's role"
  for: [evidence-3, justification, action]
- id: direct
  call: "0x468ac716493c51184162681130035b61baff040b"
  data: "0x8b17b15536372b0700000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000a77b000000000000000000000000000000000000000000000000000000009604472ec"
  from: "0xe146146d5fdad043ed062e2f5b08179973b16338"
  is: "0x"
  says: "the Safe pays out without a signature"
  for: [action, notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x468ac716493c51184162681130035b61baff040b"]
  is: 40269804268
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f73468ac716493c51184162681130035b61baff040b5af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff31a9e1bd336372b0700000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000009604472ec00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000006666f7267656400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dfe929ed86a7095fee05f42eb358d688558c6d52ed84741383ddc026c661302e0ddde1fe6f8c8a6c94674dcf242407c5ba696b49004001d7613999a975064aba1c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x468ac716493c51184162681130035b61baff040b":
      stateDiff:
        "0xdd823706e874d3d3cfb09a7d83234a63a6096f10030fb46bba614bb437f8208d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000000000009604472ec"
  says: "with a test key as moderator, its signature withdraws the wallet's whole USDC"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f73468ac716493c51184162681130035b61baff040b5af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff31a9e1bd336372b0700000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000009604472ec00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000006666f72676564000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413f8244daa97a4efb368769aa2fd6cae3cdd336113470df5fa0f8514dcb8bb3cd58b8b0092ebf494dcdc2266e839a95c7232cb1e7730d69f31c14e4c6c101646a1c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x468ac716493c51184162681130035b61baff040b":
      stateDiff:
        "0xdd823706e874d3d3cfb09a7d83234a63a6096f10030fb46bba614bb437f8208d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000184620000775f395f5f620001845f5f73468ac716493c51184162681130035b61baff040b5af16200003b573d5f5f3e3d5ffd5b62000024620001fb5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff31a9e1bd336372b0700000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000009604472ec00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000006666f7267656400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dfe929ed86a7095fee05f42eb358d688558c6d52ed84741383ddc026c661302e0ddde1fe6f8c8a6c94674dcf242407c5ba696b49004001d7613999a975064aba1c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [smartwalletupgradeablev2-468ac716-rotate-signer-before-migrating]
---

## What happens

This wallet pays anyone who brings a withdrawal that a moderator key signed with ECDSA, and nothing limits the amount. A quantum attacker who recovers the one moderator key withdraws its 40,270 USDC, then its other tokens.

## Evidence

- [withdraw](https://etherscan.io/address/0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba#code) pays the caller when the recovered address holds the moderator role. The approval threshold is set to zero.
- In a simulation, one test key as moderator withdraws all 40,269 USDC of [the wallet](https://etherscan.io/address/0x468ac716493c51184162681130035b61baff040b); another key is refused.
- The other moderator is [a Safe](https://etherscan.io/address/0xe146146d5fdad043ed062e2f5b08179973b16338), which administers the roles and can revoke the key's.

## Reviewer notes

### Mechanism

withdraw (SmartWalletUpgradeable.sol 88) hashes the token, the caller, the amount, a nonce and an expiry, and verifySignature (130) requires the recovered address to hold MODERATOR_ROLE. Two accounts hold it: a Safe, which has no key to forge, and a plain account.

The Safe holds DEFAULT_ADMIN_ROLE. Once it revokes the plain key's role no signature can pass, and withdrawByModerator (105) still lets the Safe pay without one: one operator's setting, LOW. An admin can also upgrade the code.

### Checks

- eth_getCode at block 26,732,540: 2,141 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba
- EIP-1967 admin slot at block 26,732,540: 0x8ca471ca2a0d9b26dce045a42ed49efaba40430f
- Sourcify for 0x468ac716493c51184162681130035b61baff040b: verified, name TransparentUpgradeableProxy
- Sourcify for 0xdef3c1e9ec7e90ee5d0e2a114470c258a2cd3eba: verified, name SmartWalletUpgradeableV2
- value at block 26,732,540: 0.00 ETH + 4 priced tokens = $61,514

### Questions

Whose money is this? The chain does not name an owner. If it is not the signer's own, are these users' balances at a service? The rating does not depend on it.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
