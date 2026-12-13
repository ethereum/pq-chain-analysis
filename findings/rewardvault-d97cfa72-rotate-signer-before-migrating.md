---
id: rewardvault-d97cfa72-rotate-signer-before-migrating
format: 2
title: Reward vault payouts stop if a reward signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if a beneficiary key moves its account to real code, and the admin can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  name: RewardVault
  code: verified
  code_url: https://etherscan.io/address/0xbbae9cc87ae22e88b657dce2fc526885c1807599#code
  proxy_of: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the beneficiary role to a new key and revoke the old one before that signer's account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: contracts/vaults/RewardVault.sol
  lines:
  - 81
  - 85
  has: IMintable(tokenAddress).mint(user, amount);
  says: a claim mints the reward token to the owner or the claimer who sends it
  for:
  - what
- id: ecdsa
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: contracts/vaults/RewardVault.sol
  line: 98
  has: return ECDSA.recover(ethSignedMessageHash, signature);
  says: the claim's signer is recovered from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: beneficiary
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: contracts/vaults/RewardVault.sol
  line: 116
  has: if (!hasRole(Roles.BENEFICIARY_ROLE, signer)) revert ProtocolErrors.InvalidSignature();
  says: the recovered address must hold the beneficiary role
  for:
  - evidence-1
  - what
- id: token
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: tokenAddress()(address)
  is: '0xB8F7709ef495a459e69BC7bCbABAadB80462f2A6'
  says: the reward token the vault mints is CNC
  for:
  - what
- id: governor
  call: '0xb8f7709ef495a459e69bc7bcbabaadb80462f2a6'
  fn: governors(address)(bool)
  args:
  - '0xd97cfa7251f1b611d16638038071d35e3549521c'
  is: true
  says: the vault is a governor of the token, so its mint is allowed
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address when the recovered account has real code
  for:
  - justification
  - what
- id: zero
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that yields no address is read as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: that invalid signature makes the recovery revert
  for:
  - what
- id: grant
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: an account holding the role's admin role can grant it to a new address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the same admin can revoke a key
  for:
  - action
  - evidence-3
- id: roleadmin
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the beneficiary role
  for:
  - action
  - evidence-3
  - what
- id: admin-has
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0FfEcac9A8ecbF16DAcE985129d1d6A493C86AbC'
  is: true
  says: 0x0ffe…86abc holds the admin role at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x0ffecac9a8ecbf16dace985129d1d6a493c86abc'
  is: empty
  says: the admin is a plain account, not a contract, so it can send the grant
  for:
  - action
  - evidence-3
- id: admin-nonce
  nonce: '0x0ffecac9a8ecbf16dace985129d1d6a493c86abc'
  is: 33
  says: the admin account has sent 33 transactions by the block, so it is not a dead key
  for:
  - evidence-3
- id: signer-a
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x6a8491c4601eeeb5ee5a75347e03acace38da797'
  is: true
  says: 0x6a84…a797 holds the beneficiary role at the block
  for:
  - notes
- id: signer-b
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x664976bb62d7e1c314c61a7cdca02d78e2645b0d'
  is: true
  says: 0x6649…45b0d holds the beneficiary role at the block
  for:
  - evidence-2
- id: signer-c
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x0FfEcac9A8ecbF16DAcE985129d1d6A493C86AbC'
  is: true
  says: the admin account also holds the beneficiary role
  for:
  - notes
- id: signer-code-a
  code: '0x6a8491c4601eeeb5ee5a75347e03acace38da797'
  is: empty
  says: 0x6a84…a797 is a plain account at the block
  for:
  - notes
- id: signer-code-b
  code: '0x664976bb62d7e1c314c61a7cdca02d78e2645b0d'
  is: empty
  says: 0x6649…45b0d is a plain account at the block
  for:
  - notes
- id: claim-signer
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: getSigner(address,address,uint256,uint256,bytes)(address)
  args:
  - '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  - '0x0000000000000000000000000000000000000000'
  - 1191000000000000000000
  - 19
  - '0x8da7acf07497c78b1096cc20aaff05e146e5d7c315c08bdd5f1466ee338178fe7ef28bb3eafa8b7c439ff9055b8ae39bb51680a87ec6eeed8883954ca4bf8e261b'
  is: '0x664976bb62d7e1c314c61a7cdca02d78e2645b0d'
  says: the signature of a real claim recovers to 0x6649…45b0d
  for:
  - evidence-2
- id: claim-tx
  tx: '0x9fd74594abc65a0c9dabc7f684236c807d40ec52c2c4edefd40cbc08fdf55942'
  to: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  ok: true
  says: a claim was sent to the vault and paid
  for:
  - evidence-2
- id: claim-used
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: claimedIndexes(address,uint256)(bool)
  args:
  - '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  - 19
  is: true
  says: the vault recorded that claim for its owner at index 19
  for:
  - evidence-2
- id: paused
  call: '0xd97cfa7251f1b611d16638038071d35e3549521c'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: cap
  call: '0xb8f7709ef495a459e69bc7bcbabaadb80462f2a6'
  fn: maxSupply()(uint256)
  is: 10000000000000000000000000000
  says: the reward token's supply cap is 10 billion CNC
  for:
  - notes
- id: supply
  call: '0xb8f7709ef495a459e69bc7bcbabaadb80462f2a6'
  fn: totalSupply()(uint256)
  is: 162670614819634703190876411
  says: the token's supply at the block is 162.67 million CNC, far below the cap
  for:
  - notes
- id: held
  call: '0xb8f7709ef495a459e69bc7bcbabaadb80462f2a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd97cfa7251f1b611d16638038071d35e3549521c'
  is: 0
  says: the vault holds no CNC; a claim mints new tokens
  for:
  - notes
- id: caller
  source: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  file: contracts/vaults/RewardVault.sol
  lines:
  - 110
  - 112
  has: if (msg.sender != owner && msg.sender != claimer) {
  says: only the claim's owner or claimer may send a claim
  for:
  - notes
- id: erc1271
  selector: '0xbbae9cc87ae22e88b657dce2fc526885c1807599'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code that runs has no ERC-1271 check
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
- who: r-d97cfa72b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The RewardVault proxy 0xd97cfa72 runs 0xbbae9cc8''s code: claimRewards recovers the claim''s
    signer with ECDSA (no ERC-1271 path) and requires it to hold BENEFICIARY_ROLE, which grantRole and revokeRole
    (open to DEFAULT_ADMIN_ROLE, 0x0ffecac9, an EOA with nonce 33) administer, so the role moves to a new key before
    a beneficiary''s account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Live: the
    vault is not paused and a real claim (0x9fd74594, block 26,343,771) recovered 0x664976bb, a plain account holding
    the role; one of three beneficiaries. The signature is checked in the call that uses it, so PQ-17, not PQ-15.
    Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards recovers the signer with ECDSA and requires it to hold BENEFICIARY_ROLE, which DEFAULT_ADMIN_ROLE can grant; no ERC-1271 path exists and a real claim recovers a role-holding account at the block."
  claims: "7baab65c3373e4cc854cb52f4ad01683219e851154710309af0c716cb0d66f43"
related: []
---

## What happens

The vault mints CNC rewards for a claim when the claim's signature recovers to an account holding the beneficiary role. A signer whose account takes real code stops recovering, so a claim it signed reverts. The admin can grant the role to a new key first.

## Evidence

- [Source](https://etherscan.io/address/0xbbae9cc87ae22e88b657dce2fc526885c1807599#code): the claim's signer is recovered with ECDSA (line 98) and must hold the beneficiary role (line 116).
- [A paid claim](https://etherscan.io/tx/0x9fd74594abc65a0c9dabc7f684236c807d40ec52c2c4edefd40cbc08fdf55942) recovers to 0x6649…45b0d, an account that holds the beneficiary role at the block.
- The admin role can grant or revoke the beneficiary role; [0x0ffe…86abc](https://etherscan.io/address/0x0ffecac9a8ecbf16dace985129d1d6a493c86abc) holds it and can install a new key.

## Reviewer notes

### Mechanism

claimRewards (RewardVault.sol 68-88) must be sent by the claim's owner or claimer; _validateClaimRequest (101-119) rejects a signature already used, then getSigner (90-99) hashes (owner, claimer, amount, index) under the Ethereum Signed Message prefix and calls ECDSA.recover. The recovered address must hold BENEFICIARY_ROLE (line 116) or the call reverts; the reward is then minted to the owner or the claimer who sent it (81-85). grantRole and revokeRole (AccessControlUpgradeable 143, 158) are open to the role's admin, which initialize set to DEFAULT_ADMIN_ROLE (RewardVault.sol 40). At the block 0x0ffecac9a8ecbf16dace985129d1d6a493c86abc holds DEFAULT_ADMIN_ROLE and is an EOA with 33 transactions; three EOAs hold BENEFICIARY_ROLE: 0x6a8491c4601eeeb5ee5a75347e03acace38da797, 0x664976bb62d7e1c314c61a7cdca02d78e2645b0d and the admin itself. The claim tx 0x9fd74594abc65a0c9dabc7f684236c807d40ec52c2c4edefd40cbc08fdf55942 (block 26,343,771) recovers to 0x6649…45b0d, and the vault records it at index 19 for its owner 0x2b97…f54d. Not paused at the block; the reward token is CNC (0xB8F7709ef495a459e69BC7bCbABAadB80462f2A6), of which the vault is a governor; the token's 1e28 cap is far above its 1.6267e26 supply. The vault is an ERC-1967 proxy (170 bytes) on implementation 0xbbae9cc87ae22e88b657dce2fc526885c1807599; it holds no CNC. The row this card replaces rated it LOW; a holder that moves its own account is a migration notice, always INFORMATIONAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path for a signer with code: the only recovery is ECDSA.recover (line 98), and the implementation's runtime code has no isValidSignature selector.
- Ruled out: no direct call pays a claim: claimRewards always checks the signature, and only the claim's owner or claimer may send it (lines 110-116).
- Ruled out: not a signature re-checked after others relied on it: the claim's signature is checked in the call that redeems it, and the claimer hands nothing over against it first, so the signer has nothing to take back.
- Ruled out: the signed path is not closed: the vault is not paused, the reward token is set, the vault is one of its governors, and the supply is far below the cap.
- Ruled out: no fixed gas amount: the recovery forwards all gas, so the extra recovery gas does not fail here; no replay of this vault is on record, and a separate row of this address covers a sender's gas limit.
- Ruled out: none of the three signers has code at the block, so none is blocked today, and an EIP-7702 delegation would keep recovering under the change.
- Ruled out: this address is not an unused implementation: it is the proxy that holds the state and to which the paid claim was sent; 0xbbae…7599 is its implementation and holds no state of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
