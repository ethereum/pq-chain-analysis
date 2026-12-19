---
id: asseteraprimarysales-f62757dd-rotate-signer-before-migrating
format: 2
title: 'Assetera: rotate a primary-sale signer''s key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer's account takes real code, and its role can be given to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  name: AsseteraPrimarySales
  code: verified
  code_url: https://etherscan.io/address/0xf58cf2421e39a572f821cddf08bdf6dce673dc74#code
  proxy_of: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant each signer's role to a new key before moving that signer's account to real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  is: contract
  bytes: 89
  says: 'the address is an 89-byte contract: the EIP-1967 proxy'
  for:
  - notes
- id: impl-slot
  storage: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  says: the proxy's implementation slot points at AsseteraPrimarySales
  for:
  - notes
- id: op-recover
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/IntentGate.sol
  line: 147
  has: address signer = ECDSA.recover(digest, signature);
  says: the settlement operator's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: op-role
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/IntentGate.sol
  line: 148
  has: if (!hasRole(SETTLEMENT_OPERATOR_ROLE, signer)) revert IntentBadSigner();
  says: the recovered address must hold the settlement operator role
  for:
  - evidence-1
  - justification
  - what
- id: kyc-role
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/gates/KycGate.sol
  lines:
  - 62
  - 63
  has: if (!hasRole(KYC_OPERATOR_ROLE, signer)) revert KycBadSigner();
  says: the compliance signature is recovered and must hold the KYC operator role
  for:
  - evidence-2
  - what
- id: fee-role
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/gates/FeeGate.sol
  lines:
  - 77
  - 78
  has: if (!hasRole(FEE_OPERATOR_ROLE, signer)) revert FeeBadSigner();
  says: the fee signature is recovered and must hold the fee operator role
  for:
  - evidence-2
  - what
- id: buyer-1271
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/IntentGate.sol
  line: 154
  has: if (!SignatureChecker.isValidSignatureNow(intent.buyer, digest, buyerSignature)) {
  says: the buyer's own signature is checked with ERC-1271 support, not ECDSA only
  for:
  - evidence-2
- id: settle-entry
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/AsseteraPrimarySales.sol
  line: 260
  has: bytes32 paramsHash = _verifyIntent(intent, intentSignature, buyerSignature);
  says: settlePrimary verifies the operator's and buyer's signatures before it moves anything
  for:
  - what
- id: redeem-entry
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/AsseteraPrimarySales.sol
  line: 384
  has: bytes32 paramsHash = _verifyRedemption(intent, intentSignature, sellerSignature);
  says: redeemPrimary verifies the operator's and seller's signatures the same way
  for:
  - what
- id: grant
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole gives a role to another account, gated on the role's admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: revokeRole takes the role away from the old account
  for:
  - notes
- id: init
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/AsseteraPrimarySales.sol
  lines:
  - 176
  - 179
  has: _grantRole(SETTLEMENT_OPERATOR_ROLE, settlementSigner);
  says: the initializer grants the admin role and the three service roles
  for:
  - notes
- id: upgrade
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/AsseteraPrimarySales.sol
  line: 579
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the same admin role can upgrade the proxy
  for:
  - notes
- id: permit
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/core/PermitRelay.sol
  line: 134
  has: try IERC20Permit(token).permit(_msgSender(), address(this), value, deadline, v, r, s) {
  says: the permit shortcut is the token's own check, and its failure is swallowed
  for:
  - notes
- id: role-admin-set
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe5f3d29fbf8cd4b379b5a8ec1437261892bf01e7d129556690f84cf7a11d2c4d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the settlement operator role's admin is the default admin role
  for:
  - action
- id: role-admin-kyc
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xdf54a8fce50b9de7187b8b9daaa3b95e6ef1bf1df5fe0a03ddea8faa73de2a10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the KYC operator role's admin is the default admin role
  for:
  - action
- id: role-admin-fee
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x8efbb70a6b43a0e337cb93750666361f6a0fe46a0aee356063f13c9b68520bb7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the fee operator role's admin is the default admin role
  for:
  - action
- id: admin-held
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5c682cfc1ffd09a1ca2c04165c34e14ab8810c0e'
  is: true
  says: the default admin role is held at the block by 0x5c68…0c0e
  for:
  - action
  - justification
- id: admin-threshold
  call: '0x5c682cfc1ffd09a1ca2c04165c34e14ab8810c0e'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin account is a multisig that needs 2 of its owners
  for:
  - notes
- id: admin-owners
  call: '0x5c682cfc1ffd09a1ca2c04165c34e14ab8810c0e'
  fn: getOwners()(address[])
  is:
  - '0xb272752c7aADCE9992118Ed4E595426367e77d39'
  - '0x3BB5f045A8254DECb5eB4c777dAc8d8698Ef8a71'
  - '0x5AD2d0Ebe451B9bC2550e600f2D2Acd31113053E'
  says: the admin multisig has three owners
  for:
  - notes
- id: signer-set-held
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe5f3d29fbf8cd4b379b5a8ec1437261892bf01e7d129556690f84cf7a11d2c4d'
  - '0x749964a0e112c29fa55448530634ba727c53efd1'
  is: true
  says: 0x7499…efd1 holds the settlement operator role at the block
  for:
  - evidence-3
- id: signer-kyc-held
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf54a8fce50b9de7187b8b9daaa3b95e6ef1bf1df5fe0a03ddea8faa73de2a10'
  - '0x4d54a843e1ad6929b4db3b7a3e9db9f1493e2729'
  is: true
  says: 0x4d54…2729 holds the KYC operator role at the block
  for:
  - evidence-3
- id: signer-fee-held
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8efbb70a6b43a0e337cb93750666361f6a0fe46a0aee356063f13c9b68520bb7'
  - '0x291e286f83f16bfafcb92d50ab1c6028bf87d537'
  is: true
  says: 0x291e…d537 holds the fee operator role at the block
  for:
  - evidence-3
- id: signer-set-code
  code: '0x749964a0e112c29fa55448530634ba727c53efd1'
  is: empty
  says: the settlement operator's account is an EOA with no code
  for:
  - notes
- id: signer-kyc-code
  code: '0x4d54a843e1ad6929b4db3b7a3e9db9f1493e2729'
  is: empty
  says: the compliance backend's account is an EOA with no code
  for:
  - notes
- id: signer-fee-code
  code: '0x291e286f83f16bfafcb92d50ab1c6028bf87d537'
  is: empty
  says: the fee service's account is an EOA with no code
  for:
  - notes
- id: paused
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - notes
- id: compliance
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: complianceRequired(uint8)(bool)
  args:
  - 1
  is: true
  says: a settlement needs the compliance attestation at the block
  for:
  - notes
- id: grants
  logs: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25795748
  to: 25795748
  count: 4
  says: the proxy was set up with four roles granted in its first block
  for:
  - evidence-3
- id: buyer-debit
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/settle/VenueSettler.sol
  line: 264
  has: currency.safeTransferFrom(intent.buyer, address(this), debit);
  says: a settlement debits the buyer's settlement currency through this router
  for:
  - evidence-1
- id: authorize
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/primary/admin/SettlementLimits.sol
  line: 216
  has: _consumeKycAndFee(party, action, 0, kycAtt, feeAtt);
  says: the settlement preamble verifies the compliance and fee attestations
  for:
  - notes
- id: permit-delegate
  source: '0xf58cf2421e39a572f821cddf08bdf6dce673dc74'
  file: src/core/PermitRelay.sol
  line: 125
  has: result = Address.functionDelegateCall(address(this), bytes.concat(data, context));
  says: permitAndCall runs its inner call in this same contract
  for:
  - notes
- id: cap-usdc
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: perTxCap(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 10000000000
  says: the admin has set a per-transaction cap for USDC
  for:
  - notes
- id: domain
  call: '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - AsseteraPrimarySales
  - '1'
  - 1
  - '0xf62757dd232dc7582a5d46f62aacdb6b739223dc'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy is initialized with the EIP-712 domain name AsseteraPrimarySales
  for:
  - notes
- id: admin-nonce
  call: '0x5c682cfc1ffd09a1ca2c04165c34e14ab8810c0e'
  fn: nonce()(uint256)
  is: 15
  says: the admin multisig has executed 15 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f62757dd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AsseteraPrimarySales 0xf62757dd, an EIP-1967 proxy whose implementation 0xf58cf242 has verified source
    read at the block: three service roles (settlement operator, compliance backend, fee service) each sign, and
    each signature is checked only by ECDSA.recover plus hasRole (IntentGate 147-148, KycGate 62-63, FeeGate 77-78).
    Each role is held by an EOA with no code at the block, so a signer account that takes real code stops counting
    until the DEFAULT_ADMIN_ROLE holder grants the role to a new key; that admin is a 2-of-3 Safe 1.4.1 and grantRole
    is callable. INFORMATIONAL, PQ-17, impact liveness. The buyer''s own signature goes through ERC-1271 and the
    permit is the token''s own check, so neither is part of this notice. One fresh refuter read the card and agreed
    with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: IntentGate.sol:147-148, KycGate.sol:62-63 and FeeGate.sol:77-78 recover the three service signers with ECDSA against roles; grantRole can rotate them and the path is open (not paused, cap set)."
  claims: "1cef420547c59a4435fc830759c62e249ffbde0255dedc1597d8043be826dc25"
related: []
---

## What happens

A primary purchase needs the settlement operator's, compliance backend's and fee service's signatures, each recovered with ECDSA and matched to a role. An account that takes real code stops recovering, though an EIP-7702 delegation still does; a settlement presenting its signature reverts.

## Evidence

- A settlement pulls the buyer's settlement currency into the router; the [verified source](https://etherscan.io/address/0xf58cf2421e39a572f821cddf08bdf6dce673dc74#code) recovers the settlement operator's signature with ECDSA and accepts only a holder of its role.
- The [compliance and fee gates](https://etherscan.io/address/0xf58cf2421e39a572f821cddf08bdf6dce673dc74#code) recover their signers and match them to roles the same way; the buyer's own signature is asked through ERC-1271, so it keeps working.
- [grantRole](https://etherscan.io/address/0xf58cf2421e39a572f821cddf08bdf6dce673dc74#code) gives a role to another key, and the three service addresses the router started with still hold theirs.

## Reviewer notes

### Mechanism

settlePrimary (AsseteraPrimarySales.sol:260) calls _verifyIntent, which recovers the operator's signature at IntentGate.sol:147 and requires hasRole(SETTLEMENT_OPERATOR_ROLE, signer) at 148; the buyer's consent is SignatureChecker.isValidSignatureNow at 154. redeemPrimary calls _verifyRedemption at 384, which repeats it at 317/318 and 323. _authorizeSettlement calls _consumeKycAndFee, so KycGate._verifyKyc recovers at KycGate.sol:62 and requires KYC_OPERATOR_ROLE at 63, and FeeGate._verifyFee recovers at FeeGate.sol:77 and requires FEE_OPERATOR_ROLE at 78. ECDSA.recover reverts when ecrecover yields no address, which EIP-8151 does for an account with real code; a 7702 delegation still recovers. grantRole (AccessControlUpgradeable.sol:143) and revokeRole (158) are gated on getRoleAdmin(role), which answers DEFAULT_ADMIN_ROLE for each service role; that role is held at the block by a Safe with three owners and threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a service signer: none. The three service recoveries compare against hasRole only; the ERC-1271 branch covers the buyer's and the seller's own consent (IntentGate.sol:154, 323).
- Ruled out: this address as implementation code never initialized: no. It is the EIP-1967 proxy (implementation slot 0xf58c…c74), initialized (eip712Domain names AsseteraPrimarySales) and not paused at the block.
- Ruled out: a service key unset or already a contract: the three role holders at the block are EOAs with no code, and each hasRole call is true.
- Ruled out: the setter unreachable: DEFAULT_ADMIN_ROLE is held at the block by a Safe with three owners, threshold 2 and nonce 15, so grantRole and revokeRole can be called.
- Ruled out: the path closed: not paused at the block, no sale end or one-time flag on either entry point, and the admin has set a USDC settlement cap.
- Ruled out: a direct path without the service signatures: none found; permitAndCall only delegates into the same entry points.
- Ruled out: rechecked-later: every signature is checked in the same call that uses it, never later.
- Ruled out: the buyer's permit shortcut: permitAndCall's permit is the token's own ecrecover and its failure is swallowed (PermitRelay.sol:134), so a buyer whose account takes real code can still approve directly; that is a separate notice.
- Ruled out: fixed gas or a replay: none. The recoveries use Solidity's built-in ecrecover, which forwards all gas, and the dossier lists no replay.
- Ruled out: the KYC attestation could also be dropped by an admin exemption (setComplianceRequired) instead of rotating that key; at the block complianceRequired is true for both actions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
