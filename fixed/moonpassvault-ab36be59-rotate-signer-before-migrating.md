---
id: moonpassvault-ab36be59-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if its trustee signers move to real code
status: candidate
severity: INFORMATIONAL
justification: "Withdrawals stop if the trustee key moves to real code; a live Safe can grant the role to another key first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  name: MoonpassVault
  project: moonpass
  code: verified
  code_url: https://etherscan.io/address/0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda#code
  proxy_of: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
value:
  usd: 225
  basis: held
activity: {}
impact: liveness
action: "Have the Safe 0xf6a5689f grant the trustee role to another key on 0x40ac6207 before 0x4d774f9a takes real code."
evidence_level: source
checks:
- id: project
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/finance/MoonpassVault.sol
  line: 6
  has: Access https://moonpass.io to learn more.
  says: the verified source names Moonpass as its platform
  for:
  - project
  - what
- id: recover
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/MoonpassContract.sol
  line: 51
  has: return _hashTypedDataV4(keccak256(data)).recover(signature.v, signature.r, signature.s);
  says: the signer is recovered from the typed-data digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no code check
  for:
  - what
- id: wd-role
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/finance/MoonpassVault.sol
  line: 110
  has: _checkRole(MoonpassRoles.VAULT_TRUSTEE_ROLE, _signerFrom(data, signature));
  says: withdraw requires the recovered signer to hold the vault-trustee role
  for:
  - evidence-1
  - justification
  - what
- id: wd-pay
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/finance/MoonpassVault.sol
  line: 112
  has: _withdraw(Token.wrap(request.token), request.to, request.amount);
  says: after the check, withdraw sends the requested token or ETH to the requested address
  for:
  - what
- id: hasrole
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/auth/MoonpassAccessControl.sol
  line: 79
  has: return IAccessControl(authorizer()).hasRole(role, account);
  says: roles are looked up in the stored authorizer contract
  for:
  - evidence-1
  - what
- id: setauth
  source: '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  file: src/auth/MoonpassAccessControl.sol
  lines:
  - 61
  - 68
  has: onlyRole(MoonpassRoles.AUTH_MANAGER_ROLE)
  says: setAuthorizer replaces the authorizer for a caller holding the auth-manager role
  for:
  - evidence-2
- id: authorizer
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  fn: authorizer()(address)
  is: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  says: the vault's authorizer at the block
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  is: '0x90794ad57a47c5bb689aeef1810b4536a117b23bb0b1555bd61926244775db86'
  says: in the authorizer the vault-trustee role is administered by AUTH_MASTER_ROLE
  for:
  - evidence-2
  - justification
- id: grant-sel
  selector: '0xc963dbf5783b6e09731a4303683b777e202ec433'
  fn: grantRole(bytes32,address)
  says: the authorizer's implementation has grantRole
  for:
  - evidence-2
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  is: '124444331714257475'
  says: the vault holds 0.124 ETH
  for:
  - evidence-3
- id: paused
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  fn: paused()(bool)
  is: 'false'
  says: withdrawals are not paused
  for:
  - evidence-3
- id: owner-noc
  code: '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
  is: empty
  says: the vault's owner has no code
  for:
  - notes
- id: owner-trustee
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  - '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
  is: 'false'
  says: the owner is not a trustee
  for:
  - notes
- id: owner-master
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x90794ad57a47c5bb689aeef1810b4536a117b23bb0b1555bd61926244775db86'
  - '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
  is: 'false'
  says: the owner does not hold the auth-master role
  for:
  - notes
- id: no-enum
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  reverts: true
  says: the authorizer cannot list role holders
  for:
  - notes
- id: owner-cannot-grant
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: grantRole(bytes32,address)()
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
  reverts_with: '0xe2517d3f0000000000000000000000003b38e3de0349e98f7cded36b2b9551e4cc8a55e790794ad57a47c5bb689aeef1810b4536a117b23bb0b1555bd61926244775db86'
  says: 'the owner EOA cannot grant the trustee role: it lacks AUTH_MASTER_ROLE'
  for:
  - justification
- id: owner-cannot-upgrade-vault
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda'
  - 0x
  from: '0x3b38e3de0349e98f7cded36b2b9551e4cc8a55e7'
  reverts_with: '0xe2517d3f0000000000000000000000003b38e3de0349e98f7cded36b2b9551e4cc8a55e7189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  says: 'the vault''s owner cannot upgrade the vault: it lacks UPGRADER_ROLE'
  for:
  - justification
- id: trustee
  call: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  - '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: 'true'
  says: the deployer 0x4d774f9a holds the vault-trustee role
  for: [what, justification, action, notes]
- id: trustee-code
  code: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: empty
  says: the trustee's account has no code
  for: [justification, notes]
- id: trustee-live
  nonce: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  min: 484
  says: the trustee's account has sent 484 transactions
  for: [justification, notes]
- id: trustee-switches
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  data: '0x058a628f0000000000000000000000009209a2ceb2949316e70485f9f6de67c12e27e763'
  from: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: '0x'
  says: the trustee's account also passes the auth-manager check of setAuthorizer, a direct call
  for: [justification, action, evidence-2, notes]
- id: trustee-upgrades
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  data: '0x4f1ef2860000000000000000000000003a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: '0x'
  says: it can also upgrade the vault
  for: [justification, notes]
- id: stranger-refused
  call: '0xab36be5921cf1807e6e18c46abc4df76974bd642'
  fn: setAuthorizer(address)()
  args: ['0x9209a2ceb2949316e70485f9f6de67c12e27e763']
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: nobody without the role can
  for: [justification, notes]
- id: parent
  storage: '0x9209a2ceb2949316e70485f9f6de67c12e27e763'
  slot: '0xb4631d79838b5f9d9784961d891b692d2dcc39d66c971d73daa17465c4e83d67'
  is: '0x00000000000000000000000040ac6207b1fffc94bcbd9a67a57f4e5a5fe1d22a'
  says: the authorizer's parent is 0x40ac6207
  for: [justification, action, notes]
- id: inherits
  source: '0xc963dbf5783b6e09731a4303683b777e202ec433'
  file: src/auth/MoonpassHierarchicalAuthorizer.sol
  line: 63
  has: return IMoonpassAuthorizer(parent).hasRole(role, account);
  says: a role the authorizer doesn't set itself comes from its parent
  for: [justification, action, notes]
- id: safe-grants
  call: '0x40ac6207b1fffc94bcbd9a67a57f4e5a5fe1d22a'
  data: '0x2f2ff15d74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f0000000000000000000000007e57000000000000000000000000000000000abc'
  from: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  is: '0x'
  says: the Safe 0xf6a5689f can grant the trustee role to another key on the parent
  for: [justification, action, notes]
- id: safe-grants-other
  call: '0x40ac6207b1fffc94bcbd9a67a57f4e5a5fe1d22a'
  data: '0x2f2ff15d74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f0000000000000000000000007e57000000000000000000000000000000000abc'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: an account without the role can't
  for: [justification, notes]
- id: safe-threshold
  call: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe acts on two signatures
  for: [justification, action, notes]
- id: safe-owners
  call: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  fn: getOwners()(address[])
  is: ['0x4d774f9af460b8662770e27120720cdbcfbd7a14', '0x340955a859aaeea8462e752735d885e7cef93741', '0xa20bc170801b0b52f41260758821b82442a9f26b']
  says: it has three owners, the trustee among them, so the other two can act without it
  for: [justification, action, notes]
- id: safe-owner-2
  code: '0x340955a859aaeea8462e752735d885e7cef93741'
  is: empty
  says: this owner is a plain account
  for: [notes]
- id: safe-owner-3
  code: '0xa20bc170801b0b52f41260758821b82442a9f26b'
  is: empty
  says: this owner is a plain account
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ab36be59, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''the role can be reassigned in the authorizer first'' is unbacked; only an AUTH_MASTER_ROLE
    holder can grant the trustee role, none is known, and the owner EOA can neither grant, setRoleAdmin nor upgrade;
    say who must act, or make it a question; key-state (open): no trustee is identified, so whether any trustee
    exists or already has code is not checked; facts.project (open): the deployment''s EIP-712 name is ''wmcapital'';
    Moonpass is the platform, the team that must act is not establ (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoonpassVault proxy (0.124 ETH, not paused): withdrawals need an ECDSA signature from a vault-trustee
    role holder in its authorizer. Refuter objected that ''the role can be reassigned first'' was unbacked; the
    reader rewrote the justification to say only an unknown auth-master holder can reassign it (the owner cannot
    grant, change the admin or upgrade, with the refuter''s checks added) and named Moonpass as the code''s platform,
    not the team. Trustee holders stay open questions. INFORMATIONAL PQ-17 migration notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (MoonpassVault.sol:110) accepts only an ECDSA-recovered VAULT_TRUSTEE_ROLE signer via the authorizer; all brief checks ok, no ERC-1271, no other payout path, no other card"
  claims: "0ee5f3b1b67bebf339117f212051bf9b3831bbcd70e9679946d97ad4fdb2d275"
related: []
---

## What happens

This vault, built from Moonpass code, pays out ETH or tokens when a holder of the vault-trustee role, kept in a separate authorizer contract, signs the withdrawal with ECDSA. If that holder's account moves to real code, its signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda#code) recovers the signer with ECDSA and requires it to hold the vault-trustee role in the authorizer.
- [setAuthorizer](https://etherscan.io/address/0x3a27c1ec9c16ddf95eacfdc8fecb3b38f62eeeda#code) lets an auth-manager switch authorizers; in the current one the auth-master role administers the trustee role.
- The [vault](https://etherscan.io/address/0xab36be5921cf1807e6e18c46abc4df76974bd642) holds 0.124 ETH and is not paused.

## Reviewer notes

### Mechanism

withdraw (MoonpassVault, lines 96-113) builds an EIP-712 digest of the request and calls _signerFrom (MoonpassContract line 51), which recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, all gas forwarded). _checkRole(VAULT_TRUSTEE_ROLE, signer) then asks the authorizer stored in the vault (MoonpassAccessControl line 79, hasRole). The authorizer at the block is 0x9209a2ce...e763, a proxy whose unverified implementation 0xc963dbf5...c433 has grantRole and revokeRole; getRoleAdmin(VAULT_TRUSTEE_ROLE) returns AUTH_MASTER_ROLE. setAuthorizer (lines 61-68) replaces the authorizer for a caller holding AUTH_MANAGER_ROLE; _authorizeUpgrade needs UPGRADER_ROLE of the caller. Both are direct calls by msg.sender, not signatures, so a role holder with real code can still use them. deposit uses the same trustee signature but pulls tokens in.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a trustee with code: the vault's own source has no isValidSignature call; the signer is recovered by ECDSA only (MoonpassContract line 51).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas (ECDSA.sol line 142).
- Ruled out: the vault's owner as a role holder: owner() is 0x3b38e3de...55e7, an account without code, and hasRole returns false for it on the trustee, auth-master, auth-manager and upgrader roles.
- Ruled out: a paused or uninitialized vault: paused() is false and the authorizer slot is set at the block.
- The trustee: 0x4d774f9a, the deployer, holds the role. The authorizer inherits it from its parent 0x40ac6207, so its own logs don't show it.
- Who can replace the trustee: the 2-of-3 Safe 0xf6a5689f holds AUTH_MASTER_ROLE on the parent. Run at the block: once it grants the trustee role there to a new key, hasRole on this vault's authorizer reads true for that key. It can take the role from 0x4d774f9a the same way. On the vault's own authorizer the Safe's grant is refused, because this version's caller checks count only roles set there.
- The trustee's account also passes the auth-manager and upgrader checks of the vault.
- Not established: whether other accounts hold the role (the authorizer can't list them), and who the team is (the vault's EIP-712 name is wmcapital).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: no new candidate found for AUTH_MASTER_ROLE; the authorizer stays non-enumerable and the owner is already shown not to hold it. The open questions stand.
- 2026-12-29: back from triage/ to fixed/ (#6276): the trustee is found, and a live Safe can replace it by a direct call on the authorizer's parent, which PQ-17 covers.
