---
id: contract-c6af2903-rotate-signer-before-migrating
format: 2
title: Signed withdrawals stop if signer accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the admin multisig can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6af2903731307c08e2e66939ff760c6b43e2ede#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5c1cbd3c59d55859904765e448b548b2b3d4ced'
value:
  usd: 571
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to new keys and revoke the old ones before any signer's account takes real code.
evidence_level: bytecode
checks:
- id: rolecheck
  bytecode: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  has: 7ff300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339826107d2
  says: right after each ECDSA recovery the code tests the recovered address for membership of role 0xf300098b...
  for:
  - evidence-1
  - justification
  - what
- id: confirmations
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: confirmations()(uint256)
  is: '2'
  says: two signatures are checked per withdrawal
  for:
  - what
- id: selwithdraw
  bytecode: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  has: 63abf0fcc7
  says: the signed ETH withdrawal's selector is in the dispatch table
  for:
  - what
- id: seltoken
  bytecode: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  has: 63d4f420d2
  says: the signed token withdrawal's selector is in the dispatch table
  for:
  - what
- id: no1271
  bytecode: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
  - evidence-1
  - what
- id: members
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xf300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339'
  is: '3'
  says: three addresses hold the signer role
  for:
  - evidence-2
- id: s0
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339'
  - 0
  is: '0x3c8956a28c17a61c0afd9f4faacf75a3ea191432'
  says: first signer
  for:
  - evidence-2
- id: s1
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339'
  - 1
  is: '0x492bdb02a5d14e88cf7d59f81edce6c8dfd258db'
  says: second signer
  for:
  - evidence-2
- id: s2
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339'
  - 2
  is: '0x5f20f10be0527714bf1c4e6ee1b3e43ac204eaa6'
  says: third signer
  for:
  - evidence-2
- id: s0code
  code: '0x3c8956a28c17a61c0afd9f4faacf75a3ea191432'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: s1code
  code: '0x492bdb02a5d14e88cf7d59f81edce6c8dfd258db'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: s2code
  code: '0x5f20f10be0527714bf1c4e6ee1b3e43ac204eaa6'
  is: empty
  says: the third signer has no code
  for:
  - evidence-2
- id: admin
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf300098bcdbdceb616e0a9b22031c5be3dbd72e8e9d9c904f45f2f9141361339'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admincount
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one address holds the default admin role
  for:
  - evidence-2
- id: adminmember
  call: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x8abd886f76d1c1777cb33c38df84581ca896e3ac'
  says: the default admin is the multisig 0x8abd...e3ac
  for:
  - action
  - evidence-2
  - justification
- id: required
  call: '0x8abd886f76d1c1777cb33c38df84581ca896e3ac'
  fn: required()(uint256)
  is: '2'
  says: the multisig needs two confirmations
  for:
  - evidence-2
- id: msigconfirm
  selector: '0x8abd886f76d1c1777cb33c38df84581ca896e3ac'
  fn: confirmTransaction(uint256)
  says: the multisig's owners confirm on chain
  for:
  - evidence-2
- id: grant
  selector: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: grantRole(bytes32,address)
  says: the role's admin can grant the signer role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  selector: '0xc6af2903731307c08e2e66939ff760c6b43e2ede'
  fn: revokeRole(bytes32,address)
  says: the role's admin can revoke the signer role
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6af2903, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified withdrawal contract (read from the bytecode): signed ETH and token withdrawals need
    two ECDSA signatures of signer-role keys, no ERC-1271 path; the 2-of-3 admin multisig can rotate signers with
    grantRole and revokeRole first. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. whose
    stays empty. The refuter agreed. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode loops to confirmations (slot 3, =2), recovers each signature and reverts unless hasRole(0xf300098b, signer); 3 codeless signers; multisig admin can grant/revoke the role."
  claims: "a988fcf38be3cabfc13affbd0c52817a21d11523a731531a01ff0193000b4e7e"
related: []
---

## What happens

Withdrawals here need two signatures, each recovered with ECDSA and required to come from an address holding the signer role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xc6af2903731307c08e2e66939ff760c6b43e2ede#code) checks each recovered signer against the role and asks no signer contract through ERC-1271.
- Three accounts without code hold the signer role; its admin is a [2-of-3 multisig](https://etherscan.io/address/0x8abd886f76d1c1777cb33c38df84581ca896e3ac) that can grant and revoke it.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The signed withdrawals (selectors 0xabf0fcc7 for ETH, 0xd4f420d2 for a token) check that withdrawals are enabled, that the burn id is not yet processed and that the deadline has not passed, then loop i from 0 to confirmations (slot 3, 2 at the block): each signature is recovered with ECDSA over an eth_sign hash (the call to the precompile forwards all remaining gas), and the recovered address is passed with role 0xf300098b... to the AccessControl membership test; a non-member reverts. The role's admin is DEFAULT_ADMIN_ROLE, held only by the MultiSigWallet 0x8abd...e3ac (2 of 3 owners, on-chain confirmations), which can grantRole/revokeRole and setConfirmations. The owner EOA 0xf5c1...4ced can only toggle the deposit and withdraw flags and transfer ownership. Selfdestruct requires a zero balance, so ETH leaves only through the signed withdrawals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (DUP6 GAS STATICCALL).
- Ruled out: a rechecked signature: the signature is checked in the same call that pays, has a deadline, and the withdrawer has not acted on it before; this is a notice, not a rated finding.
- Ruled out: a direct path for signers: no function lets a signer release funds without signatures.
- Ruled out: the key state: the three role members have no code and the withdraw flag is on at the block.
- Ruled out: activity: no call in the 90 days to the block; its latest known signed withdrawal is tx 0xa32f8dcc99b857a810754d5ede53bf533c7e111b97ab92a6276bd37ed9166bf8 at block 13,762,891. Not shown as dormant: no state read covers the span.
- Ruled out: whose: the held ETH came in by plain transfers from several accounts; whether it is owed to users or is the operator's liquidity is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
