---
id: gobridgemanager-v1-6ce6bd25-rotate-signer-before-migrating
format: 2
title: GoBridge quote signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a quote signer moves to real code; the admin Safe can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  name: GoBridgeManager_V1
  code: verified
  code_url: https://etherscan.io/address/0x6ce6bd25510cc27a131f80e626e8c2ea19f80028#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the ops admin role to a new quote key with setOPSAdmin before moving the current signer's account
  to real code.
evidence_level: source
checks:
- id: quote
  source: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  file: src/GoBridgeManager_V1.sol
  line: 265
  has: _verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);
  says: initiateBridge checks the signed fee quote
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  file: src/GoBridgeManager_V1.sol
  line: 459
  has: address signer = ECDSA.recover(digest, q.signature);
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  file: src/GoBridgeManager_V1.sol
  line: 460
  has: if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();
  says: the recovered signer must hold the ops admin role
  for:
  - evidence-1
  - justification
  - what
- id: setops
  source: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  file: src/GoBridgeManager_V1.sol
  lines:
  - 162
  - 165
  has: function setOPSAdmin(address setter, bool allow) external onlyRole(DEFAULT_ADMIN_ROLE) { if (allow) _grantRole(OPS_ADMIN_ROLE,
    setter);
  says: the default admin grants or revokes the ops admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: true
  says: the Safe 0xa251...6977 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  call: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  fn: setOPSAdmin(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: ''
  says: a call of setOPSAdmin from the admin Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: safeowners
  call: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  fn: getThreshold()(uint256)
  is: 1
  says: the admin Safe needs one owner signature
  for:
  - notes
- id: ops
  call: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064'
  - '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: true
  says: 0x4fcf...d550 holds the ops admin role
  for:
  - what
- id: deleg
  code: '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the ops admin 0x4fcf...d550 is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: paused
  call: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  fn: paused()(bool)
  is: true
  says: the bridge is paused at the block
  for:
  - what
- id: unpause
  source: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  file: src/GoBridgeManager_V1.sol
  line: 233
  has: function unpause() external onlyRole(GUARDIAN_ROLE) { _unpause(); }
  says: the guardian can unpause
  for:
  - what
- id: unpausecall
  call: '0x6ce6bd25510cc27a131f80e626e8c2ea19f80028'
  fn: unpause()()
  from: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: ''
  says: a call of unpause from the guardian Safe succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6ce6bd25, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): GoBridgeManager v1 starts a transfer only with a fee quote
    signed by an ops-admin-role key (plain ECDSA, no ERC-1271); the admin Safe can setOPSAdmin (passes at the block).
    Paused, but the guardian Safe can unpause, so dormant not closed. The known quote signer has an EIP-7702 delegation.
    Holds /bin/bash. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "e63ae609a3b68226750c050f07b4e0068fef2296478ed1be4985626bace52708"
related: []
---

## What happens

Starting a transfer here needs a fee quote signed with ECDSA by an account that holds the ops admin role. If that account moves to real code, its quotes stop counting; the current signer's EIP-7702 delegation keeps working. The bridge is paused at this block; its guardian Safe can unpause it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6ce6bd25510cc27a131f80e626e8c2ea19f80028#code) recovers the quote signer with ECDSA and requires the ops admin role.
- The [admin Safe](https://etherscan.io/address/0xa251901e8b9a88df46ce1e69ba0f5f6891206977) can grant or revoke the ops admin role with setOPSAdmin.

## Reviewer notes

### Mechanism

initiateBridge (whenNotPaused, line 249) calls _verifyFeeQuote (line 265), which hashes the quote with EIP-712, recovers the signer with ECDSA.recover (line 459, OpenZeppelin, the ecrecover builtin with all gas) and reverts unless the signer holds OPS_ADMIN_ROLE (line 460). There is no ERC-1271 branch. setOPSAdmin (lines 162-165, DEFAULT_ADMIN_ROLE) grants or revokes OPS_ADMIN_ROLE. At block 26,438,999 the default admin, guardian and an ops admin is 0xa251...6977, a Safe with threshold 1; 0x4fcf...d550 holds OPS_ADMIN_ROLE and is an account with an EIP-7702 delegation. A call of setOPSAdmin from the Safe succeeds at the block. The contract is paused; unpause (line 233, GUARDIAN_ROLE) called from the Safe succeeds at the block. finalizeBridge, the destination leg, takes no signature: it is gated by the Reactive callback sender and rvm id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a quote signer with code: _verifyFeeQuote has none (lines 458-460).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: a signature checked later by another party: the quote is checked in the same call that uses it, so this is a notice, not a rated issue.
- Ruled out: the user's Permit2 signature: it is checked by Permit2, a separate contract, not here; native ETH needs no permit.
- Ruled out: the Safe's own owner moving to real code is a question for a Safe card, not this one.
- Ruled out: a closed path: the pause can be lifted by the guardian Safe, so the signed path is paused, not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
