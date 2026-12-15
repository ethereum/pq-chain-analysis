---
id: vaultimpl-c09caab9-rotate-signer-before-migrating
format: 2
title: Bridge vault withdrawals stop counting signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the governance key can name a new signer set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  name: VaultImpl
  code: verified
  code_url: https://etherscan.io/address/0x8df668aee477671318c03c80f8911aa870422eee#code
  proxy_of: '0x8df668aee477671318c03c80f8911aa870422eee'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account takes real code, move the proxy admin's ownership to a governance contract that
  lists a new key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8df668aee477671318c03c80f8911aa870422eee'
  file: bridge-evm-contract/contracts/vault/Vault.impl.sol
  line: 611
  has: address va = ecrecover(whash,v[i],r[i],s[i]);
  says: each withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x8df668aee477671318c03c80f8911aa870422eee'
  file: bridge-evm-contract/contracts/vault/Vault.impl.sol
  line: 612
  has: if(mig.isOwner(va)){
  says: a recovered address counts only if governance lists it as an owner
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0x8df668aee477671318c03c80f8911aa870422eee'
  file: bridge-evm-contract/contracts/vault/Vault.impl.sol
  line: 526
  has: require(validatorCount >= IGovernance(governance_()).required());
  says: the count of owners who signed must reach governance's required()
  for:
  - evidence-1
  - what
- id: govsrc
  source: '0x8df668aee477671318c03c80f8911aa870422eee'
  file: bridge-evm-contract/contracts/vault/Vault.impl.sol
  lines:
  - 289
  - 291
  has: return IProxy(admin_()).owner();
  says: governance is the owner of the proxy's admin contract
  for:
  - action
  - justification
  - what
- id: noerc1271
  selector: '0x8df668aee477671318c03c80f8911aa870422eee'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: gov
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  fn: governance_()(address)
  is: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  says: the vault's governance address at the block
  for:
  - evidence-2
  - what
- id: govcode
  code: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  is: empty
  says: the governance address has no code at the block
  for:
  - evidence-2
  - what
- id: govnonce
  nonce: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  is: 380
  says: the governance key has sent 380 transactions, so it is live
  for:
  - what
- id: paowner
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  fn: owner()(address)
  is: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  says: the proxy admin's owner is the governance key
  for:
  - action
  - evidence-2
  - what
- id: paof
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  is: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  says: the proxy admin contract is this vault's admin
  for:
  - evidence-3
- id: wdplain
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  data: '0x2ac5ab1b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000064b4c4159544e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000020ae4ae7a057c1c207960b1b5f617ff5fe2cb226e508a47a701f18acb86fb808f555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a withdraw call with valid chain fields reverts at the block
  for:
  - evidence-2
  - what
- id: wdstub
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  data: '0x2ac5ab1b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000064b4c4159544e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000020ae4ae7a057c1c207960b1b5f617ff5fe2cb226e508a47a701f18acb86fb808f555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x74f97f76361f1c4f53fa4575fa368032e0ac0301':
      code: '0x63deadbeef6000526004601cfd'
  reverts_with: '0xdeadbeef'
  says: 'with a stub at governance the same call reverts with its data: it stops at governance'
  for:
  - evidence-2
  - what
- id: xferowner
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  is: 0x
  says: the governance key can transfer the proxy admin, which sets a new governance
  for:
  - action
  - evidence-3
  - justification
  - what
- id: xferother
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  fn: transferOwnership(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot transfer the proxy admin
  for:
  - evidence-3
  - what
- id: upgowner
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  data: '0x99a88ec4000000000000000000000000c09caab96952c15ef63ebb7a2a79ee4c769360900000000000000000000000008df668aee477671318c03c80f8911aa870422eee'
  from: '0x74f97f76361f1c4f53fa4575fa368032e0ac0301'
  is: 0x
  says: the governance key can upgrade the vault through the proxy admin
  for:
  - evidence-3
  - what
- id: upgother
  call: '0xe74a7fd0b479b87f9001dbc4b8462637bf162356'
  fn: upgrade(address,address)
  args:
  - '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  - '0x8df668aee477671318c03c80f8911aa870422eee'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot upgrade the vault
  for:
  - evidence-3
  - what
- id: active
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  fn: isActivated()(bool)
  is: true
  says: withdrawals are switched on at the block
  for:
  - notes
- id: policy
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  fn: policyAdmin()(address)
  is: '0x7b77d55bab818d4c2335c974e3e39eba7b33b308'
  says: the policy admin that can switch withdrawals off
  for:
  - notes
- id: pause
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  data: '0x35fbff3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7b77d55bab818d4c2335c974e3e39eba7b33b308'
  is: 0x
  says: the policy admin can call changeActivate
  for:
  - notes
- id: cold
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  fn: transferToCold(address)
  args:
  - '0x0000000000000000000000000000000000000000'
  from: '0x7b77d55bab818d4c2335c974e3e39eba7b33b308'
  reverts_with: coldWallet is not set
  says: 'the policy admin''s sweep to a cold wallet fails: none is set'
  for:
  - notes
- id: deposits
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  fn: depositCount()(uint256)
  is: 0
  says: no deposit has been counted by the vault
  for:
  - notes
- id: guard
  call: '0xd4c4d00debbfff93c65eed031efe9b060838cbb5'
  data: '0xf70fb78600000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000143333333333333333333333333333333333333333000000000000000000000000'
  from: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  is: 0x
  says: the guardian lets a 1 ETH withdrawal from the vault through at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: r-wddeleg
  call: '0xc09caab96952c15ef63ebb7a2a79ee4c76936090'
  data: '0x2ac5ab1b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000004444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000064b4c4159544e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000020ae4ae7a057c1c207960b1b5f617ff5fe2cb226e508a47a701f18acb86fb808f555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x74f97f76361f1c4f53fa4575fa368032e0ac0301':
      code: '0xef01002222222222222222222222222222222222222222'
    '0x2222222222222222222222222222222222222222':
      code: '0x63deadbeef6000526004601cfd'
  reverts_with: '0xdeadbeef'
  says: with only an EIP-7702 delegation on the governance key, a withdrawal runs the delegate's code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c09caab9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: withdrawals also reopen if the governance key gives its own account an EIP-7702 delegation
    to code that lists signers, without moving the proxy admin; the card should name both routes (and the action
    may mention it) (the card was edited after this answer)'
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s and verifiers'' notes applied: three reopening routes named and backed; an unchecked ruled-out
    clause dropped. Dormant, ECDSA-only; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validate recovers only via ecrecover and counts governance isOwner (Vault.impl.sol 602-623); dormant state backed by gov EOA code/nonce, stubbed withdraw and owner-only transfer/upgrade calls"
  claims: "0c3157b0f67b6289a4239938d003c4354b976ace07dff6dc2131e8c3c7ffde80"
related: []
---

## What happens

Withdrawals need ECDSA signatures from owners of the vault's governance contract; a signer whose account takes real code stops counting. Dormant: governance is a key with no code, so withdrawals revert until it gives its account EIP-7702 delegation, moves the proxy admin or upgrades the vault.

## Evidence

- [withdraw](https://etherscan.io/address/0x8df668aee477671318c03c80f8911aa870422eee#code) recovers each signature with ecrecover and counts it only if the governance contract lists it as an owner.
- [Governance](https://etherscan.io/address/0x74f97f76361f1c4f53fa4575fa368032e0ac0301) has no code and owns the [proxy admin](https://etherscan.io/address/0xe74a7fd0b479b87f9001dbc4b8462637bf162356); a withdraw call reverts where it asks governance for owners.
- The governance key can transfer the [proxy admin](https://etherscan.io/address/0xe74a7fd0b479b87f9001dbc4b8462637bf162356) or upgrade the vault through it; another caller is refused.

## Reviewer notes

### Mechanism

withdraw (Vault.impl.sol 498-539) checks the chain, marks the hash used, then _validate (602-623) recovers each (v,r,s) with ecrecover and counts it if governance_().isOwner(va); the count must reach governance_().required() (526). governance_() is owner() of the proxy's admin (285-291): the proxy admin 0xe74a7fd0b479b87f9001dbc4b8462637bf162356 names 0x74f97f76361f1c4f53fa4575fa368032e0ac0301, an account with no code and nonce 380. A withdraw call reverts with no data; with a stub at that account that reverts 0xdeadbeef, it reverts 0xdeadbeef, so it stops at the governance call. The key can call transferOwnership and upgrade on the proxy admin; another caller gets 'Ownable: caller is not the owner'. isActivated is true; policyAdmin 0x7b77d55bab818d4c2335c974e3e39eba7b33b308 can switch it off (changeActivate). The guardian filterTx called from the vault did not revert for a 1 ETH sample. depositCount is 0 and the vault holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: isValidSignature(bytes32,bytes) is absent from the implementation, and _validate calls only ecrecover (line 611).
- Ruled out: a path closed for good: the governance key has sent 380 transactions and a simulated transferOwnership from it succeeds.
- Ruled out: another exit: transferToCold by policyAdmin reverts 'coldWallet is not set'; the governance key can upgrade the vault.
- Ruled out: a break with nobody migrating: no signer set exists at the block, so nothing fails under the change by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
