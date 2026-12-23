---
id: whitelistrelayer-543503db-rotate-signer-before-migrating
format: 2
title: A token relayer's signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: mint and burn are manual already, and the admin can grant the roles that replace
  the keys.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x543503db878929e06bf669d55c936f8417d14fb7'
  name: WhitelistRelayer
  project: tetris-dao-llc
  code: verified
  code_url: https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code
  proxy_of: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9394cd34082bd15c68f6e0f5d94b39662fa3f51e'
value:
  usd: 28
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the manager roles from the default admin, then set a fresh platform signer and wallet keys before
  that account takes real code.
evidence_level: source
checks:
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched earlier in that transaction;
    a cold recovery costs 5,900
  for:
  - justification
  - what
- id: entrygate
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 571
  - 576
  has: public virtual override whenNotPaused returns (uint256 validationData) { _requireFromEntryPoint();
  says: validateUserOp runs only while the relayer is unpaused and only from the stored entry point
  for:
  - notes
- id: eponly
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: BaseAccount.sol
  lines:
  - 94
  - 99
  has: msg.sender == address(entryPoint())
  says: 'the entry-point gate: nothing else can reach the signature checks'
  for:
  - what
- id: platformsig
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 710
  - 714
  has: validatePlatformSignature(userOpHash, userOp.signature, platformSigner)
  says: every operation's own signature is checked against the stored platform signer through the library
  for:
  - notes
- id: transplat
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  line: 807
  has: if (recoverTransferPayloadSigner(payload, platformSignature) != platformSigner) {
  says: each transfer payload also carries the platform's signature, compared with the stored signer
  for:
  - evidence-1
  - what
- id: sendersig
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 812
  - 813
  has: from = walletForSigner[fromSigner];
  says: the sending wallet is the one the recovered sender signer maps to
  for:
  - evidence-1
  - what
- id: receiversig
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 840
  - 845
  has: userInfo[payload.to].signer != toSigner
  says: an explicit receiver's recovered signer must match the receiver wallet's stored signer
  for:
  - evidence-1
- id: mintuser
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 759
  - 764
  has: recoverMintPayloadSigner(payload, userSignature) != userInfo[payload.to].signer
  says: a mint pairs the platform signature with the receiver wallet's stored signer
  for:
  - notes
- id: libdeleg
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 719
  - 724
  has: return _signatureLib().recoverTransferPayloadSigner(_domainSeparatorV4(), payload, signature);
  says: the relayer hands every signature to the separate library; it recovers nothing itself
  for:
  - evidence-3
  - what
- id: manualmode
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 126
  - 131
  has: if (manualOperationsWallet != address(0)) {
  says: the modifier reverts the signed mint and burn entry points while a manual wallet is set
  for:
  - notes
- id: mintaa
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 354
  - 360
  has: external virtual onlyAccountAbstractionMode {
  says: executeMint carries that modifier
  for:
  - notes
- id: setplat
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 265
  - 271
  has: function setPlatformSigner(address newSigner) external onlyPlatformManager {
  says: the platform manager role replaces the platform signer
  for:
  - action
  - what
- id: setuser
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  lines:
  - 320
  - 337
  has: external onlyUsersManager whenNotPaused {
  says: the users manager role re-binds a wallet's stored signer
  for:
  - action
- id: grantrole
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: AccessControlUpgradeable.sol
  lines:
  - 151
  - 152
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role is granted only by its admin role
  for:
  - notes
- id: walletapprove
  source: '0xca54cbf0939f9511356dc290d41d8a1dc653d523'
  file: UserWalletImpl.sol
  lines:
  - 21
  - 23
  has: IERC20Upgradeable(token).approve(msg.sender, type(uint256).max);
  says: each user wallet approves only its creator, this relayer, to spend its tokens
  for:
  - notes
- id: wallestub
  source: '0xca54cbf0939f9511356dc290d41d8a1dc653d523'
  file: UserWalletImpl.sol
  lines:
  - 28
  - 45
  has: revert NotImplemented();
  says: 'the wallet''s own code has no working function: it cannot move its tokens itself'
  for:
  - notes
- id: prefund
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: BaseAccount.sol
  lines:
  - 152
  - 158
  has: 'value: missingAccountFunds'
  says: the relayer pays its operations' gas from its own ETH to the entry point
  for:
  - whose
- id: platkey
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: platformSigner()(address)
  is: '0x6b76656050e1E787d52B18f4F68515E072aCd7f8'
  says: the stored platform signer at the block
  for:
  - notes
- id: platkeycode
  code: '0x6b76656050e1e787d52b18f4f68515e072acd7f8'
  is: empty
  says: the platform signer's account has no code today
  for:
  - justification
  - what
- id: platkeynonce
  nonce: '0x6b76656050e1e787d52b18f4f68515e072acd7f8'
  min: 1
  says: the platform signer is a live account
  for:
  - notes
- id: manualwallet
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: manualOperationsWallet()(address)
  is: '0x3fc206eeBd55735cAbE4fBf182e70807e052c5bb'
  says: manual mode is on at the block, so mint and burn do not run through the signed path
  for:
  - justification
- id: unpaused
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: paused()(bool)
  is: false
  says: the relayer is not paused at the block
  for:
  - notes
- id: whitelist
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getWhitelistLength()(uint256)
  is: 62
  says: 62 wallets are registered to use the relayer
  for:
  - what
- id: ops66
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getPassedUserOperationsLength(address)(uint256)
  args:
  - '0x5e60E0b665B34f3CD3B4BcD613AdBed3c840f2E4'
  is: 66
  says: the most active wallet records 66 passed operations
  for:
  - notes
- id: lastops
  data: '0x3a213ea20000000000000000000000005e60e0b665b34f3cd3b4bcd613adbed3c840f2e400000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000005e60e0b665b34f3cd3b4bcd613adbed3c840f2e4000000000000000000000000ac85deec52f4de3c31921e6f134fd5901f4fcfad000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000d8f4739c031f44d2a95396d942ba18d8000000000000000000000000000000000000000000000000000000006a4f78db'
  says: the most active wallet's latest recorded operation is a transfer (type 0) whose deadline was 9 July 2026
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  for:
  - notes
- id: pmempty
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  is: 0
  says: nobody holds the platform manager role at the block
  for:
  - action
  - evidence-2
- id: umempty
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3'
  is: 0
  says: nobody holds the users manager role at the block
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the manager roles' admin role is the default admin role
  for:
  - action
- id: adminrole
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x27f706B781B38FAe71c6b1f0B994AAd60defFA89'
  says: the default admin role, which grants the manager roles, is held by one address
  for:
  - action
  - evidence-2
- id: admincode
  code: '0x27f706b781b38fae71c6b1f0b994aad60deffa89'
  is: contract
  says: that default admin is a contract, not a lost key
  for:
  - evidence-2
- id: libaddr
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: signatureLib()(address)
  is: '0x8C56c15B79e0fB73Ef0011D08b6ADf92b40E25eB'
  says: the recoveries run in this separate signature library
  for:
  - notes
- id: libno1271
  bytecode: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  has: 1626ba7e
  absent: true
  says: 'the library has no final ERC-1271 selector: it never asks a signer''s contract'
  for:
  - evidence-3
- id: libno1271b
  bytecode: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector either
  for:
  - notes
- id: recoverexec
  call: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  fn: recoverMintPayloadSigner(bytes32,(address,uint256,uint128,uint128),bytes)(address)
  args:
  - '0xd9adfe0296d9fc5ed9f95bce64a4d6c74c0ebb49e7f8292f5125cf62020796db'
  - - '0x0000000000000000000000000000000000000042'
    - 1000
    - 7
    - 4102444800
  - '0x44336f6ffa522c2646d4cf67e58308bd50b0782a3b32799e61c7552f3aa5b9b5579abd75405900d57f088cfc16c0ba0f2b86e0537227e5d32a626044d7b045631b'
  is: '0x1462761e5Cd4B02713AB6E438Bce68D3554c3172'
  says: 'a fresh test key''s signature over the relayer''s domain recovers to that key: plain ECDSA, no code check'
  for:
  - evidence-3
- id: dom
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: domainSeparator()(bytes32)
  is: '0xd9adfe0296d9fc5ed9f95bce64a4d6c74c0ebb49e7f8292f5125cf62020796db'
  says: the relayer's EIP-712 domain separator, the one the library hashes under
  for:
  - notes
- id: entrypoint
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: entryPointContract()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: operations come through the ERC-4337 entry point
  for:
  - notes
- id: tokenaddr
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: token()(address)
  is: '0x5446ffC8Bfa192CBE9b98aF56A7c412880e59620'
  says: the platform token the relayer mints, burns and moves
  for:
  - what
- id: tokensym
  call: '0x5446ffc8bfa192cbe9b98af56a7c412880e59620'
  fn: symbol()(string)
  is: RUBT
  says: the token is RUBT
  for:
  - notes
- id: gasparam
  call: '0x543503db878929e06bf669d55c936f8417d14fb7'
  fn: gasParamLimits(uint8)(uint256)
  args:
  - 1
  is: 500000
  says: the relayer's own verification-gas cap is 500,000
  for:
  - notes
- id: copyright
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: WhitelistRelayer.sol
  line: 2
  has: TETRIS DAO LLC. All rights reserved.
  says: the relayer's verified source names TETRIS DAO LLC as its copyright holder
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-543503db, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the amended text covers this contract, so the card must not carry `unfixed: no-vouch`
    - the stored keys are replaced by setPlatformSigner and setUserWalletConfig behind roles the default admin grants,
    and that admin is a TimelockController (0x27f706...) with a live proposer and executor key (0x361e6649e2686846c8ebbdb1e9994e024d46a0f8)
    at the block, a zero delay and executed calls on record; per patterns.md PQ-17 a key that a function can replace
    on a direct call, behind a plain caller c (the card was edited after this answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WhitelistRelayer (an ERC-4337 account and paymaster behind a proxy) moves a platform token between
    whitelisted wallets; every operation needs the stored platform signer''s signature and transfers also the sender''s
    stored key, recovered with plain ECDSA and no ERC-1271 path in the signature library. PQ-17, INFORMATIONAL:
    a migration notice. The author wrote unfixed: no-vouch (the recoveries run in the entry point''s frame, where
    no signer''s code has run first); the refuter agreed with every sentence but showed the stored keys are replaced
    by live setter functions behind manager roles the default admin (a live timelock-controller key) grants, so
    per patterns.md PQ-17''s owner rulings the contract is covered and carries no unfixed reason — the card is on
    the sweep''s path to fixed/. I removed the unfixed field, reworded the vouch sentence and the justification,
    and re-submitted; the model check accepted. State at the block: mint and burn are manual, only transfers still
    run the signed path, and nobody holds the manager roles, so a rotation first needs the default admin to grant
    them; a sibling proxy of the same code has its own card.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: both recoveries compare against stored keys with no ERC-1271 path, the signed path is live for transfers only (mint and burn are manual), the manager roles are held by nobody at the block with a live default admin above them, and the key being replaceable by those roles supports the covered reading with no unfixed"
  claims: "4c42be883c13f11c2dbb5ac8653974299d6d0c89e7b898432a946d7c6be77019"
related: []
---

## What happens

The relayer moves a platform token between 62 whitelisted wallets; each transfer carries two signatures. A signer whose account takes real code stops recovering; its transfers fail until the key is replaced. The recovery runs before any signer's code; the admin can rotate the keys without a vouch.

## Evidence

- Each transfer's platform and sender signatures are recovered with ECDSA and compared with stored values ([code](https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code)).
- Nobody holds the roles that replace the keys at the block; the default admin is a contract ([relayer](https://etherscan.io/address/0x543503db878929e06bf669d55c936f8417d14fb7)).
- A test signature recovers to its own key through the signature library, which has no ERC-1271 selector ([code](https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code)).

## Reviewer notes

### Mechanism

Only the stored entry point may call validateUserOp (BaseAccount.sol lines 94-99). Every operation must carry a signature recovering to the stored platformSigner via the separate signature lib (lines 710-714); the payload's platform, sender and receiver signatures are checked again (lines 807-813, 840-843; 759, 764, 786, 791). With a manual wallet set at the block the signed mint and burn entry points revert (lines 126-131, 354-360, 374-380); only transfers flow. The lib recovers with plain ECDSA over the relayer's EIP-712 domain (a test key's signature returns that key) and holds no ERC-1271 selector (0x1626ba7e). Under EIP-8151 an account with real code recovers as zero unless its own code vouched earlier in the transaction; the bundler's transaction runs entry point, relayer, lib and token and never calls a signer's account, so no vouch can exist. A migrated sender's recovery gives zero and reverts; the account-level check returns 1 and the entry point refuses the operation. setPlatformSigner (lines 265-271) and setUserWalletConfig (lines 320-337) need the platform and users manager roles, both empty at the block; their admin, the default admin role (AccessControlUpgradeable.sol line 151), is held by a contract. The platform signer and all 62 stored wallet signers have no code at the block (read one by one). Each wallet is a beacon proxy to a stub that only approves this relayer: its tokens move only through the relayer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signer with code: the library has no 0x1626ba7e or 0x20c13b0b selector (libno1271, libno1271b) and the relayer's comparisons are against stored values (transplat, sendersig, receiversig).
- Ruled out: a failure at the block: the relayer is unpaused (unpaused) and the platform signer and all 62 stored wallet signers have no code (platkeycode; each wallet signer read too), so no check fails today.
- Ruled out: a gas amount fixed in the relayer: its recover helpers hand every signature to the separate library (libdeleg) and its own verification-gas cap is 500,000 (gasparam); the dossier lists no replay of a failing transaction, so no sender-gas-limits finding is claimed.
- Ruled out: mint and burn as affected signed paths: with the manual wallet set they revert in the signed path (manualwallet, manualmode, mintaa); the signed path at the block is transfers.
- Ruled out: an empty-match hazard: the stored platform signer is non-zero (platkey), so a failed recovery cannot pass as a match.
- Ruled out: funds at stake: the relayer holds 0.0157 ETH, its gas float paid to the entry point (prefund); its withdrawal function is commented out (lines 150-151).
- Ruled out: no copies: the dossier's census lists none, and this row is this address alone.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
