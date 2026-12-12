---
id: optimexallocator-ae316903-signed-shortcut-lost
format: 2
title: Optimex allocator's signed path stops for role holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed allocations stop for a role holder whose account takes real code; an EIP-7702 delegation still
  signs.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  name: OptimexAllocator
  project: optimex
  code: verified
  code_url: https://etherscan.io/address/0xae3169038a050f0b80523b62f4b99cf74410f007#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a role holder's account takes real code, have it call borrow directly, or grant the role to another
  key.
evidence_level: source
checks:
- id: recover
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: signer = digestHash.recover(signature);
  says: borrowWithSig recovers the signer of the allocation with OpenZeppelin ECDSA
  line: 143
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: require(_getProtocol().hasRole(_VAULT_ALLOCATOR, signer), ErrorLib.Unauthorized(signer));
  says: the recovered signer must hold the protocol's MORPHO_VAULT_ALLOCATOR role
  line: 117
  for:
  - evidence-1
  - justification
  - what
- id: role-const
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: keccak256("MORPHO_VAULT_ALLOCATOR")
  says: the role checked is MORPHO_VAULT_ALLOCATOR
  lines:
  - 24
  - 25
  for:
  - evidence-1
  - what
- id: signed-open
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: Caller may be any address as long as a valid `authSig` is provided
  says: 'borrowWithSig has no check on its caller: any account may submit the signature'
  lines:
  - 95
  - 106
  for:
  - what
- id: direct
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: require(_getProtocol().hasRole(_VAULT_ALLOCATOR, sender), ErrorLib.Unauthorized(sender));
  says: borrow runs the same _borrow for a caller holding the role, with no signature
  lines:
  - 73
  - 78
  for:
  - action
  - evidence-1
  - justification
  - what
- id: body
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: '(bool success, bytes memory returnData) = to.call{value: call.value}(call.data);'
  says: _borrow reallocates the vault and then makes the requested call
  lines:
  - 124
  - 134
  for:
  - evidence-1
  - what
- id: team
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: contracts/utils/OptimexAllocator.sol
  has: ' * @author Optimex Protocol'
  says: the verified source names Optimex Protocol as its author
  line: 19
  for:
  - project
- id: zero
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: if (signer == address(0)) {
  says: OpenZeppelin's ECDSA treats a zero recovery as an invalid signature
  lines:
  - 148
  - 151
  for:
  - justification
  - what
- id: zero-revert
  source: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature()
  lines:
  - 172
  - 173
  for:
  - justification
  - what
- id: sim-zero
  call: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  data: '0xc019ff46000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xf645eedf'
  says: borrowWithSig with a signature that recovers zero reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: sim-direct-other
  call: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  data: '0x57303928000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x8e4a23d60000000000000000000000003333333333333333333333333333333333333333'
  says: borrow from an account without the role reverts with Unauthorized
  for:
  - notes
- id: no-1271
  bytecode: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  for:
  - what
- id: gas
  bytecode: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  has: 82805260015afa
  says: the call to precompile 0x01 is given all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: vault
  call: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  fn: vault()(address)
  is: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  says: the allocator's vault is 0x7286...f01f
  for:
  - what
- id: vault-name
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  fn: name()(string)
  is: Optimex USDC
  says: the vault is named Optimex USDC
  for:
  - what
- id: vault-asset
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: vault-assets
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  fn: totalAssets()(uint256)
  is: 255001071
  says: the vault reports 255,001,071 units (about 255 USDC) of assets
  for:
  - notes
- id: not-alloc
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  fn: isAllocator(address)(bool)
  args:
  - '0xae3169038a050f0b80523b62f4b99cf74410f007'
  is: false
  says: the vault does not list this contract as an allocator
  for:
  - evidence-2
  - what
- id: sim-not-alloc
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  data: '0x7299aa3100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  reverts_with: '0xf7137c0f'
  says: a reallocate call from this contract to the vault reverts with NotAllocatorRole()
  for:
  - what
- id: vault-owner
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  fn: owner()(address)
  is: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  says: the vault's owner is the Safe 0xd6d1...5eb3
  for:
  - evidence-2
  - what
- id: sim-open
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  data: '0xb192a84a000000000000000000000000ae3169038a050f0b80523b62f4b99cf74410f0070000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  is: 0x
  says: setIsAllocator(this contract, true) from the vault's owner succeeds at the block
  for:
  - evidence-2
  - what
- id: sim-open-other
  call: '0x7286193fe6077bfd9bd69715c832eb48c55df01f'
  data: '0xb192a84a000000000000000000000000ae3169038a050f0b80523b62f4b99cf74410f0070000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'
  says: setIsAllocator from another account reverts with OwnableUnauthorizedAccount
  for:
  - what
- id: o-thr
  call: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  fn: getThreshold()(uint256)
  is: 2
  says: the vault owner Safe needs 2 signatures
  for:
  - evidence-2
  - what
- id: o-owners
  call: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  fn: getOwners()(address[])
  is:
  - '0x8a80ee3234ff0ba250b67398b994cd6c08da9c0e'
  - '0x4eff1ff2c28312fc74d5ec88eda3e2df14f2be59'
  - '0x92445e716cc82456a9f4b2be9f233fce490ca2d5'
  says: the vault owner Safe has these 3 owners
  for:
  - evidence-2
  - what
- id: o-nonce-before
  call: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  fn: nonce()(uint256)
  is: 87
  at: 24218752
  says: the vault owner Safe had executed 87 transactions at block 24,218,752
  for:
  - evidence-2
- id: o-nonce-at
  call: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  fn: nonce()(uint256)
  is: 88
  at: 24218753
  says: its 88th transaction is at block 24,218,753
  for:
  - evidence-2
- id: o-nonce-now
  call: '0xd6d14e60c0dafcb3b77b296fe718623ec84e5eb3'
  fn: nonce()(uint256)
  is: 88
  says: 'still 88 at the block: no Safe transaction since block 24,218,753'
  for:
  - evidence-2
- id: own1-eoa
  code: '0x8a80ee3234ff0ba250b67398b994cd6c08da9c0e'
  is: empty
  says: Safe owner 0x8a80...9c0e is a plain key
  for:
  - what
- id: own2-eoa
  code: '0x4eff1ff2c28312fc74d5ec88eda3e2df14f2be59'
  is: empty
  says: Safe owner 0x4eff...be59 is a plain key
  for:
  - what
- id: own1-then
  nonce: '0x8a80ee3234ff0ba250b67398b994cd6c08da9c0e'
  is: 130
  at: 26000000
  says: owner 0x8a80...9c0e had sent 130 transactions at block 26,000,000
  for:
  - what
- id: own1-now
  nonce: '0x8a80ee3234ff0ba250b67398b994cd6c08da9c0e'
  is: 135
  says: 'and 135 at the block: it sent transactions after block 26,000,000'
  for:
  - what
- id: own2-then
  nonce: '0x4eff1ff2c28312fc74d5ec88eda3e2df14f2be59'
  is: 206
  at: 26000000
  says: owner 0x4eff...be59 had sent 206 transactions at block 26,000,000
  for:
  - what
- id: own2-now
  nonce: '0x4eff1ff2c28312fc74d5ec88eda3e2df14f2be59'
  is: 231
  says: 'and 231 at the block: it sent transactions after block 26,000,000'
  for:
  - what
- id: protocol
  call: '0xae3169038a050f0b80523b62f4b99cf74410f007'
  fn: getProtocol()(address)
  is: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  says: the allocator reads roles from OptimexProtocol 0xe7f5...57c6
  for:
  - what
- id: proto-acl
  source: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  file: contracts/asset-chain/OptimexProtocol.sol
  has: contract OptimexProtocol is AccessControlDefaultAdminRules, OptimexDomain {
  says: the protocol's roles are OpenZeppelin AccessControl roles with one default admin
  line: 10
  for:
  - action
- id: role-admin
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x759a41ca019a8d9c1253d0dd8ca0f84e5dbcbae70ea306309cdcbfc69b3bf79e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the allocator role is administered by the default admin role
  for:
  - action
- id: proto-owner
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: owner()(address)
  is: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  says: the protocol's default admin is the Safe 0xb223...f9e2
  for:
  - action
- id: po-thr
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: getThreshold()(uint256)
  is: 2
  says: the protocol admin Safe needs 2 signatures
  for:
  - action
- id: po-owners
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: getOwners()(address[])
  is:
  - '0xc0d58549e974e1f7b0f9e77217b4b7601a64f976'
  - '0xca3d41e1e8436fb111cc10c02fd03e876aee07a2'
  - '0xccd27b3c1dcf857bf52095c974b188b04865b973'
  says: the protocol admin Safe has these 3 owners
  for:
  - action
- id: sim-grant
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  data: '0x2f2ff15d759a41ca019a8d9c1253d0dd8ca0f84e5dbcbae70ea306309cdcbfc69b3bf79e0000000000000000000000004444444444444444444444444444444444444444'
  from: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  is: 0x
  says: grantRole of the allocator role from the protocol admin Safe succeeds at the block
  for:
  - action
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae3169038a050f0b80523b62f4b99cf74410f007'
  is: 0
  says: the allocator holds no ETH
  for:
  - notes
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae3169038a050f0b80523b62f4b99cf74410f007'
  is: 0
  says: the allocator holds no USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ae316903, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OptimexAllocator: borrowWithSig accepts an ECDSA signature from any MORPHO_VAULT_ALLOCATOR role
    holder, and the same holder can call borrow directly (same _borrow), so a holder with code loses only the signed
    shortcut. Moved from PQ-17 to PQ-19 under ''Choosing between patterns'' step 3. Dormant: the Optimex USDC vault
    does not list this contract as an allocator; its owner, a 2-of-3 Safe (threshold and owner count checked), can
    add it. INFORMATIONAL, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only borrowWithSig beside direct borrow, a dormant path the vault owner can reopen, and no duplicate finding."
  claims: "6803d80147c4f6a89f6526397ca61183a0c5a7a11595615d8f1c10c48014a2f6"
related: []
---

## What happens

This allocator moves an Optimex vault's USDC between Morpho markets for allocator-role holders, by direct call or ECDSA signature. It is dormant: the vault does not list it; the vault's owner Safe can add it. A holder whose account takes real code keeps only the direct call.

## Evidence

- [borrowWithSig](https://etherscan.io/address/0xae3169038a050f0b80523b62f4b99cf74410f007#code) recovers the signer with ECDSA and requires the allocator role; borrow does the same for a role holder calling directly.
- [The vault](https://etherscan.io/address/0x7286193fe6077bfd9bd69715c832eb48c55df01f) does not list this allocator; its owner, a 2-of-3 Safe last used at block 24,218,753, can add it.

## Reviewer notes

### Mechanism

borrowWithSig (lines 101-122) is open to any caller: it hashes the allocations, the call, the caller, the caller's nonce and a deadline into an EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (line 143) and requires that signer to hold MORPHO_VAULT_ALLOCATOR on OptimexProtocol 0xe7f5...57c6 (line 117). Then _borrow (lines 124-135) calls vault.reallocate and makes the requested call. borrow (lines 73-78) runs the same _borrow for a caller holding the role, with no signature. Under EIP-8151 a signer with real code recovers zero, and OpenZeppelin reverts with ECDSAInvalidSignature() (simulated at the block); there is no ERC-1271 path. The role is administered by the protocol's default admin, a 2-of-3 Safe 0xb223...f9e2, which can grant it to another key (simulated). At the block the path is dormant: the vault, Optimex USDC 0x7286...f01f with about 255 USDC of assets, does not list this contract as an allocator, so reallocate from it reverts with NotAllocatorRole(). The vault's owner, a 2-of-3 Safe 0xd6d1...5eb3, can add it with setIsAllocator (simulated); its last Safe transaction is at block 24,218,753, and two of its owners are plain keys that sent transactions after block 26,000,000. The allocator holds no ETH or USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a stored-key notice: a role holder does the same allocation and call through borrow by direct call, which needs no signature.
- Ruled out: a signature another party relies on later: the signature is checked in the same call that uses it.
- Ruled out: a break with nobody migrating: the call to the recovery precompile forwards all remaining gas.
- Ruled out: a path closed for good: the vault's owner Safe can list this contract as an allocator, simulated at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
