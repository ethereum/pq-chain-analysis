---
id: pledgesignature-c9104dc2-rotate-signer-before-migrating
format: 2
title: 'PledgeSignature copy: a signer whose account takes real code can''t approve'
status: confirmed
severity: INFORMATIONAL
justification: Pledges need a signer-role key's approval; one whose account takes real code fails until the admin
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  name: PledgeSignature
  code: verified
  code_url: https://etherscan.io/address/0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give the signer role only to keys without code, and replace a key before its account takes real code.
evidence_level: source
checks:
- id: pay
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  lines:
  - 145
  - 152
  has: IERC20(paymentToken).safeTransferFrom(msg.sender, address(this), spentAmount);
  says: pledgeWithSignature takes the user's ETH or ERC-20 payment into the contract
  for:
  - what
- id: pledge
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  lines:
  - 125
  - 137
  has: revert InvalidSignature();
  says: pledgeWithSignature reverts unless the approval signature checks out
  for:
  - what
- id: verify
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  line: 206
  has: address signer = digest.recover(signature);
  says: the EIP-712 approval is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: role
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  line: 209
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: role-name
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  line: 21
  has: bytes32 public constant SIGNER_ROLE = keccak256("SIGNER_ROLE");
  says: SIGNER_ROLE is keccak256 of "SIGNER_ROLE"
  for:
  - notes
- id: role-hash
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE is 0xe2f4…5f70
  for:
  - notes
- id: zero
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover becomes an InvalidSignature error
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 171
  - 173
  has: revert ECDSAInvalidSignature();
  says: that error reverts with ECDSAInvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 91
  - 94
  has: _throwError(error, errorArg);
  says: recover throws on any recovery error
  for:
  - notes
- id: no-1271
  bytecode: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: admin
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  is: 'true'
  says: 0x57c4…d422 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: admin-code
  code: '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  is: 76
  says: the admin account has sent 76 transactions by the block
  for:
  - what
- id: admin-nonce-then
  nonce: '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  at: 23848027
  is: 48
  says: it had sent 48 the block before this contract was deployed, so it has kept sending since
  for:
  - what
- id: roleadmin
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - what
- id: grant
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes it
  for:
  - action
- id: paused
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: native
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: whitelistedTokens(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'true'
  says: ETH payments are enabled
  for:
  - notes
- id: withdraw
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  lines:
  - 328
  - 336
  has: function withdraw(address token, uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin withdraws any ETH or token the contract holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  is: '0'
  says: the contract holds no USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  is: '0'
  says: the contract holds no USDT
  for:
  - notes
- id: deadline
  source: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  file: src/PledgeSignature.sol
  line: 116
  has: if (block.timestamp > deadline) revert SignatureExpired();
  says: an approval expires at its deadline
  for:
  - notes
- id: old-sel
  selector: '0xe0ed409c0071a9350044554d130737314b6de680'
  fn: pledgeWithSignature(address,uint256,uint256,uint256,string,uint256,bytes)
  says: 0xe0ed…e680 also has pledgeWithSignature
  for:
  - notes
- id: old-code
  code: '0xe0ed409c0071a9350044554d130737314b6de680'
  bytes: 10587
  says: 0xe0ed…e680 runs other code (10,587 bytes against 7,688 here)
  is: contract
  for:
  - notes
- id: old-admin
  call: '0xe0ed409c0071a9350044554d130737314b6de680'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  is: 'true'
  says: the same account holds DEFAULT_ADMIN_ROLE there
  for:
  - notes
- id: old-tx
  tx: '0x86288309f5ac691cdc93900b6fa61620e176fa9a7595566314f059f935d4936f'
  to: '0xe0ed409c0071a9350044554d130737314b6de680'
  ok: true
  says: that account called withdraw on 0xe0ed…e680 at block 26,220,301
  for:
  - notes
- id: admin-not-signer
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x57c4f9f8772c86c404dec1fb0390ea53c78fd422'
  is: 'false'
  says: the admin account does not hold SIGNER_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: old-signer-here
  call: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xb36a162cc0a18e958ebe87bb4f6ed1e4bb6d65f8'
  is: 'false'
  says: the older copy's signer 0xb36a…65f8 does not hold SIGNER_ROLE here
  for:
  - justification
  - what
- id: old-signer
  call: '0xe0ed409c0071a9350044554d130737314b6de680'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xb36a162cc0a18e958ebe87bb4f6ed1e4bb6d65f8'
  is: 'true'
  says: 0xb36a…65f8 holds SIGNER_ROLE on the older copy
  for:
  - notes
- id: old-paused
  call: '0xe0ed409c0071a9350044554d130737314b6de680'
  fn: paused()(bool)
  is: 'false'
  says: the older copy is not paused
  for:
  - notes
- id: grants-1
  logs: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 23848028
  to: 23850027
  count: 0
  says: no SIGNER_ROLE grant in the first 2,000 blocks from deployment
  for:
  - notes
- id: grants-2
  logs: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 23850028
  to: 23852027
  count: 0
  says: nor in the next 2,000 blocks
  for:
  - notes
- id: deployed
  code: '0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e'
  at: 23848027
  is: empty
  says: the contract did not exist before block 23,848,028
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
- who: r-c9104dc2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PledgeSignature 0xc910: a pledge needs an EIP-712 approval recovered by OZ ECDSA from a SIGNER_ROLE
    holder (zero recovery reverts ECDSAInvalidSignature; no ERC-1271). Dormant and never configured: the constructor
    grants only the admin role, neither the admin nor the older copy''s signer 0xb36a holds SIGNER_ROLE, and the
    admin''s 27 txs since deployment never touched it; the live admin could start it by granting the role. The older
    copy 0xe0ed (already a finding) is the one in use. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected
    that the card presumed a current signer; the author rewrote it as a dormant, unstarted copy, and the refuter
    then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm signer-role ECDSA approvals, zero-recovery rejection, live admin rotation, and unpaused ETH pledges; no duplicate is listed."
  claims: "dc3430de3920ac7d344a0032873807a90851c00974a5531a1d3c06ad0e2abc67"
related: []
---

## What happens

This pledge copy takes payments only with an approval from a holder of its signer role; neither its admin nor the older copy's signer holds that role here. Its live admin grants and revokes the role; approvals from a signer whose account takes real code fail until it is replaced.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xc9104dc2afea2b971c7aeaaf0667dc32a67c607e#code) recovers the approval with ECDSA and requires SIGNER_ROLE; a zero recovery reverts.
- [0x57c4…d422](https://etherscan.io/address/0x57c4f9f8772c86c404dec1fb0390ea53c78fd422), an account without code, holds the admin role that grants SIGNER_ROLE but not SIGNER_ROLE itself.

## Reviewer notes

### Mechanism

pledgeWithSignature (lines 102-165) is payable and whenNotPaused. It checks the deadline, the payment token's whitelist and the UUID, then _verifySignature (lines 180-210) builds the EIP-712 Pledge digest over the caller, payment, amounts, UUID hash, deadline and the caller's nonce, recovers it with OpenZeppelin ECDSA 5.1 recover and returns hasRole(SIGNER_ROLE, signer). On false it reverts InvalidSignature; on success it bumps the caller's nonce and takes the ETH (msg.value must equal spentAmount) or pulls the ERC-20. Under EIP-8151 a signer account with real code makes ecrecover return zero; tryRecover turns that into RecoverError.InvalidSignature and recover reverts ECDSAInvalidSignature(), so that signer's approvals fail and pledges need another SIGNER_ROLE key. There is no ERC-1271 branch. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held at the block by 0x57c4…d422 (no code, nonce 48 before deployment and 76 at the block), which can grant and revoke the role through AccessControl. At the block neither the admin nor the older copy's signer 0xb36a…65f8 holds SIGNER_ROLE here, and no SIGNER_ROLE grant is logged in blocks 23,848,028 to 23,852,027; other holders were not listed. The contract is not paused and accepts ETH; USDC and USDT are not whitelisted. It holds no ETH, USDC or USDT; the admin's withdraw takes out whatever it holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a signature rechecked later: an approval expires at its deadline (line 116), and the admin can revoke the signer or pause without migrating; the user pays only when the approval is used, so this stays a notice.
- Ruled out: a fixed gas amount: recovery is the Solidity ecrecover builtin with all gas (ECDSA.sol, line 148).
- Ruled out: a closed path: the contract is not paused and ETH payments are enabled, and the admin 0x57c4…d422 (no code, nonce 48 before deployment, 76 at the block) can still grant SIGNER_ROLE, so the path is not closed.
- Ruled out: the copy in use: the older 0xe0ed409c0071a9350044554d130737314b6de680 runs other code (10,587 bytes) with pledgeWithSignature; at the block it is not paused, 0xb36a…65f8 holds its SIGNER_ROLE, the same admin holds its admin role and withdrew from it at block 26,220,301. It has its own card; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
