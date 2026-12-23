---
id: stakingrewardsdistributor-ec5347b8-rotate-signer-before-migrating
format: 2
title: Reward mint orders stop if an operator moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec5347b886cc19816c175164109b7227bf6630c6'
  name: StakingRewardsDistributor
  code: verified
  code_url: https://etherscan.io/address/0xec5347b886cc19816c175164109b7227bf6630c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb87c15326874df06979ad168411cc8f3dc4701a9'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Grant the operator role to a new key, and revoke the old one, before an operator's account takes real code.
evidence_level: source
checks:
- id: caller
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: src/rewards/StakingRewardsDistributor.sol
  line: 173
  has: if (msg.sender != mintingContract) return bytes4(0);
  says: isValidSignature answers only the stored minting contract
  for:
  - what
- id: recover
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: src/rewards/StakingRewardsDistributor.sol
  line: 176
  has: ECDSA.tryRecover(hash, signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: src/rewards/StakingRewardsDistributor.sol
  line: 178
  has: hasRole(OPERATOR_ROLE, signer)
  says: the signature is accepted only if the recovered signer holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: holds
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: src/rewards/StakingRewardsDistributor.sol
  line: 23
  has: This contract holds collateral assets and allows operators to sign mint orders on its behalf
  says: the contract holds the team's collateral and its operators sign mint orders for it
  for:
  - what
  - whose
- id: grant
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the admin of a role grants it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xec5347b886cc19816c175164109b7227bf6630c6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is managed by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xec5347b886cc19816c175164109b7227bf6630c6'
  fn: defaultAdmin()(address)
  is: '0xb87c15326874df06979ad168411cc8f3dc4701a9'
  says: the default admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xb87c15326874df06979ad168411cc8f3dc4701a9'
  is: contract
  bytes: 171
  says: the default admin is a contract
  for:
  - action
  - evidence-2
- id: operators
  call: '0xec5347b886cc19816c175164109b7227bf6630c6'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is:
  - '0xb87c15326874df06979ad168411cc8f3dc4701a9'
  - '0x44c87cf328b4433163b7504298a2f916c0158ecb'
  - '0x18e98d852f3f467a8bb59a07782a74a7b08ce861'
  - '0xa5df01949a40157cf804039765b58411fa40de1c'
  says: four accounts hold the operator role
  for:
  - evidence-2
- id: signercode
  code: '0x44c87cf328b4433163b7504298a2f916c0158ecb'
  is: empty
  says: the operator seen signing has no code at the block
  for:
  - notes
- id: minting
  call: '0xec5347b886cc19816c175164109b7227bf6630c6'
  fn: mintingContract()(address)
  is: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  says: the minting contract it answers
  for:
  - notes
- id: assets
  call: '0xec5347b886cc19816c175164109b7227bf6630c6'
  fn: getApprovedAssets()(address[])
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: USDC is approved for the minting contract
  for:
  - notes
- id: rescue
  source: '0xec5347b886cc19816c175164109b7227bf6630c6'
  file: src/rewards/StakingRewardsDistributor.sol
  lines:
  - 284
  - 291
  has: IERC20(token).safeTransfer(_treasury, amount);
  says: the collateral manager can send any token to the treasury without a signature
  for:
  - notes
- id: mint-1271-branch
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 1318
  has: SignatureChecker.isValidERC1271SignatureNow(benefactor, orderHash, signature)
  says: a benefactor with code and no delegates is checked through its ERC-1271 function
  for:
  - what
- id: mint-gate-line
  source: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  file: src/minting/USBDMinting.sol
  line: 231
  has: if (!globalConfig.isMintActive) revert OperationDisabled();
  says: mint is gated by the global mint flag
  for:
  - what
- id: mint-active
  call: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  fn: globalConfig()(uint128,uint128,bool,bool)
  is:
  - 10000000000000000000000000
  - 10000000000000000000000000
  - true
  - true
  says: minting is globally active at the block
  for:
  - what
- id: benefactor-ok
  call: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  data: '0xb8b50486000000000000000000000000ec5347b886cc19816c175164109b7227bf6630c6'
  is: 0x
  says: this address is an allowed benefactor (verifyBenefactor does not revert)
  for:
  - what
- id: usdc-active
  call: '0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7'
  fn: assetConfig(address)(uint128,uint128,bool,bool,uint32)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - 10000000000000000000000000
  - 10000000000000000000000000
  - true
  - true
  - 0
  says: USDC minting is active at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec5347b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: isValidSignature accepts mint orders only when ECDSA recovers an OPERATOR_ROLE holder; the default
    admin can grant the role to a new key. PQ-17, INFORMATIONAL. Refuter agreed and read the minting contract''s
    guards (mint active, this address an allowed benefactor, USDC active); reader added those checks, stated the
    path live and dropped the open question, so the card is confirmed.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature uses ECDSA.tryRecover plus hasRole(OPERATOR_ROLE) only (lines 173-178); admin can regrant; mint flag, USDC config and benefactor read active at the block"
  claims: "f080fced532ce1be9d73b23d224518eacd94d855e8dacceb4dc8cf4e5c44fab3"
related: []
---

## What happens

This contract approves USBD mint orders made for it when the signature recovers, by ECDSA only, to an operator. Minting there is live. An operator whose account takes real code is refused until the admin grants the role to a new key; EIP-7702 delegations keep working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xec5347b886cc19816c175164109b7227bf6630c6#code) recovers the signer with ECDSA and accepts it only if it holds the operator role.
- The [default admin](https://etherscan.io/address/0xb87c15326874df06979ad168411cc8f3dc4701a9), a contract, grants and revokes the operator role; four accounts hold that role.

## Reviewer notes

### Mechanism

USBDMinting (0x3ac8a6b8e61db2133ed73b96da043c1e5c90f3e7, the stored mintingContract) asks this contract's isValidSignature for mint orders whose benefactor is this contract. isValidSignature (StakingRewardsDistributor.sol 169-183) answers only the stored minting contract (line 173), recovers the signer with ECDSA.tryRecover (line 176) and returns the ERC-1271 magic value only if the signer holds OPERATOR_ROLE (line 178). The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), held by defaultAdmin 0xb87c15326874df06979ad168411cc8f3dc4701a9, a 171-byte contract; grantRole and revokeRole only forward to OpenZeppelin AccessControl (AccessControlDefaultAdminRulesEnumerable.sol 47-60; AccessControl.sol 120). GUARDIAN_ROLE can also revoke operators (lines 309-323) but cannot grant. At block 26,438,999 the role has four members: 0xb87c1532 (the admin contract itself), 0x44c87cf3 (no code; the signer recovered in the study's trace window), 0x18e98d85 and 0xa5df0194 (code not read). USDC is the one asset approved for the minting contract (getApprovedAssets); approveMintingAsset (OPERATIONAL_ADMIN_ROLE, lines 227-232) can add more, up to 10. If minting stops, collateral still leaves by rescueTokens (COLLATERAL_MANAGER_ROLE, lines 284-294) to the treasury, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an operator with code: isValidSignature has none, only ECDSA.tryRecover (line 176).
- Ruled out: a second signing path at the minting contract: USBDMinting's delegated-signer list for a benefactor is filled only by the benefactor calling initiateDelegatedSigner itself, and this contract has no function that calls the minting contract, so its orders go through ERC-1271 here (read from USBDMinting's verified source on Sourcify; not a re-runnable check of this card).
- Ruled out: the replay of 0x3f500ac5c680caff156c18389aee610429cf6bba6275f70114aaacb92240e834 (reverts with code at the signer, passes under EIP-8151 alone and with a delegation) is not cited: it is not in the study's published replay record and its calls were not read.
- Ruled out: an implementation used only by proxies: the address is a plain contract with its own role members, minting contract and approved asset at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
