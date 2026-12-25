---
id: vaultimpl-c09caab9-signer-quorum
format: 2
title: "Bridge vault pays withdrawals on its governance's forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "One forged key replaces the vault's code; the governance can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc09caab96952c15ef63ebb7a2a79ee4c76936090"
  name: "VaultImpl"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc09caab96952c15ef63ebb7a2a79ee4c76936090#code
  proxy_of: "0x8df668aee477671318c03c80f8911aa870422eee"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the vault to a governance that checks post-quantum signatures, and upgrade it to do the same."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x8df668aee477671318c03c80f8911aa870422eee"
  file: "bridge-evm-contract/contracts/vault/Vault.impl.sol"
  line: 611
  has: "address va = ecrecover(whash,v[i],r[i],s[i]);"
  says: "each withdrawal signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "isowner"
  source: "0x8df668aee477671318c03c80f8911aa870422eee"
  file: "bridge-evm-contract/contracts/vault/Vault.impl.sol"
  line: 612
  has: "if(mig.isOwner(va)){"
  says: "a recovered address counts only if governance lists it as an owner"
  for: [evidence-1, what, justification, action]
- id: "required"
  source: "0x8df668aee477671318c03c80f8911aa870422eee"
  file: "bridge-evm-contract/contracts/vault/Vault.impl.sol"
  line: 526
  has: "require(validatorCount >= IGovernance(governance_()).required());"
  says: "the count of owners who signed must reach governance's required()"
  for: [evidence-1, what]
- id: "govsrc"
  source: "0x8df668aee477671318c03c80f8911aa870422eee"
  file: "bridge-evm-contract/contracts/vault/Vault.impl.sol"
  lines: [289, 291]
  has: "return IProxy(admin_()).owner();"
  says: "governance is the owner of the proxy's admin contract"
  for: [what]
- id: "gov"
  call: "0xc09caab96952c15ef63ebb7a2a79ee4c76936090"
  fn: "governance_()(address)"
  is: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  says: "the vault's governance address at the block"
  for: [evidence-2, what]
- id: "paowner"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  fn: "owner()(address)"
  is: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  says: "the proxy admin's owner is the governance key"
  for: [evidence-2, what]
- id: "paof"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  fn: "getProxyAdmin(address)(address)"
  args: ["0xc09caab96952c15ef63ebb7a2a79ee4c76936090"]
  is: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  says: "the proxy admin contract is this vault's admin"
  for: [evidence-3]
- id: "wdplain"
  call: "0xc09caab96952c15ef63ebb7a2a79ee4c76936090"
  data: "0x2ac5ab1b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000064b4c4159544e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000020ae4ae7a057c1c207960b1b5f617ff5fe2cb226e508a47a701f18acb86fb808f555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "a withdraw call with valid chain fields reverts at the block"
  for: [evidence-2, what]
- id: "wdstub"
  call: "0xc09caab96952c15ef63ebb7a2a79ee4c76936090"
  data: "0x2ac5ab1b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000064b4c4159544e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000020ae4ae7a057c1c207960b1b5f617ff5fe2cb226e508a47a701f18acb86fb808f555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x74f97f76361f1c4f53fa4575fa368032e0ac0301": {"code": "0x63deadbeef6000526004601cfd"}}
  reverts_with: "0xdeadbeef"
  says: "with a stub at governance the same call reverts with its data: it stops at governance"
  for: [evidence-2, what]
- id: "xferowner"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  data: "0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  is: "0x"
  says: "the governance key can transfer the proxy admin, which sets a new governance"
  for: [evidence-3, what]
- id: "xferother"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  fn: "transferOwnership(address)"
  args: ["0x1111111111111111111111111111111111111111"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Ownable: caller is not the owner"
  says: "another caller cannot transfer the proxy admin"
  for: [evidence-3, what]
- id: "upgowner"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  data: "0x99a88ec4000000000000000000000000c09caab96952c15ef63ebb7a2a79ee4c769360900000000000000000000000008df668aee477671318c03c80f8911aa870422eee"
  from: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  is: "0x"
  says: "the governance key can upgrade the vault through the proxy admin"
  for: [evidence-3, what]
- id: "upgother"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  fn: "upgrade(address,address)"
  args: ["0xc09caab96952c15ef63ebb7a2a79ee4c76936090", "0x8df668aee477671318c03c80f8911aa870422eee"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Ownable: caller is not the owner"
  says: "another caller cannot upgrade the vault"
  for: [evidence-3, what]
- id: "proxy-admin"
  storage: "0xc09caab96952c15ef63ebb7a2a79ee4c76936090"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000e74a7fd0b479b87f9001dbc4b8462637bf162356"
  says: "the proxy's admin contract is 0xe74a…2356"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  fn: "owner()(address)"
  is: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  says: "the admin contract's owner is 0x74f9…0301"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  data: "0x99a88ec4000000000000000000000000c09caab96952c15ef63ebb7a2a79ee4c769360900000000000000000000000008df668aee477671318c03c80f8911aa870422eee"
  from: "0x74f97f76361f1c4f53fa4575fa368032e0ac0301"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x74f9…0301 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xe74a7fd0b479b87f9001dbc4b8462637bf162356"
  data: "0x99a88ec4000000000000000000000000c09caab96952c15ef63ebb7a2a79ee4c769360900000000000000000000000008df668aee477671318c03c80f8911aa870422eee"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validate (602-623) counts ecrecover results that governance lists as owners; governance is one account without code, so withdraw reverts now; it upgrades the vault and can hand over the proxy admin"
  claims: "1a4e5d03cae787f50d8f287ee7d2b5300ef507963390b2b0bea9ae68b9ff1170"
related:
- vaultimpl-c09caab9-rotate-signer-before-migrating
---

## What happens

This vault pays withdrawals when enough owners of its governance wallet sign with ECDSA. The governance is one plain key now, so withdrawals revert until it hands over to a wallet. A quantum attacker who derives that key controls the vault's code.

## Evidence

- [withdraw](https://etherscan.io/address/0x8df668aee477671318c03c80f8911aa870422eee#code) recovers each signature with ecrecover and counts it only if the governance contract lists it as an owner.
- [Governance](https://etherscan.io/address/0x74f97f76361f1c4f53fa4575fa368032e0ac0301) has no code and owns the [proxy admin](https://etherscan.io/address/0xe74a7fd0b479b87f9001dbc4b8462637bf162356); a withdraw call reverts where it asks governance for owners.
- The governance key can transfer the [proxy admin](https://etherscan.io/address/0xe74a7fd0b479b87f9001dbc4b8462637bf162356) or upgrade the vault through it; another caller is refused.

## Reviewer notes

### Mechanism

withdraw (Vault.impl.sol 498-539) marks the hash and _validate (602-623) recovers each signature with ecrecover and counts it if governance_().isOwner says yes, up to required(). governance_() is the proxy admin's owner, an account without code, so the question reverts at the block. That account upgrades the vault and can hand the proxy admin to a wallet, which opens the signed path again. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,179 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8df668aee477671318c03c80f8911aa870422eee
- EIP-1967 admin slot at block 26,700,000: 0xe74a7fd0b479b87f9001dbc4b8462637bf162356
- Sourcify and Etherscan for 0xc09caab96952c15ef63ebb7a2a79ee4c76936090: not verified
- Sourcify for 0x8df668aee477671318c03c80f8911aa870422eee: verified, name VaultImpl
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged withdrawal signatures passing today: the governance account can't answer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
