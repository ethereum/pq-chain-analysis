---
id: contract-4c385a9d-rotate-signer-before-migrating
format: 2
title: Vault factory's approval signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Vault creation stops if the approval signer moves to real code; the admin can replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32#code
  proxy_of: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the vault-approval signer with the admin's signer setter before that signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: 8a546001600160a01b0383811691161415
  says: the recovered address is compared with an address loaded from storage, and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: window
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: '610258'
  says: the deadline is limited to 600 seconds ahead
  for:
  - what
- id: deployer-role
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: 5f7fab42877517e239cbf3ca5eeeda242074948326f191bbabcc3ca5413f5be03e93611b4481611ed956
  says: the vault-creating function first checks the caller holds the deployer role
  for:
  - what
  - whose
- id: role-admin
  call: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xab42877517e239cbf3ca5eeeda242074948326f191bbabcc3ca5413f5be03e93'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the deployer role
  for:
  - whose
- id: signer-slot
  storage: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  slot: '0x1e516e8fbbff609ba5df86c1fac6652c039788ba6fdee839203d9cd70e32630e'
  is: '0x0000000000000000000000002ebab933ee18e088a879fdb535f8e61a85f0d6f5'
  says: the signer the verifier compares with is set
  for:
  - evidence-1
  - what
- id: signer-call
  call: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  data: '0x718de747'
  is: '0x0000000000000000000000002ebab933ee18e088a879fdb535f8e61a85f0d6f5'
  says: the factory reports the same stored signer
  for:
  - evidence-2
- id: signer-eoa
  code: '0x2ebab933ee18e088a879fdb535f8e61a85f0d6f5'
  is: empty
  says: the signer's account has no code today
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: 80546001600160a01b03808616
  says: the setter overwrites the stored signer with its argument
  for:
  - action
  - evidence-2
  - justification
- id: setter-role
  bytecode: '0x48b5320bd54fcce987d7d1949de531ec98721286'
  has: 5b5f6109df81611ed9565b6109e98230611ee656
  says: selector 0x0da2ecb7 checks the default admin role, then stores the new signer
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf583ac462630cae386aab3d7b498b88d4dc15b7d'
  is: 'true'
  says: 0xf583ac46 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  nonce: '0xf583ac462630cae386aab3d7b498b88d4dc15b7d'
  min: 203
  says: the admin is an account that sends transactions
  for:
  - justification
- id: factory-nonce
  nonce: '0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32'
  is: 2
  says: the factory has created one contract, its beacon
  for:
  - what
- id: next-vault
  code: '0xe1a8044c61a000282a384685d4812083a05cffc6'
  is: empty
  says: the address of the factory's next creation holds no code, so no vault exists yet
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-4c385a9d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; vault factory creates a vault only with an ECDSA approval from the
    stored signer; the live admin can replace it (0x0da2ecb7). Live but unused (no vault yet). Bytecode, candidate.
    Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: vault creation needs ECDSA approval from stored signer, admin setter 0x0da2ecb7; live but unused; candidate"
  claims: "cf4f028e5a732a1226968998cf868b42dae88ca192a2e698d881264f5d39478c"
related: []
---

## What happens

This factory creates vaults only when an account with the deployer role calls it with an ECDSA approval from a stored signer, valid for at most ten minutes. If that signer's account takes real code, approvals stop verifying; an EIP-7702 delegation keeps working. No vault has been created yet.

## Evidence

- The [factory's code](https://etherscan.io/address/0x48b5320bd54fcce987d7d1949de531ec98721286#code) recovers the approval with ECDSA and compares it with the stored signer before it deploys a vault.
- The [proxy](https://etherscan.io/address/0x4c385a9d049df669aef0ebfa0abb5f5ce08e6e32#readProxyContract) stores signer 0x2ebab933…d6f5, an account without code, which the admin can replace.

## Reviewer notes

### Mechanism

Selector 0xfb022e3f first requires the caller to hold the role 0xab42…3e93 (VAULT_DEPLOYER), checks an amount against a cap and that adminVault, recoveryToken and recoverySigner are set, then calls an internal verifier on an ERC-7201 style storage struct based at keccak slot 0x1e516e…630e. The verifier requires the stored signer (struct slot 0) to be set, the nonce in the struct's mapping at slot +2 to match, and the deadline to be in the future and at most 600 seconds ahead; it builds an EIP-712 digest, recovers with OpenZeppelin tryRecover (STATICCALL to precompile 1 with all gas, high-s rejected), requires the recovered address to equal the stored signer, increments the nonce, and then CREATEs a beacon proxy vault. Selector 0x0da2ecb7(address), guarded by DEFAULT_ADMIN_ROLE, writes the new signer into struct slot 0 and this contract's address into slot +1. The stored signer at the block is 0x2ebab933ee18e088a879fdb535f8e61a85f0d6f5, an account with no code and nonce 0. DEFAULT_ADMIN_ROLE is held by 0xf583ac462630cae386aab3d7b498b88d4dc15b7d, an EOA with nonce 203, which was granted it at initialization and is also the admin of the deployer role. The factory's nonce is 2: its only CREATE so far made the beacon, so no vault exists yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no 0x1626ba7e selector and the verifier uses only tryRecover.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile forwards GAS, so the higher price under EIP-8151 does not break it with nobody acting.
- Ruled out: an unused implementation: the row's address is the initialized ERC-1967 proxy (signer, roles, beacon set), not the implementation 0x48b5320b.
- Ruled out: the separate recoverySigner (slot 0x0b, 0x2d574016e67b6bb788375c6a517b921ee42dd91b) is not checked by this factory's signed path; it is presumably handed to the vaults it creates, whose code is another contract and not reviewed here.

### Questions

- Which account holds the deployer role (0xab42…3e93) at the block? The admin, the two recorders and both signers do not; the admin can grant it.
- Which role authorises upgradeToAndCall on the implementation? The implementation source is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
