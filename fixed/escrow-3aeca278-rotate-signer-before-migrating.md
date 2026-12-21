---
id: escrow-3aeca278-rotate-signer-before-migrating
format: 2
title: Escrow refuses treasury signers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a treasury signer or the operator moves to real code; the admin can give the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724#code
  proxy_of: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  copies: 7
  family: ce9296d1307fffa7e671431bac79b842
  upgradeable: 'yes'
  admin: '0x0b42c0b14e9d95bfa26c5e7cacbc047c3a28e4a1'
value:
  usd: 236
  whose: users
  basis: held
activity:
  txs_90d: 426
impact: liveness
action: Grant a treasury signer's or the operator's role to a new key and revoke the old one before that account
  moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/lib/SignatureLib.sol
  line: 211
  has: return ecrecover(digest, signature.v, signature.r, signature.s);
  says: every signature is recovered with ecrecover and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: group
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/lib/MultisigLib.sol
  lines:
  - 116
  - 121
  has: if ((bitmap & executiveMask) != 0) executives++;
  says: a recovered signer counts only if its stored role bit is the executive or manager group, else the call reverts
  for:
  - evidence-1
  - what
- id: batch
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  lines:
  - 785
  - 795
  has: Types.SignerGroup.TREASURY_EXECUTIVE,
  says: batchWithdrawWithTimelock checks the signatures against the treasury manager and executive groups
  for:
  - evidence-1
  - what
- id: opdep
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  lines:
  - 332
  - 343
  has: OPERATOR_ROLE,
  says: deposit reverts unless the recovered deposit signer holds the operator role
  for:
  - what
- id: thr
  call: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  fn: tokenThresholdSettings(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '14615016373309029182036848327162830196559329741570305'
  says: 'USDC: one manager and one executive signature below and above a threshold of 10,000 units (0.01 USDC)'
  for:
  - evidence-2
  - what
- id: threth
  call: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  fn: tokenThresholdSettings(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1461501637330902918203684832716283019655932542976000004311810305'
  says: 'ETH: one manager and one executive signature below and above a threshold of 0.001 ETH'
  for:
  - evidence-2
- id: grant
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 120
  - 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role to a new key and revokes it from the old one
  for:
  - action
  - evidence-3
  - justification
  - what
- id: roleadmin
  call: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf7401a2aa2d57dbee8bd296c5ac47eac2db8a2db2ff59d50c0534dc8be92dc6e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the treasury executive role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - what
- id: admin
  call: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fb8a85c827bda2128028ddcfed5da0355da7ea6'
  is: true
  says: 0x9fb8…7ea6 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admincode
  code: '0x9fb8a85c827bda2128028ddcfed5da0355da7ea6'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
- id: purpose
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  line: 23
  has: /// @notice Escrow contract to handle third-party payments
  says: the contract describes itself as an escrow for third-party payments
  for:
  - whose
- id: userdep
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  lines:
  - 395
  - 399
  has: msg.sender,
  says: depositErc20 takes the tokens from the depositing account
  for:
  - whose
- id: opwd
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  lines:
  - 1288
  - 1299
  has: OPERATOR_ROLE,
  says: withdraw pays out when the recovered withdrawal signer holds the operator role alone
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3aeca278, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / justification / severity: the EIP-8151-only replay of a real batchWithdrawWithTimelock
    reverts with a signer that has no code, so this is not purely a migration notice; a rated breaks-at-activation
    finding (probably the dispatcher''s tight gas limit) is missing; what-1 / direct-path: withdraw() pays out on
    an operator signature alone and batch_withdraw needs no signature; the card should say only the timelocked withdrawals
    need a manager and an executive (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Escrow proxy (implementation 0x1264...2724) for third-party payments: timelocked withdrawals
    recover ECDSA signatures and count a treasury manager and a treasury executive (one of each for USDC and ETH
    at the block); withdraw and deposits need an operator-role signature. No ERC-1271 path. The roles are administered
    by DEFAULT_ADMIN_ROLE, held by an account without code, which can move any role to a new key; batch_withdraw
    lets the admin or funds manager pay out without a signature, so nothing is locked. PQ-17, INFORMATIONAL (was
    LOW), impact liveness; fix: move a signer''s role to a new key before that account migrates. Refuter objections,
    both resolved by me: (1) withdraw() pays on the operator''s signature alone, not two treasury signatures: corrected
    what-1 and the mechanism, added a check of lines 1288-1299. (2) a replay reverts under EIP-8151 with nobody
    migrating: that is the sender''s gas limit, already filed as escrow-3aeca278-sender-gas-limits (PQ-18, LOW);
    named in ruled_out, not folded into this notice. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureLib:211 ecrecover and MultisigLib:116-121 count only manager/executive bits; thresholds decode to 1+1; DEFAULT_ADMIN 0x9fb8 (no code) grants and revokes roles"
  claims: "67adcc3f5a92ce9078b1d751dfe5369de9fe471cc9f8fbf379ef022ff1616bd4"
related: []
---

## What happens

Timelocked withdrawals need ECDSA signatures of a treasury manager and a treasury executive; plain withdrawals and deposits need the operator's signature. A key whose account moves to real code stops counting until the admin gives its role to another key; an EIP-7702 delegation keeps working.

## Evidence

- [batchWithdrawWithTimelock](https://etherscan.io/address/0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724#code) recovers each signature with ECDSA and counts it only for a treasury manager or executive.
- The [escrow's settings](https://etherscan.io/address/0x3aeca27812d55af8c787a4277438ea01b39a73c4#readProxyContract) make USDC and ETH withdrawals of any size need one manager and one executive signature.
- The [admin](https://etherscan.io/address/0x9fb8a85c827bda2128028ddcfed5da0355da7ea6), an account without code, grants and revokes the signer roles.

## Reviewer notes

### Mechanism

batchWithdrawWithTimelock (called by the treasury dispatch role) and withdrawWithTimelock pass each signature to MultisigLib, which recovers it with ecrecover (SignatureLib line 211) and counts it if signerBitmap marks the signer as a treasury executive or manager (MultisigLib lines 116-118); getThresholds needs, for USDC and ETH at the block, one manager and one executive signature. withdrawWithTimelock also needs an OPERATOR_ROLE signature; withdraw (lines 1269-1314) pays out on the operator's signature alone, and deposit and depositErc20 need one (Escrow lines 332-343, 375-386). The roles' admin is DEFAULT_ADMIN_ROLE; grantRole and revokeRole (AccessControl lines 120, 135) move a role to a new key, and the overridden _grantRole/_revokeRole set and clear the signer bit. At the block the contract is not paused and the admin 0x9fb8…7ea6 (an account without code, nonce 121) holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin. Scheduled withdrawals execute later without a new signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the escrow, MultisigLib and SignatureLib have none; recoverSigner returns ecrecover's result directly (SignatureLib line 211).
- Ruled out: a locked contract: batch_withdraw (Escrow line 1247), callable by the admin or funds manager, pays whitelisted tokens without any signature, so funds are not locked if signers migrate.
- Ruled out: the signers seen in the study's window, 0xe343…66de (treasury manager, bitmap 1) and 0xd111…fc47 (treasury executive, bitmap 2), have no code at the block.
- Ruled out: a re-checked signature: the treasury and operator signatures are checked in the same call that schedules or pays the withdrawal or takes the deposit.
- Ruled out: a break with nobody migrating: the replay of tx 0xc7f540c8…5ec5be reverts under EIP-8151 alone after 120,833 gas against its 122,230 limit; that is a sender's gas limit, filed on its own card escrow-3aeca278-sender-gas-limits, not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
