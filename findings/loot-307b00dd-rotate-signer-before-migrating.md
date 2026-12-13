---
id: loot-307b00dd-rotate-signer-before-migrating
format: 2
title: Loot claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin can replace that key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x307b00dd72a29e0828b52947a2adcd9e899167c9'
  name: Loot
  project: yuga-labs
  code: verified
  code_url: https://etherscan.io/address/0x9cbd89403dad3587d117dad9db4859486fc1bb66#code
  proxy_of: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  copies: 2
  family: f1aa25b9395605da11b1fa4753754dbd
  upgradeable: 'yes'
  admin: '0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 840
impact: liveness
action: Replace the claim signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  line: 81
  has: function claimLoot(
  says: claimLoot is the signed claim function
  for:
  - what
- id: verify
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  lines:
  - 141
  - 146
  has: return signer == keccak256(abi.encodePacked(
  says: _verify compares the stored signer with the address ECDSA recovers from the signature
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  lines:
  - 90
  - 92
  has: revert MismatchedSignature();
  says: claimLoot reverts when the signature does not recover the signer
  for:
  - evidence-1
  - what
- id: mint
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  line: 127
  has: _mintBatch(msg.sender, itemIds, itemAmounts, "");
  says: a valid claim mints the items to the caller
  for:
  - what
  - whose
- id: setsigner
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  lines:
  - 158
  - 164
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setSigner replaces the signer and is restricted to the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x307b00dd72a29e0828b52947a2adcd9e899167c9'
  slot: 453
  is: '0x000000000000000000000000155e46665a89f8282dbbea3daf5b4236250bdcdf'
  says: the signer field holds one key at the block
  for:
  - what
- id: signernocode
  code: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: oldsigner
  storage: '0x307b00dd72a29e0828b52947a2adcd9e899167c9'
  slot: 453
  is: '0x0000000000000000000000003651f47f2e710bf318d09f4a4fd09b60076d71ba'
  at: 19171243
  says: an earlier signer was set before, so the signer has been replaced
  for:
  - notes
- id: admin
  call: '0x307b00dd72a29e0828b52947a2adcd9e899167c9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26'
  says: the default admin is the Safe 0x6f8f…0c26
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x307b00dd72a29e0828b52947a2adcd9e899167c9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs two signatures
  for:
  - action
  - evidence-2
  - what
- id: safeowners
  call: '0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26'
  fn: getOwners()(address[])
  is:
  - '0xe4768efd2e2461cf263166fc96e6eaf757d996ee'
  - '0xb05ca0c3e565f746b62c5d4e71aaab8443ee50bc'
  - '0xec6b6f36bf65dc4bc962aa8ce9ccede1294e2f9f'
  - '0x86fcc53bfce4137f39cde7b09398509e6f6661f0'
  - '0x596c26313e1f8f7e584a4d44ec7763519726c292'
  says: the admin Safe has five owners
  for:
  - evidence-2
  - what
- id: impl
  storage: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  slot: 0
  is: '0x00000000000000000000000000000000000000000000000000000000000000ff'
  says: the implementation's initializers are disabled; it is not used alone
  for:
  - notes
- id: team1
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  line: 17
  has: Y u g a
  says: the source banner names Yuga
  for:
  - project
- id: team2
  source: '0x9cbd89403dad3587d117dad9db4859486fc1bb66'
  file: contracts/contracts-upgradeable/Loot.sol
  line: 18
  has: L a b s
  says: the source banner names Yuga Labs
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-307b00dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yuga Labs Loot proxy (UUPS 1.1.0): claimLoot mints only with an ECDSA signature from the stored
    signer key (slot 453, no code, nonce 0); the default admin, a 2-of-5 Safe, can swap it with setSigner (rotated
    before). Migration notice: INFORMATIONAL PQ-17 (re-rated from LOW). Its implementation 0x9cbd...bb66 has initializers
    disabled. Author and refuter agree; whether claims still run is open (no recoveries on record after block 20,190,968),
    the path stays open.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify and revert (Loot.sol:141-146, 90-92) gate claims on the stored signer; setsigner is open to the default admin, a 2-of-5 Safe"
  claims: "febbb9feb0bd3775fc509268526b71c7776378f189fd47738b8923916bc52e42"
related: []
---

## What happens

Loot mints items to a player who calls claimLoot with an ECDSA signature from one signer key kept in storage. If that key's account takes real code, every claim reverts until the admin, a 2-of-5 Safe, sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0x9cbd89403dad3587d117dad9db4859486fc1bb66#code) compares the ECDSA-recovered address with the stored signer; claimLoot reverts on a mismatch.
- [setSigner](https://etherscan.io/address/0x9cbd89403dad3587d117dad9db4859486fc1bb66#code) replaces the key and is open to the default admin, held by a [2-of-5 Safe](https://etherscan.io/address/0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26).

## Reviewer notes

### Mechanism

The proxy runs Loot 1.1.0 (UUPS). claimLoot (lines 81-103) calls _verify (lines 130-147), which hashes the caller, nonce, item ids and amounts, applies the eth_sign prefix, recovers the signer with ECDSA and compares it with the private signer field (storage slot 453, 0x155e46665a89f8282dbbea3daf5b4236250bdcdf at the block, no code, nonce 0). A mismatch reverts MismatchedSignature; then the per-caller nonce must grow, and _claimLoot mints the batch to the caller. setSigner (lines 158-164) and _authorizeUpgrade (lines 243-248) are restricted to DEFAULT_ADMIN_ROLE, whose only member is a Safe 1.3.0 with threshold 2 and 5 owners. The signer has been replaced before: slot 453 held 0x3651f47f2e710bf318d09f4a4fd09b60076d71ba at block 19,171,243.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify has none (lines 130-147).
- Ruled out: a direct path: no function other than claimLoot mints items (Loot.sol), so claims depend on the signer.
- Ruled out: a closed path: the signer is set and nonzero at the block, there is no pause, and the transfer registry allows a past claimer (isAllowedOperator true for 0x55907cf476998d2f58591c6d0a10ecbbe249a8eb).
- Ruled out: the other address with this code is the implementation 0x9cbd89403dad3587d117dad9db4859486fc1bb66, whose initializers are disabled (slot 0 is 0xff); it is not used alone.
- Ruled out: a gas fault: OpenZeppelin ECDSA calls ecrecover with all gas; no replay is listed. The study's data show no recovery by this address after block 20,190,968 (June 2024), and the latest traced calls are transfers, not claims: whether the current signer still issues claims is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
