---
id: contract-22e39567-signed-shortcut-lost
format: 2
title: 'Dormant rsETH vault: its permit refuses holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Dormant vault; permit stops only for holders whose accounts take real code, and approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e395672fea8d435d60a512f696c74b159da182'
  code: bytecode
  code_url: https://etherscan.io/address/0x22e395672fea8d435d60a512f696c74b159da182#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before granting RESONATE_WALLET to restart deposits, know that permit refuses holders whose accounts take
  real code; they must approve.
evidence_level: executed
checks:
- id: name
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: name()(string)
  is: rsETH_4626_Vault
  says: the contract names itself rsETH_4626_Vault
  for:
  - what
- id: asset
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: asset()(address)
  is: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  says: the vault's asset is rsETH
  for:
  - what
- id: rseth
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: symbol()(string)
  is: rsETH
  says: the asset token's symbol is rsETH
  for:
  - what
- id: held
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 95479531050
  says: the vault holds 95,479,531,050 wei of rsETH
  for:
  - what
- id: supply
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: totalSupply()(uint256)
  is: 95479528328
  says: 95,479,528,328 wei of vault shares exist
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  data: '0xd505accf000000000000000000000000d1303d31823128bd6c18287632d780d41945fd9800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6785f0da9422d74964bb7cfacf4acc8ad72118d37da6e89d12b8b3aa413078f569a2041954cfc074155166d0ad11db052d06eff019e0c91d4458a94a5c0ef9b0'
  is: 0x
  says: 'a permit signed by a fresh ECDSA key for its own address succeeds: the permit path is open'
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  data: '0xd505accf000000000000000000000000d1303d31823128bd6c18287632d780d41945fd9800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6785f0da9422d74964bb7cfacf4acc8ad72118d37da6e89d12b8b3aa413078f569a2041954cfc074155166d0ad11db052d06eff019e0c91d4458a94a5c0ef9b0'
  reverts_with: INVALID_SIGNER
  says: the same signature over another amount recovers another address and reverts INVALID_SIGNER
  for:
  - notes
- id: permit-zero
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001e6785f0da9422d74964bb7cfacf4acc8ad72118d37da6e89d12b8b3aa413078f569a2041954cfc074155166d0ad11db052d06eff019e0c91d4458a94a5c0ef9b0'
  reverts_with: INVALID_SIGNER
  says: a signature that recovers zero reverts INVALID_SIGNER even for owner zero
  for:
  - evidence-1
  - justification
- id: permit-1271
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  data: '0xd505accf000000000000000000000000d1303d31823128bd6c18287632d780d41945fd9800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6785f0da9422d74964bb7cfacf4acc8ad72118d37da6e89d12b8b3aa413078f569a2041954cfc074155166d0ad11db052d06eff019e0c91d4458a94a5c0ef9b0'
  override:
    '0xd1303d31823128bd6c18287632d780d41945fd98':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNER
  says: with code at the owner that answers ERC-1271's magic value to anything, a wrong signature still reverts
  for:
  - action
  - evidence-1
  - what
- id: no1271
  selector: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: sig-text
  bytecode: '0x22e395672fea8d435d60a512f696c74b159da182'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the code holds the INVALID_SIGNER revert text of the permit check
  for:
  - evidence-1
- id: approve
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0xd1303d31823128bd6c18287632d780d41945fd98'
  is: true
  says: approve from the holder's own account succeeds without a signature
  for:
  - action
  - justification
  - what
- id: no-role
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5245534f4e4154455f57414c4c45540000000000000000000000000000000000'
  - '0x1111111111111111111111111111111111111111'
  is: false
  says: the test account does not hold RESONATE_WALLET
  for:
  - notes
- id: mint-auth
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: mint(uint256,address)(uint256)
  args:
  - 1000000000000
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '!AUTH'
  says: mint reverts !AUTH for an account without RESONATE_WALLET
  for:
  - notes
- id: wd-auth
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: withdraw(uint256,address,address)(uint256)
  args:
  - 1000000000000
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '!AUTH'
  says: withdraw reverts !AUTH for an account without RESONATE_WALLET
  for:
  - notes
- id: redeem-auth
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: redeem(uint256,address,address)(uint256)
  args:
  - 1000000000000
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '!AUTH'
  says: redeem reverts !AUTH for an account without RESONATE_WALLET
  for:
  - notes
- id: dep-auth
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: deposit(uint256,address)(uint256)
  args:
  - 1000000000000
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '!AUTH'
  says: deposit reverts !AUTH for an account without the depositor role
  for:
  - evidence-3
- id: dep-role
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: deposit(uint256,address)(uint256)
  args:
  - 1000000000000000000
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x22e395672fea8d435d60a512f696c74b159da182':
      stateDiff:
        '0xdf0075577056ec3643b5c36207fac3a8a31b037f900553d2d425f63165fbe444': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7':
      stateDiff:
        '0x8df201bd27f2966348a2a146b04f0d259c4e6d127bc13c15dc7ac7298c950197': '0x0000000000000000000000000000000000000000ffffffffffffffffffffffff'
        '0x703724709e57c9adbaa6bef0c07342b2811ee306c68e42ec688e7abb0403aa89': '0x0000000000000000000000000000000000000000ffffffffffffffffffffffff'
  is: 999999971491271793
  says: with the RESONATE_WALLET role and rsETH balance and allowance set, an account deposits 1 rsETH and gets
    shares
  for:
  - action
  - evidence-3
- id: role-admin
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5245534f4e4154455f57414c4c45540000000000000000000000000000000000'
  is: '0x4f50455241544f52000000000000000000000000000000000000000000000000'
  says: the OPERATOR role administers the RESONATE_WALLET role
  for:
  - action
  - evidence-3
- id: op-role
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f52000000000000000000000000000000000000000000000000'
  - '0x0c6c8f014d1b3e37f470d39356379e220e4beb67'
  is: true
  says: 0x0c6c…eb67 holds the OPERATOR role
  for:
  - action
  - evidence-3
- id: op-code
  code: '0x0c6c8f014d1b3e37f470d39356379e220e4beb67'
  is: empty
  says: the operator account has no code
  for:
  - action
  - evidence-3
- id: rw-slot
  storage: '0x22e395672fea8d435d60a512f696c74b159da182'
  slot: '0xdf0075577056ec3643b5c36207fac3a8a31b037f900553d2d425f63165fbe444'
  is: 0
  says: the role slot overridden in the deposit simulation is unset for the test account, so the override grants
    the role
  for:
  - evidence-3
- id: maturity
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: MATURITY_TIMESTAMP()(uint256)
  is: 1719446400
  says: the vault's maturity time is 1719446400
  for:
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is 1794969479, past the maturity time
  for:
  - justification
  - what
- id: claimed
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: hasBeenClaimed()(bool)
  is: true
  says: the vault reads as claimed
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: hold-bal
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe0a03981e2d728246198c4904399cd5d004f1201'
  is: 95479528328
  says: 0xe0a0…1201 holds 95,479,528,328 shares, the whole supply
  for:
  - evidence-2
  - what
- id: hold-code
  code: '0xe0a03981e2d728246198c4904399cd5d004f1201'
  is: contract
  bytes: 45
  says: the share holder has 45 bytes of real code
  for:
  - evidence-2
  - what
- id: hold-clone
  bytecode: '0xe0a03981e2d728246198c4904399cd5d004f1201'
  has: 363d3d373d3d3d363d73bdaf965fcfe4730707424a71389f7426969853115af43d82803e903d91602b57fd5bf3
  says: the holder's 45 bytes are an EIP-1167 clone of 0xbdaf…5311
  for:
  - evidence-2
  - what
- id: hold-role
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5245534f4e4154455f57414c4c45540000000000000000000000000000000000'
  - '0xe0a03981e2d728246198c4904399cd5d004f1201'
  is: true
  says: the share holder holds the RESONATE_WALLET role
  for:
  - evidence-2
- id: lp
  call: '0x4f43c77872db6ba177c270986cd30c3381af37ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 0
  says: the vault holds no Pendle market LP
  for:
  - notes
- id: sy
  call: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 0
  says: the vault holds no SY-rsETH
  for:
  - notes
- id: pt
  call: '0xb05cabcd99cf9a73b19805edefc5f67ca5d1895e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 0
  says: the vault holds no PT-rsETH-27JUN2024
  for:
  - notes
- id: yt
  call: '0x0ed3a1d45dfdcf85bcc6c7bafdc0170a357b974c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e395672fea8d435d60a512f696c74b159da182'
  is: 0
  says: the vault holds no YT-rsETH-27JUN2024
  for:
  - notes
- id: market
  call: '0x22e395672fea8d435d60a512f696c74b159da182'
  fn: pendleMarket()(address)
  is: '0x4f43c77872db6ba177c270986cd30c3381af37ee'
  says: the vault's Pendle market is 0x4f43…37ee
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-22e39567, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: rsETH_4626_Vault 0x22e39567 (unverified code; reads at block 26438999). permit recovers the owner
    by ECDSA and reverts INVALID_SIGNER unless the result is non-zero and equals the owner. It asks no ERC-1271;
    approve sets the same allowance directly. Dormant: MATURITY_TIMESTAMP 1719446400 is below the block''s timestamp
    1794969479, hasBeenClaimed is true, and it holds no ETH, no Pendle LP/SY/PT/YT and 95,479,531,050 wei of rsETH.
    Its one share holder (balance = totalSupply 95,479,528,328) is 0xe0a0…1201, an EIP-1167 clone that has real
    code and holds RESONATE_WALLET, so permit cannot serve it. OPERATOR 0x0c6c…eb67, an account without code, administers
    RESONATE_WALLET; a simulated deposit by a role holder still mints shares, so the operator can restart deposits.
    INFORMATIONAL PQ-19 dormant migration notice; whose null. A refuter objected; the author corrected the card,
    and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: The brief's permit, ERC-1271 and approve checks establish PQ-19; maturity, claimed state and deposit simulation support a dormant, restartable vault; no duplicate is listed."
  claims: "c9148ab44732ee6151f2a17c815a6ab4d08aa80f601a9e08aa5b8757bd1cc577"
related: []
---

## What happens

This rsETH vault's shares can be approved by ECDSA permit or by approve; permit asks no ERC-1271. It is dormant: its maturity has passed, it reads as claimed, and it holds no ETH and 95,479,531,050 wei of rsETH. Its one share holder is a clone with real code, which cannot use permit.

## Evidence

- [permit](https://etherscan.io/address/0x22e395672fea8d435d60a512f696c74b159da182#code) reverts INVALID_SIGNER unless the recovered address is non-zero and equals the owner; it asks no ERC-1271.
- [balanceOf](https://etherscan.io/address/0x22e395672fea8d435d60a512f696c74b159da182#code) gives every share to 0xe0a0…1201, an EIP-1167 clone with real code that holds the RESONATE_WALLET role.
- [deposit](https://etherscan.io/address/0x22e395672fea8d435d60a512f696c74b159da182#code) needs RESONATE_WALLET, which an OPERATOR account without code grants; a deposit with it still mints shares.

## Reviewer notes

### Mechanism

permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest from the stored DOMAIN_SEPARATOR, the permit typehash and the owner's nonce, calls the ecrecover precompile, and requires the result to be non-zero and equal to owner, else it reverts INVALID_SIGNER; a zero recovery therefore reverts. No isValidSignature call is on the path. approve(spender, amount) sets the same allowance for msg.sender. Deposit, mint, withdraw and redeem each revert !AUTH for an account without RESONATE_WALLET. The OPERATOR role administers RESONATE_WALLET and is held by 0x0c6c8f014d1b3e37f470d39356379e220e4beb67, an account without code. State at the block: MATURITY_TIMESTAMP is 1719446400, below the block's timestamp 1794969479; hasBeenClaimed is true; totalSupply is 95,479,528,328 and all of it is held by 0xe0a03981e2d728246198c4904399cd5d004f1201, an EIP-1167 clone of 0xbdaf965fcfe4730707424a71389f742696985311 that holds RESONATE_WALLET. The vault holds no ETH, no Pendle market LP, SY, PT or YT, and 95,479,531,050 wei of rsETH. A simulated deposit by an account given RESONATE_WALLET still mints shares, so the operator can restart the vault by granting the role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector, and a simulation with code at the owner that answers the magic value to anything still reverts INVALID_SIGNER.
- Ruled out: a zero recovery accepted as owner zero: a permit for owner zero with an invalid v reverts INVALID_SIGNER.
- Ruled out: a vault closed for good: a deposit by an account holding RESONATE_WALLET succeeds at this block in a simulation, and the OPERATOR role that grants it is held by an account without code.
- Ruled out: a current holder that relies on permit: the only share holder, 0xe0a03981e2d728246198c4904399cd5d004f1201, already has real code, so no key signs permit for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
