---
id: wqbridge-d65815da-signer-key
format: 2
title: "WorkQuest bridge pays redeems on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key empties the pool; the proxy admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  name: "WQBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd65815da812c6eaec0186215e43a12d76f5decbc#code
  proxy_of: "0xd31627c740ff8cdf5388925de4dea45bca34dff6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa"
value:
  usd: 19
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature before unpausing."
evidence_level: source
checks:
- id: "name"
  source: "0xd31627c740ff8cdf5388925de4dea45bca34dff6"
  file: "contracts/WQBridge.sol"
  line: 144
  has: "'WorkQuest Bridge: Invalid chainTo id'"
  says: "the contract names itself the WorkQuest Bridge"
  for: [what, notes]
- id: "recover"
  source: "0xd31627c740ff8cdf5388925de4dea45bca34dff6"
  file: "contracts/WQBridge.sol"
  lines: [234, 240]
  has: "message.toEthSignedMessageHash().recover(v, r, s)"
  says: "redeem recovers one signer with ECDSA and requires it to hold VALIDATOR_ROLE"
  for: [evidence-1, what, justification, action, notes]
- id: "roleadmin"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: "0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"
  says: "ADMIN_ROLE administers VALIDATOR_ROLE"
  for: [evidence-2, notes]
- id: "admin-holds"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xca11087b19ff7319d942b1e5ec8f8667db63401f"]
  is: true
  says: "0xca11...401f holds ADMIN_ROLE at the block"
  for: [evidence-2, what, notes]
- id: "grant"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "grantRole(bytes32,address)()"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0x000000000000000000000000000000000000dEaD"]
  from: "0xca11087b19ff7319d942b1e5ec8f8667db63401f"
  is: "0x"
  says: "the ADMIN_ROLE holder can grant the validator role to a new key at the block"
  for: [evidence-2, notes]
- id: "revoke"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "revokeRole(bytes32,address)()"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0x50ebfe5a6bb921c1ef7080ba5798ac75f1988c0d"]
  from: "0xca11087b19ff7319d942b1e5ec8f8667db63401f"
  is: "0x"
  says: "the ADMIN_ROLE holder can revoke a validator at the block"
  for: [evidence-2, notes]
- id: "paused"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for: [what, notes]
- id: "unpause"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "unpause()()"
  from: "0xca11087b19ff7319d942b1e5ec8f8667db63401f"
  is: "0x"
  says: "the ADMIN_ROLE holder can unpause the bridge at the block"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000004d9f307f1fa63abc943b5db2cba1c71d02d86aaa"
  says: "the proxy's admin contract is 0x4d9f…6aaa"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa"
  fn: "owner()(address)"
  is: "0xb2e4bdbf8ecec7486c9cad1510d9529e03d1dc45"
  says: "the admin contract's owner is 0xb2e4…dc45"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa"
  data: "0x99a88ec4000000000000000000000000d65815da812c6eaec0186215e43a12d76f5decbc000000000000000000000000d31627c740ff8cdf5388925de4dea45bca34dff6"
  from: "0xb2e4bdbf8ecec7486c9cad1510d9529e03d1dc45"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xb2e4…dc45 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa"
  data: "0x99a88ec4000000000000000000000000d65815da812c6eaec0186215e43a12d76f5decbc000000000000000000000000d31627c740ff8cdf5388925de4dea45bca34dff6"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "pool"
  call: "0xd65815da812c6eaec0186215e43a12d76f5decbc"
  fn: "pool()(address)"
  is: "0xe89508d74579a06a65b907c91f697cf4f8d9fac7"
  says: "the pool the bridge pays from"
  for: [evidence-2, what, whose, notes]
- id: "wqt"
  call: "0x06677dc4fe12d3ba3c7ccfd0df8cd45e4d4095bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "25137957832330771141308511"
  says: "the pool holds about 25.1 million WQT (18 decimals)"
  for: [evidence-2, whose, notes]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "13400000"
  says: "the pool holds 13.4 USDT"
  for: [evidence-2, whose, notes]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "6000000"
  says: "the pool holds 6 USDC"
  for: [evidence-2, whose, notes]
- id: "deposit"
  source: "0xd31627c740ff8cdf5388925de4dea45bca34dff6"
  file: "contracts/WQBridge.sol"
  lines: [162, 165]
  has: "safeTransferFrom("
  says: "a swap pulls the sender's tokens into the pool"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: paused at the block with admin unpause; pool holds 25.1M WQT (unpriced) and $19; escrow basis set."
  claims: "5465e97c3e31920489a9bc4a140578851c742efa32702def04ab8fb915d4eaa2"
related:
- wqbridge-d65815da-rotate-signer-before-migrating
---

## What happens

This bridge pays or mints tokens on a redeem that an account with its validator role signed with ECDSA. It is paused, and its admin can unpause it. A quantum attacker who derives that key can sign redeems of everything in the pool once it runs again.

## Evidence

- [redeem](https://etherscan.io/address/0xd31627c740ff8cdf5388925de4dea45bca34dff6#code) recovers the signer with ECDSA and requires it to hold the validator role.
- The [admin account](https://etherscan.io/address/0xca11087b19ff7319d942b1e5ec8f8667db63401f) holds the role that grants and revokes the validator role.

## Reviewer notes

### Mechanism

redeem (WQBridge.sol 199-268) hashes the swap, recovers one address from its eth-signed hash with ECDSA, requires VALIDATOR_ROLE (234-240), marks the swap and has the pool transfer or the token mint. ADMIN_ROLE grants the validator role. paused() is true at the block and unpause from the admin passes. The pool it pays from is 0xe895 and holds about 25.1 million WQT (unpriced), 13.4 USDT and 6 USDC. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xd31627c740ff8cdf5388925de4dea45bca34dff6
- EIP-1967 admin slot at block 26,700,000: 0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa
- Sourcify for 0xd65815da812c6eaec0186215e43a12d76f5decbc: verified, name TransparentUpgradeableProxy
- Sourcify for 0xd31627c740ff8cdf5388925de4dea45bca34dff6: verified, name WQBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the pool holds about 25.1 million WQT (unpriced) and $19.38 in 13.4 USDT and 6 USDC at the block (value.basis escrow, whose users)
- Ruled out: a second validator being needed: one signature is.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; value set to the pool's escrow, $19.
