---
id: teafipaymaster-8a216d28-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its operator keys move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator account moves to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  name: TeaFiPaymaster
  code: bytecode
  code_url: https://etherscan.io/address/0x8a216d289e3b7bda9a72eecf13bd0b75d882955d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key and revoke the old one before an operator's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  has: 5b60006001888888886040516000815260200160405260405161299b9493929190614237565b6020604051602081039080840390855afa158015
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  bytecode: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  has: 5b50509050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16148061256757506125657f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92960001b8261115e565b155b156125795760019750505050506125a3565b
  says: after the recovery, a zero signer or one without the operator role makes validation return failure
  for:
  - evidence-1
  - justification
  - what
- id: op1
  call: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  is: true
  says: 0xcd51… holds the operator role
  for:
  - what
- id: op2
  call: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: true
  says: 0xbf52…, the signer recovered in the August 2025 operation, holds the operator role
  for:
  - evidence-2
  - what
- id: op1code
  code: '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  is: empty
  says: the first operator account has no code
  for:
  - notes
- id: op2code
  code: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: empty
  says: the second operator account has no code
  for:
  - notes
- id: roleadmin
  call: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is managed by the default admin role
  for:
  - action
  - justification
- id: admin
  call: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  is: true
  says: 0x600d… holds the default admin role
  for:
  - action
  - justification
- id: adminlive
  nonce: '0x600d8e467b5df99bc9090edb928eb6cae69f5f82'
  is: 58
  says: the admin account has sent transactions
  for:
  - notes
- id: grant
  selector: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: grantRole(bytes32,address)
  says: grantRole(bytes32,address) is in the code
  for:
  - action
  - justification
- id: revoke
  selector: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: revokeRole(bytes32,address)
  says: revokeRole(bytes32,address) is in the code
  for:
  - action
  - justification
- id: paused
  call: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused
  for:
  - notes
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  is: 34620928945819258
  says: the paymaster has 0.0346 ETH deposited at EntryPoint v0.8
  for:
  - notes
- id: tx1
  tx: '0xab6a22f1416d93bb6003e3c135b235988280b405556abb87e6abdf05065fed98'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps call whose operation uses this paymaster succeeded
  for:
  - evidence-2
- id: name
  bytecode: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  has: 7f54656146695061796d617374657200000000000000000000000000000000000e
  says: the code holds its EIP-712 domain name TeaFiPaymaster
  for:
  - name
- id: no1271
  bytecode: '0x8a216d289e3b7bda9a72eecf13bd0b75d882955d'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x8a216d289e3b7bda9a72eecf13bd0b75d882955d"
  data: "0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000abababababababababababababababababababab"
  from: "0x600d8e467b5df99bc9090edb928eb6cae69f5f82"
  is: "0x"
  says: the admin replaces the signer by a direct call (grantRole), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x8a216d289e3b7bda9a72eecf13bd0b75d882955d"
  data: "0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a216d28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. TeaFiPaymaster 0x8a216d28 (unverified; name from its EIP-712 domain)
    sponsors a user operation only when it carries an ECDSA signature from an operator-role holder, recovered through
    precompile 1 with all gas and no ERC-1271; the default admin 0x600d.. (no code, 58 transactions) can grant and
    revoke the operator role. It is not paused and has an EntryPoint v0.8 deposit: PQ-17 migration notice, INFORMATIONAL.
    Who can withdraw the deposit and the ~2.35 USDC stays open, so whose is empty and it stays a candidate. The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrec and rolecheck bytecode show ECDSA recovery gated on OPERATOR_ROLE; both operators hold it; live admin can grantRole/revokeRole; tx1 logs a successful UserOperationEvent with this paymaster"
  claims: "13a685aa4b7318eab42ff032f1ddd4caa8f49ec28b448ade2da3154b487a6ea6"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validation recovers the signer and refuses it without the operator role (ecrec, rolecheck), two live operators hold it (op1, op2), and the default admin grants and revokes it (roleadmin, admin, grant)"
  claims: "13a685aa4b7318eab42ff032f1ddd4caa8f49ec28b448ade2da3154b487a6ea6"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the signature and requires the operator role; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "8e8a23eb37ed07f00624ef7a8260914aae8dd67f3583360fb655ddf6cb479765"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "b451fe8ebabe6f6126e86563e0d3937e72c94ec0227ec4d789de4b52ad6f7d3a"
related: []
---

## What happens

This paymaster pays gas for a user operation only when it carries an ECDSA signature from an account holding its operator role. An operator whose account moves to real code no longer recovers, so its signatures are refused until the admin grants the role to a new key.

## Evidence

- [Runtime code](https://etherscan.io/address/0x8a216d289e3b7bda9a72eecf13bd0b75d882955d#code): the validation recovers the signer with ECDSA and refuses it unless it holds the operator role.
- [A sponsored operation](https://etherscan.io/tx/0xab6a22f1416d93bb6003e3c135b235988280b405556abb87e6abdf05065fed98) of August 2025 went through the paymaster with an operator's signature.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) requires the caller to be an allowed entry point and the contract not paused. It builds an EIP-712 digest over a type hash (0x5d1d1535…, returned by 0x4c82dcbf) and the paymaster data fields, recovers it with ECDSA tryRecover (precompile 0x01 called with all remaining gas, code at 0x2976), and returns validation failure when the recovered address is zero or does not hold OPERATOR_ROLE (0x97667070…, hasRole read at 0x115e; check at 0x24fe-0x2579). A nonce check follows. OPERATOR_ROLE holders at the block: 0xcd51f772e745ba62fb7a6531984b1c147ee39040 and 0xbf529dd6bf805234954a6fba81f781e90357b819, both plain accounts with no code. The role admin of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE, held by 0x600d8e467b5df99bc9090edb928eb6cae69f5f82, an account with no code that has sent 58 transactions; grantRole and revokeRole are present. The contract is not paused. Its EntryPoint v0.8 deposit is 0.0346 ETH and it holds about 2.35 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the only check after the recovery is hasRole on the recovered address (code 0x24fe-0x2579); neither ERC-1271 magic value (0x1626ba7e, 0x20c13b0b) appears in the code.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas (GAS before STATICCALL at 0x29ab), so the higher recovery price breaks nothing by itself.
- Ruled out: a closed path: paused() is false at the block, and both operator keys hold the role.
- Ruled out: a sender-gas-limits issue: the dossier lists no replay of this paymaster's operations, and none was cited.
- Covered: the admin 0x600d…5f82 replaces the signer by grantRole, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Whose money is at risk is not established from the code: the EntryPoint deposit (0.0346 ETH) and the USDC the paymaster collects look like the operator's own, but the withdraw functions were not read to show who can move them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
