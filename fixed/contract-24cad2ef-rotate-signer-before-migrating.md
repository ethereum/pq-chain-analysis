---
id: contract-24cad2ef-rotate-signer-before-migrating
format: 2
title: Deposit contract's signed withdrawals stop if its oracle moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle account moves to real code, and the owner can replace the oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  code: bytecode
  code_url: https://etherscan.io/address/0x24cad2ef40685b35a13a60f93c80f1f681b52fe9#code
  proxy_of: '0xd209968b75e3cc81dedfa78981058a2be65ef314'
  copies: 1
  upgradeable: 'yes'
  admin: '0x63a7b186819f6e0e1579a5c3b79526e9c6677533'
value:
  usd: 722
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the oracle key with changeOracle before the oracle's account moves to real code.
evidence_level: bytecode
checks:
- id: oracle
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: oracle()(address)
  is: '0x9f2733fe29762c585a0b07307b4e0bfa0ef8fd6d'
  says: the stored oracle key the withdrawals are checked against
  for:
  - what
  - whose
- id: oracle-eoa
  code: '0x9f2733fe29762c585a0b07307b4e0bfa0ef8fd6d'
  is: empty
  says: the oracle account has no code today
  for:
  - notes
- id: owner
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: owner()(address)
  is: '0xb4ca5e5cf90b14b7766337eac026320fa1c8b1bd'
  says: the owner, who can replace the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: forged
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: withdrawERC20(uint256,address,uint256,bytes)()
  args:
  - 777
  - '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  - 1
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798000000000000000000000000000000000000000000000000000000000000000a1b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not signed by oracle
  says: a token withdrawal whose signature recovers to another address is refused
  for:
  - evidence-1
  - justification
  - what
- id: forged-eth
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  data: '0xbb16918e000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798000000000000000000000000000000000000000000000000000000000000000a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not signed by oracle
  says: an ETH withdrawal (selector 0xbb16918e) whose signature recovers to another address is refused
  for:
  - evidence-1
  - what
- id: rotate
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: changeOracle(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0xb4ca5e5cf90b14b7766337eac026320fa1c8b1bd'
  is: ''
  says: the owner can set a new oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: changeOracle(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot set the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  data: '0xbedb6a080000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9f2733fe29762c585a0b07307b4e0bfa0ef8fd6d'
  is: ''
  says: the oracle itself can refund deposit 0 by a direct call, without a signature
  for:
  - notes
- id: refund-denied
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  data: '0xbedb6a080000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only oracle
  says: only the oracle can call the refund
  for:
  - notes
- id: no1271
  bytecode: '0xd209968b75e3cc81dedfa78981058a2be65ef314'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271's isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xd209968b75e3cc81dedfa78981058a2be65ef314'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: dep0
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: deposits(uint256)(uint256,uint8,uint8,address,address,uint256)
  args:
  - 0
  is:
  - 0
  - 1
  - 1
  - '0x6060ea8c8475d22450a09824bf53795ad08a61c5'
  - '0x0000000000000000000000000000000000000000'
  - 200000000000000000
  says: deposit 0 is 0.2 ETH recorded for 0x6060ea8c, still open
  for:
  - evidence-3
  - whose
- id: dep1
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: deposits(uint256)(uint256,uint8,uint8,address,address,uint256)
  args:
  - 1
  is:
  - 0
  - 1
  - 1
  - '0x6060ea8c8475d22450a09824bf53795ad08a61c5'
  - '0x0000000000000000000000000000000000000000'
  - 200000000000000000
  says: deposit 1 is 0.2 ETH recorded for 0x6060ea8c, still open
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  is: '400000000000000000'
  says: the contract holds 0.4 ETH, the two ETH deposits
  for:
  - evidence-3
  - whose
- id: lastdep
  tx: '0x13b4a2af04385a825912bbc12b5341848e7bf0c7c2ffc0d537df133b72061b96'
  to: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  ok: true
  says: a token deposit on 2019-03-26, the latest known call
  for:
  - what
- id: lastdep-eth
  tx: '0xaa0b9c4d3b52935725483b3eed8798952dcee9fdb323530f5fd966badbea6105'
  to: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  ok: true
  says: the second 0.2 ETH deposit, on 2019-03-26
  for:
  - evidence-3
- id: admin-slot
  storage: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x00000000000000000000000063a7b186819f6e0e1579a5c3b79526e9c6677533'
  says: the ZeppelinOS proxy admin is a third account, not the owner
  for:
  - evidence-2
- id: admin-live
  nonce: '0x63a7b186819f6e0e1579a5c3b79526e9c6677533'
  min: 1
  says: the proxy admin account has sent transactions (it is a live key)
  for:
  - evidence-2
- id: upgrade-fn
  source: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  file: AdminUpgradeabilityProxy.sol
  line: 256
  has: function upgradeTo(address newImplementation) external ifAdmin
  says: the proxy admin can replace the whole implementation
  for:
  - evidence-2
- id: admin-blocked
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: changeOracle(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x63a7b186819f6e0e1579a5c3b79526e9c6677533'
  reverts_with: Cannot call fallback function from the proxy admin
  says: the admin cannot call changeOracle itself; only the owner can, though the admin can upgrade
  for:
  - evidence-2
- id: rotate-other
  call: '0x24cad2ef40685b35a13a60f93c80f1f681b52fe9'
  fn: changeOracle(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-24cad2ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''no other account can'' set a new oracle is false: the proxy admin 0x63a7b186819f6e0e1579a5c3b79526e9c6677533,
    a live account distinct from the owner, can upgradeTo a new implementation that sets it; say instead that only
    the owner can call changeOracle (the proxy admin cannot, but can upgrade), or drop the clause; note: the contract
    also holds 20 SAI (deposit 2) of the same depositor, unpriced and absent from the card; add to Reviewer notes
    if wished (the card was edited after this answer)'
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A ZeppelinOS proxy (unverified; the address in use for the code of 0x1ef58c5a, removed earlier
    as uninitialized): every signed ETH or token withdrawal needs an ECDSA signature equal to the stored oracle
    (a forged one reverts ''not signed by oracle''), the owner replaces the oracle with changeOracle, and the oracle
    can also refund the depositor by a direct call. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL;
    a candidate. The refuter objected that ''no other account can'' set a new oracle is false, since the proxy admin
    (a separate live account) can upgrade the code: the reader changed the bullet to say only the owner can call
    changeOracle and the admin could upgrade, with the refuter''s checks. 20 SAI held for the same depositor are
    unpriced. A copy, 0xb842722c8bb8510c20b3dbbb934c9d4802650b8a (same bytecode), is listed on the task.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdrawals revert 'not signed by oracle' for other signers; the stored oracle is an EOA, only the owner can changeOracle, no ERC-1271 path, no depositor exit, no sibling card."
  claims: "d7661dca624f5ddc69fcbe4a07fc8b6a2b5e06b5be36cf35a4786a7a3933938d"
related: []
---

## What happens

This contract pays out ETH and token withdrawals against an ECDSA signature from its stored oracle key. If the oracle account takes real code, signed withdrawals stop until the owner sets a new oracle; an EIP-7702 delegation keeps working. Its latest known use is a deposit in March 2019.

## Evidence

- A withdrawal [signed by another key](https://etherscan.io/address/0x24cad2ef40685b35a13a60f93c80f1f681b52fe9#code) reverts with "not signed by oracle".
- Only the [owner](https://etherscan.io/address/0xb4ca5e5cf90b14b7766337eac026320fa1c8b1bd) can call changeOracle; the proxy admin, a separate live account, could also upgrade the code.
- The 0.4 ETH held are two deposits of one account, the latest known in [March 2019](https://etherscan.io/tx/0xaa0b9c4d3b52935725483b3eed8798952dcee9fdb323530f5fd966badbea6105).

## Reviewer notes

### Mechanism

A ZeppelinOS proxy over unverified code (0xd209968b, the same bytecode as 0x1ef58c5a). withdrawERC20 (0x4789dcb9), withdrawERC721 (0x67a1569b) and an ETH withdrawal (0xbb16918e) take a nonce, the amount and a 65-byte signature, recover the signer with ecrecover (all remaining gas forwarded) and require it to equal the stored oracle (slot 0x66), else revert "not signed by oracle"; then they mark the nonce used and pay msg.sender (ETH by a 2,300-gas transfer). changeOracle (0x47c421b5) is owner-only and sets a new non-zero oracle. A second oracle path, 0xbedb6a08, lets the oracle itself refund a recorded deposit to its depositor by a direct call (msg.sender == oracle, no signature), so refunds survive the oracle's migration; arbitrary signed withdrawals do not. The proxy admin 0x63a7b186 (an EOA) can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's bytecode, and the recovery compares only with the stored oracle.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards GAS, so the new price breaks nothing by itself.
- Ruled out: a direct call doing the same act (PQ-19): the oracle's direct-call refund only returns a recorded deposit to its depositor; withdrawals of other amounts or to the caller need the signature.
- Ruled out: a signature another party relies on later (PQ-15): the signature is checked in the same call that pays.
- Ruled out: owner and oracle are EOAs with nonce 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: the same code runs at the uninitialized implementation 0x1ef58c5a and behind the proxy 0xb842722c (its own owner and oracle), a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
