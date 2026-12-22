---
id: strategyexecutor-79c55460-rotate-signer-before-migrating
format: 2
title: Strategy executor stops trading if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin Safe can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  name: StrategyExecutor
  code: bytecode
  code_url: https://etherscan.io/address/0x79c5546042e8c10ff0bd251e9379f6f0de804bb5#code
  copies: 2
  family: b0887a50e033efb40b2b324b4209acdb
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one through the admin Safe before the signer key's
  account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by staticcall with all remaining gas
  for:
  - evidence-1
  - what
- id: role
  bytecode: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  has: 5b9050611aa07f3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b9282610ee8565b611ac857604051
  says: after the recovery the code checks hasRole(0x3054010a…3b92, signer) and reverts if it is false
  for:
  - evidence-1
  - justification
  - what
- id: rolename
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  data: '0x3dc498c9'
  is: '0x3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b92'
  says: the contract's own role getter returns the role the signature check requires
  for:
  - evidence-1
- id: no1271
  selector: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: holder
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b92'
  - '0x6105ef863d2db54204fc6dfcb7cd3029b348b437'
  is: true
  says: key 0x6105…b437 holds the signer role at the block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x6105ef863d2db54204fc6dfcb7cd3029b348b437'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: tx1
  tx: '0x37da218074692c611a80a243fe852b39b5c4e1a1f1e53f347bfb1e3fc138d165'
  to: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  ok: true
  says: a relayed signed order to this contract succeeded
  for:
  - evidence-2
  - what
- id: executed
  logs: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  topic: '0xfc3c52f325441c970073df19dee277a6671acf11d3ba4ba668ccd28d8e145514'
  from: 25196160
  to: 25198159
  min: 5
  has: 0000000000000000000000006105ef863d2db54204fc6dfcb7cd3029b348b437
  says: signed orders executed after deployment name key 0x6105…b437 as their signer
  for:
  - evidence-2
  - what
- id: granted
  logs: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b92'
  from: 25196160
  to: 25198159
  count: 1
  has: 6105ef863d2db54204fc6dfcb7cd3029b348b437
  says: the signer role was granted to key 0x6105…b437 at deployment
  for:
  - notes
- id: roleadmin
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: adminholder
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1fb302fb7d1ceac1be04a45f06ecefcde40f9892'
  is: true
  says: Safe 0x1fb3…9892 holds the default admin role at the block
  for:
  - action
  - evidence-3
- id: safe
  call: '0x1fb302fb7d1ceac1be04a45f06ecefcde40f9892'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 owner signatures
  for:
  - evidence-3
- id: grant
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  data: '0x2f2ff15d3054010a18b78ca5313ea504b451ee7a67a793be340e3ac96f5e95fa7e483b92000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1fb302fb7d1ceac1be04a45f06ecefcde40f9892'
  is: 0x
  says: grantRole of the signer role to a new address succeeds when the admin Safe calls it
  for:
  - action
  - evidence-3
  - justification
- id: withdraw
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  data: '0x44004cc1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000001fb302fb7d1ceac1be04a45f06ecefcde40f989200000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x1fb302fb7d1ceac1be04a45f06ecefcde40f9892'
  is: 0x
  says: the admin Safe can withdraw the contract's whole WETH balance without a signature
  for:
  - whose
- id: withdraw-denied
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  data: '0x44004cc1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000001fb302fb7d1ceac1be04a45f06ecefcde40f989200000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xebb9900decc05c2102a7f74c0b2e41785735086b'
  reverts_with: '0xe2517d3f'
  says: 'the relayer cannot withdraw: withdrawERC20 needs the default admin role'
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  is: 1000000000000000
  says: the contract holds 0.001 WETH
  for:
  - notes
- id: domain
  call: '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - StrategyExecutor
  - '1'
  - 1
  - '0x79c5546042e8c10ff0bd251e9379f6f0de804bb5'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself StrategyExecutor in its EIP-712 domain
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79c55460, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified StrategyExecutor 0x79c55460 runs a relayed order only
    if the ECDSA signer holds its signer role (all gas forwarded, no ERC-1271); signer 0x6105..b437 has no code
    and also owns the admin Safe (2 of 3), which can revoke and grant the role: PQ-17 migration notice, INFORMATIONAL.
    It is not paused; the 0.001 WETH is the operator''s (admin-only withdrawal). The recorded trade used 240,754
    of 500,000 gas. Grants after the deployment logs were not read, so it stays a candidate. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show ecrecover then hasRole(signer) with no 1271 branch; 0x6105\u2026b437 holds the role and signed tx1; the admin Safe (2 of 3) can grant and revoke it"
  claims: "ab93397bd7d6e1780d8973bf4d34d0a598610cd9ceb00a78a4680b8acc877290"
related: []
---

## What happens

This contract trades through approved adapters when its relayer submits an order signed by a key that holds its signer role, checked with ECDSA. If that key's account takes real code, every signed order fails; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x79c5546042e8c10ff0bd251e9379f6f0de804bb5#code) recovers the order's signer with ECDSA and reverts unless it holds the signer role.
- A [relayed order](https://etherscan.io/tx/0x37da218074692c611a80a243fe852b39b5c4e1a1f1e53f347bfb1e3fc138d165) ran on the signature of key 0x6105…b437, which still holds the signer role.
- Its [admin Safe](https://etherscan.io/address/0x1fb302fb7d1ceac1be04a45f06ecefcde40f9892), 2 of 3 owners, can grant the signer role to a new key and revoke the old one.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The five signed entry points (selectors 0x1388a3bb, 0x78394fe2, 0xca507495, 0xd276fb55, 0xf7d265e6) hash an EIP-712 order and call one of three helpers that hash the order and run OpenZeppelin ECDSA.recover (staticcall to precompile 0x01 with all remaining gas, no ERC-1271 branch); each returns to 0x1a74, which checks hasRole(0x3054010a…3b92, signer), reverting with 0xe74c68bb otherwise. The role constant is returned by the getter 0x3dc498c9. The role's admin is DEFAULT_ADMIN_ROLE, held at the block by Safe 1.4.1 0x1fb3…9892 (threshold 2; owners the deployer 0xdba0…bcde, the signer key 0x6105…b437 and the relayer 0xebb9…086b), which can call grantRole and revokeRole. At deployment (block 25,196,160) the signer role was granted to 0x6105…b437, an account with no code and nonce 0; it still holds it. Under EIP-8151, if that account takes real code, recover yields no address, ECDSA.recover reverts, and orders stop until the Safe grants the role to another key. The contract is not paused. The admin Safe can withdraw the WETH it holds without a signature (withdrawERC20 is gated by DEFAULT_ADMIN_ROLE), so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final selector 0x1626ba7e is absent and the recovery is followed only by the role check.
- Ruled out: a fixed gas amount: the staticcall to the precompile passes GAS (all remaining gas).
- Ruled out: locked funds: the admin Safe can call withdrawERC20 without any signature; the relayer cannot.
- Ruled out: other holders of the signer role granted after block 25,198,159 were not read (no wide log scan); the card names only the key that holds it at the block.
- Ruled out: the signer key is also an owner of the admin Safe; how that Safe treats an owner whose account takes real code is a separate matter, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
