---
id: dtoken-0e2ceb9b-signed-shortcut-lost
format: 2
title: DToken holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still grants the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  name: DToken
  code: verified
  code_url: https://etherscan.io/address/0x2cb0761e8a8dc6f183cd517230e473f8032b971e#code
  proxy_of: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  copies: 18
  family: 61b0b90c371fa84f53bc10d54edfe6d7
  upgradeable: 'yes'
  admin: '0xa3d046f3c3bdf081f190f6196c94755497891722'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders whose accounts will take real code to grant allowances with approve; permit will reject their
  signatures.
evidence_level: source
checks:
- id: permit
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 74
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no ERC-1271 call
  for:
  - notes
- id: no-1271
  selector: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-1
- id: supply
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: totalSupply()(uint256)
  is: 0
  says: no DToken exists at the block
  for:
  - evidence-2
  - what
- id: underlying
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: underlying()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no underlying token is bound
  for:
  - evidence-2
  - what
- id: cap
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: cap()(uint256)
  is: 0
  says: the supply cap is zero
  for:
  - evidence-2
  - what
- id: mint-guard
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: src/DToken.sol
  lines:
  - 295
  - 299
  has: if (address(underlying) == address(0)) revert TokenInfoNotSet();
  says: mint reverts while no underlying is bound or when the cap would be exceeded
  for:
  - evidence-2
  - what
- id: owner
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: owner()(address)
  is: '0xa3d046f3c3bdf081f190f6196c94755497891722'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xa3d046f3c3bdf081f190f6196c94755497891722'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-live
  nonce: '0xa3d046f3c3bdf081f190f6196c94755497891722'
  min: 1437
  says: the owner has sent transactions, so it is a live key
  for:
  - what
- id: set-info
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: src/DToken.sol
  lines:
  - 166
  - 170
  has: if (address(underlying) != address(0)) revert TokenInfoAlreadySet();
  says: the owner binds the underlying once with setTokenInfo
  for:
  - what
- id: set-cap
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: src/DToken.sol
  lines:
  - 358
  - 362
  has: function setCap(uint256 _newCap) external override onlyOwner
  says: the owner can raise the cap
  for:
  - what
- id: upgrade
  source: '0x2cb0761e8a8dc6f183cd517230e473f8032b971e'
  file: src/DToken.sol
  line: 198
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the token
  for:
  - notes
- id: vault
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: vault()(address)
  is: '0x76c5cafa2f2cb78d6d887c347b4bee3d933be37a'
  says: the vault allowed to mint
  for:
  - notes
- id: vault-points
  call: '0x76c5cafa2f2cb78d6d887c347b4bee3d933be37a'
  fn: dToken()(address)
  is: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  says: the vault names this address as its dToken
  for:
  - notes
- id: pending
  call: '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  fn: pendingOwner()(address)
  is: '0xed33edb1ea442475efd076e1ae2c9da9edab86f6'
  says: an ownership transfer is pending
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e'
  is: 0
  says: the token holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e2ceb9b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. DToken 0x0e2ceb9b''s permit checks the holder''s signature with ecrecover
    only, with no ERC-1271 path, while approve grants the same allowance directly: PQ-19, INFORMATIONAL. The token
    is dormant at the block (supply 0, no underlying set, cap 0, so mint reverts); its owner, a live code-less account,
    can set the cap, configure it and upgrade it, so the path is not closed. The refuter agreed with no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable:71-74) is ECDSA-only, approve (ERC20Upgradeable:141-144) does the same act; node: supply 0, underlying unset, cap 0, live EOA owner, as the card says"
  claims: "fca1eb70692c33490795bb257297880ea1399ae086836e7f754f558a7f590ad6"
related: []
---

## What happens

This DToken grants an allowance on a holder's ECDSA permit signature or on a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. It is dormant: no supply, no underlying set and a cap of zero; its owner can still configure it.

## Evidence

- [permit](https://etherscan.io/address/0x2cb0761e8a8dc6f183cd517230e473f8032b971e#code) recovers the signer with ECDSA and requires it to be the owner; approve does the same act by a direct call.
- [The token](https://etherscan.io/address/0x0e2ceb9b00c4a981ccb77dcf7c2733f03dae134e#readProxyContract) has a total supply of 0, no underlying token and a cap of 0, so mint reverts.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running DToken at 0x2cb0761e8a8dc6f183cd517230e473f8032b971e. permit (ERC20PermitUpgradeable, lines 71-74) recovers the signer with ECDSA (ecrecover in ECDSAUpgradeable line 139) and approves only when it equals the owner named in the call; there is no ERC-1271 branch. approve (ERC20Upgradeable lines 141-144) sets the same allowance for the caller with no signature. At the block the token is not bound: totalSupply is 0, underlying is unset and cap is 0, and mint (DToken lines 295-299) reverts until underlying is set and the cap allows it, so no holder exists yet. The vault this token names, 0x76c5cafa2f2cb78d6d887c347b4bee3d933be37a, returns this address as its dToken. The owner, an account with no code and 1,437 transactions, can call setAllowedUnderlying, setTokenInfo (lines 166-170) and setCap (lines 358-362), and can upgrade (line 198); a pending owner, a contract at 0xed33edb1ea442475efd076e1ae2c9da9edab86f6, has not accepted. The signed path itself is live: permit runs today, but it only sets allowances over balances that do not exist yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ECDSAUpgradeable recovers with ecrecover only (line 139) and the implementation has no isValidSignature selector.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin uses the ecrecover builtin) and no signature is kept and re-checked later; the dossier lists no replays.
- Ruled out: a closed path: the owner is an account with no code and a nonce of 1,437, and can bind an underlying and raise the cap, so the token can be restarted.
- Ruled out: an unused implementation: this address is the initialized proxy (owner and vault set) that the vault names as its dToken; the dossier lists no other copy addresses to compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
