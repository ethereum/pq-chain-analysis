---
id: ethcommunityvault-4a745dff-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, for a holder that moves to real code; approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  name: EthCommunityVault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x6a2911f94da08da01158d645bf85152b338e015d#code
  proxy_of: '0x6a2911f94da08da01158d645bf85152b338e015d'
  copies: 4
  family: 9f1ea02b9973fdceeb7c241d202281be
  upgradeable: 'yes'
  admin: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to use approve instead of permit; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit
  source: '0x6a2911f94da08da01158d645bf85152b338e015d'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 91
  - 108
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) { revert Errors.PermitInvalidSigner(); }
    allowance[recoveredAddress][spender] = value;
  says: permit recovers the signer with ecrecover, requires it to be the owner, and sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6a2911f94da08da01158d645bf85152b338e015d'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: function approve(address spender, uint256 amount) public override returns (bool) { if (spender == address(0))
    revert Errors.ZeroAddress(); allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x6a2911f94da08da01158d645bf85152b338e015d'
  file: contracts/vaults/ethereum/custom/EthCommunityVault.sol
  lines:
  - 17
  - 18
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: deposit-self
  source: '0x6a2911f94da08da01158d645bf85152b338e015d'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 108
  - 109
  has: if (msg.value < _securityDeposit) revert Errors.InvalidSecurityDeposit(); _deposit(address(this), msg.value,
    address(0));
  says: initialization deposits the security deposit to the vault's own address, so the vault holds its first shares
  for:
  - evidence-2
  - what
- id: upgrade-auth
  source: '0x6a2911f94da08da01158d645bf85152b338e015d'
  file: contracts/vaults/modules/VaultVersion.sol
  lines:
  - 33
  - 34
  has: function _authorizeUpgrade(address newImplementation) internal view override { _checkAdmin();
  says: only the vault admin can upgrade the proxy
  for:
  - admin
- id: supply
  call: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's total share supply at the block
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  is: '1000000000'
  says: the shares the vault holds itself; equal to totalSupply means no other holder
  for:
  - evidence-2
  - what
- id: assets
  call: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  fn: totalAssets()(uint256)
  is: '1000000000'
  says: the ETH the vault accounts for, staked or not
  for:
  - what
- id: admin
  call: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  fn: admin()(address)
  is: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  says: the vault admin, who can upgrade; nonzero means the proxy was initialized
  for:
  - admin
- id: code-here-notes
  code: '0x4a745dff39bbea970da28dba2ba94db81938ac39'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a745dff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. StakeWise EthCommunityVault proxy (verified); the only shares are the vault''s own security deposit, so
    whose empty; admin read. Refuter agreed. Reader added a code check so the reviewer notes are backed; card check
    ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vault share permit requires ECDSA signer equal owner, approve direct; only the vault's own deposit is supply; admin read"
  claims: "e2943520182b55b38676609cc9a4b73474ebbcb152de8d0b52661cfbd0511948"
related: []
---

## What happens

This StakeWise vault's share token accepts an ECDSA-signed permit from a holder, beside a direct approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It holds only its own 1 gwei security deposit; no one else holds shares.

## Evidence

- [permit](https://etherscan.io/address/0x6a2911f94da08da01158d645bf85152b338e015d#code) recovers the signer with ECDSA and requires the owner; approve sets the caller's allowance directly.
- [totalSupply and balanceOf](https://etherscan.io/address/0x4a745dff39bbea970da28dba2ba94db81938ac39#readProxyContract) show every share is the vault's own, from its security deposit.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to EthCommunityVault. Its share token (ERC20Upgradeable) has permit (lines 81-112): ecrecover over the EIP-712 digest with the owner's nonce; the recovered address must be nonzero and equal owner, then allowance[owner][spender] is set. approve (lines 54-61) sets allowance[msg.sender][spender] with no signature, so a holder whose account takes real code keeps the act by a direct call. Solidity's ecrecover forwards all gas, so no fixed gas amount is involved. At initialization the security deposit (at least 1 gwei) is deposited to address(this) (VaultEthStaking lines 106-110), so the vault holds its own first shares. Upgrades go through UUPS upgradeToAndCall, authorized by the vault admin, only to the next registered version (VaultVersion lines 28-43).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas; the scanner found no gas constant.
- Ruled out: the validators manager signature (registerValidators, fundValidators, withdrawValidators, consolidateValidators): ValidatorUtils.isValidManagerSignature uses SignatureChecker, which asks a manager with code through ERC-1271 (SignatureChecker lines 22-29), and _isValidatorsManager also accepts a direct call by the manager with an empty signature (VaultValidators lines 210-213). The manager is set to nodesManager at initialization and setValidatorsManager reverts here (EthCommunityVault lines 59-65, 88-90).
- Ruled out: an unused implementation: this address is the proxy users call; admin() is 0x144a98cb1cdbb23610501fe6108858d9b7d24934 at the block and the vault minted its security deposit, so it was initialized.
- Ruled out: copies: the family has 4 addresses running this code; the dossier names none of the other 3, so none is described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
