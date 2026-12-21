---
id: contract-f4e593de-rotate-signer-before-migrating
format: 2
title: MU Black Shard vouchers stop working if a minter key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: the known minter keys are revoked; a future minter key fails only once its account takes
  real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  label: 'MU Black Shard: MUBS Token'
  code: bytecode
  code_url: https://etherscan.io/address/0xf4e593de384280adf970bd8957edca0e95a2ebe4#code
  copies: 1
value:
  usd: 411
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Grant the minter role only to a key whose account stays without real code, and replace that key before its
  account moves.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 7f3195c024b2ddd6d9b8f6c836aa52f67fe69376c8903d009b80229b3ce4425f51
  says: the recovered signer is looked up in the minter role's member mapping (keccak of MINTER_ROLE and slot 6)
  for:
  - evidence-1
  - justification
  - what
- id: err
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 566f7563686572207369676e656420627920616e20756e617574686f72697a65
  says: a signer without the role reverts with 'Voucher signed by an unauthorized wallet'
  for:
  - evidence-1
- id: mint
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 610d088383611705
  says: the paid mint first runs the voucher check that recovers the signer
  for:
  - what
- id: redeem
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 610abf8282611489
  says: the buy-back first runs the voucher check that recovers the signer
  for:
  - what
- id: redeempay
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 496e73756666696369656e7420636f6e74726163742062616c616e6365
  says: the buy-back pays from the contract's balance ('Insufficient contract balance')
  for:
  - what
- id: no1271
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271old
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: withdraw
  bytecode: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  has: 60006108df81336112e4
  says: withdraw checks the default admin role (0) of the caller before paying out
  for:
  - whose
- id: m1
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6e96a9afb44528e27b58eb169e98c56a77ef9ac0'
  is: false
  says: the key that signed the 2022 vouchers no longer holds the minter role
  for:
  - evidence-2
  - justification
  - what
- id: m2
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xdcfd11f11925976590aaf4a74b22be20b33bf901'
  is: false
  says: the second known minter no longer holds the role
  for:
  - justification
  - what
- id: m3
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1afd161349587769e746fca6c2788cd3fd83fc9c'
  is: false
  says: the third known minter no longer holds the role
  for:
  - justification
  - what
- id: sale
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6e96a9afb44528e27b58eb169e98c56a77ef9ac0'
  is: true
  at: 15045361
  says: 0x6e96...9ac0 held the minter role at the block of the last recovered sale voucher in 2022
  for:
  - evidence-2
- id: roleadmin
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role grants and revokes the minter role
  for:
  - action
  - what
- id: adm1
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe04762aad452f52b26d8c5a777a41d4be9d3bcee'
  is: true
  says: a Safe proxy holds the default admin role
  for:
  - action
  - what
  - whose
- id: adm2
  call: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc4c313291e03aed45259397ebc55a158bd2820a0'
  is: true
  says: a second account holds the default admin role
  for:
  - action
  - what
  - whose
- id: adm2live
  nonce: '0xc4c313291e03aed45259397ebc55a158bd2820a0'
  min: 732
  says: that admin account has sent hundreds of transactions
  for:
  - action
- id: revoketx
  tx: '0x4c3a197688bb04606694da0dacd25c47bd9394ea11678e52170b51ad846e4969'
  to: '0xe04762aad452f52b26d8c5a777a41d4be9d3bcee'
  ok: true
  says: the 2023 revocation, sent through the admin Safe, succeeded
  for:
  - evidence-2
- id: revokelog
  logs: '0xf4e593de384280adf970bd8957edca0e95a2ebe4'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 16777039
  to: 16777039
  has: 6e96a9afb44528e27b58eb169e98c56a77ef9ac0
  says: in block 16,777,039 the minter role was revoked from 0x6e96...9ac0
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4e593de, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT voucher contract: mint and buy-back vouchers need an ECDSA signer holding the
    minter role; all known minters are revoked, and two live default admins (a Safe and an EOA) can grant it again.
    Dormant PQ-17 notice, INFORMATIONAL (re-rated from LOW), candidate; funds the operator''s. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers voucher signers by ECDSA and checks the minter-role mapping with no ERC-1271; hasRole shows the 3 known minters revoked and 2 live default admins; name() is MU Black Shard"
  claims: "56da04b71e5c7af9a762efc2d03885b913c16519f027f6d9bf57669e4e7b82b7"
related: []
---

## What happens

MU Black Shard mints NFTs, and buys returned ones back, on vouchers that a minter-role key signs with ECDSA. The known minter keys are revoked; the admins can grant the role again. A minter whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf4e593de384280adf970bd8957edca0e95a2ebe4#code) recovers each voucher's signer with ECDSA and rejects it unless that signer holds the minter role.
- A [2023 transaction](https://etherscan.io/tx/0x4c3a197688bb04606694da0dacd25c47bd9394ea11678e52170b51ad846e4969) from the admin Safe revoked the minter role from the key that signed the 2022 sale vouchers.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. The paid mint (selector 0xa5c459fa) and the buy-back (0x684ebb1d) each hash an EIP-712 voucher, recover its signer with OpenZeppelin ECDSA (static call to precompile 1 with all remaining gas), and require that signer's entry in the minter-role member mapping (AccessControl roles at slot 6; member slot base 0x3195c0...5f51), else revert 'Voucher signed by an unauthorized wallet'. They also require the voucher's block to be at most 40 blocks old and its wallet to be the caller. The mint then requires msg.value >= price and mints; the buy-back takes the listed tokens from the caller and pays the voucher's price from the contract's balance. The minter role's admin is the default admin role (getRoleAdmin). The constructor granted the minter role to 0x6e96...9ac0, which signed the 2022 sale vouchers; it was revoked in 2023 with 0x1afd...fc9c, and 0xdcfd...f901 revoked its own. The default admin role is held by a Safe proxy (0xe047...bcee) and an active key (0xc4c3...20a0); both can grant the minter role again. withdraw (0x2e1a7d4d) checks the default admin role before paying out the contract's ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: neither the selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: A signature held by another party and checked later: vouchers expire 40 blocks after the block they name, and the last sale vouchers were used in 2022, so none is outstanding.
- Ruled out: A fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: Path closed for good: no known key holds the minter role, but two live default admins can grant it again, so the path is dormant, not closed.

### Questions

- Does any address other than 0x6e96a9afb44528e27b58eb169e98c56a77ef9ac0, 0xdcfd11f11925976590aaf4a74b22be20b33bf901 and 0x1afd161349587769e746fca6c2788cd3fd83fc9c hold the minter role (0x9f2df0fe...56a6) at block 26,438,999? An explorer's RoleGranted logs for this contract list only those three grants, all revoked since; the full range of logs could not be read through the gateway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
