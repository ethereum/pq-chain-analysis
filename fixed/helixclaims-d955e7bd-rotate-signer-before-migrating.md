---
id: helixclaims-d955e7bd-rotate-signer-before-migrating
format: 2
title: HELIX claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd955e7bd8ca9f2aad391760f849cfa4ee2d80d57'
  name: HelixClaims
  code: verified
  code_url: https://etherscan.io/address/0x72f84c7a5e95176f04928360ee908c2d7091cf36#code
  proxy_of: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6dcb631d55f62274531babea6cc938971478cc52'
value:
  usd: 201
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: gated
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 180
  has: external onlyAuthorized(claims_, signature_) nonReentrant
  says: claim runs the signature check of onlyAuthorized
  for:
  - evidence-1
  - what
- id: recover
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 263
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 264
  has: require(recoveredSigner == signer, "Unauthorized claim");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 193
  has: AddressUpgradeable.sendValue(payable(account), amount);
  says: a claim pays the account its unclaimed ETH
  for:
  - what
- id: mint
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 253
  has: _mintBatch(msg.sender, ids, amounts, "");
  says: a claim mints the unclaimed items to the caller
  for:
  - what
- id: setter
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 347
  has: function setSigner(address signer_) public onlyAdmin {
  says: setSigner is restricted to admins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: contracts/HelixClaims.sol
  line: 348
  has: signer = signer_;
  says: setSigner writes the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-admin
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: '@chocolate-factory/contracts/admin-manager/AdminManagerUpgradable.sol'
  lines:
  - 28
  - 31
  has: require(isAdmin(msg.sender), "Not an admin");
  says: onlyAdmin lets only accounts marked admin call
  for:
  - action
  - evidence-2
  - what
- id: outsider
  call: '0xd955e7bd8ca9f2aad391760f849cfa4ee2d80d57'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not an admin
  says: an outsider cannot replace the signer
  for:
  - evidence-2
  - what
- id: signer-now
  call: '0xd955e7bd8ca9f2aad391760f849cfa4ee2d80d57'
  fn: signer()(address)
  is: '0xde0b3d1945898f150bacfdc9eb1b03629bdb462c'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xde0b3d1945898f150bacfdc9eb1b03629bdb462c'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0xde0b3d1945898f150bacfdc9eb1b03629bdb462c'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xd955e7bd8ca9f2aad391760f849cfa4ee2d80d57'
  fn: owner()(address)
  is: '0xa24b48663aef19f656d94d0896d92a37e303bc5b'
  says: the contract's owner at the block
  for:
  - evidence-2
- id: owner-admin
  call: '0xd955e7bd8ca9f2aad391760f849cfa4ee2d80d57'
  fn: isAdmin(address)(bool)
  args:
  - '0xa24b48663aef19f656d94d0896d92a37e303bc5b'
  is: true
  says: the owner is an admin, so it can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xa24b48663aef19f656d94d0896d92a37e303bc5b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xa24b48663aef19f656d94d0896d92a37e303bc5b'
  min: 66
  says: the owner has sent transactions, so the key is in use
  for:
  - notes
- id: proxyadmin-owner
  call: '0x6dcb631d55f62274531babea6cc938971478cc52'
  fn: owner()(address)
  is: '0xa24b48663aef19f656d94d0896d92a37e303bc5b'
  says: the same owner controls the proxy's admin contract, which can upgrade the code
  for:
  - notes
- id: no-1271
  bytecode: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector, so it never asks a signer with code
  for:
  - notes
- id: no-legacy-1271
  bytecode: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: all-gas
  source: '0x72f84c7a5e95176f04928360ee908c2d7091cf36'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all remaining gas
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
- who: r-d955e7bd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HelixClaims proxy of 0x72f84c7a: claims need an ECDSA signature from the stored signer (no code);
    the owner, a live admin, can replace it with setSigner, and there is no other claim path. Holds 0.111 ETH. INFORMATIONAL
    PQ-17 migration notice; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim's onlyAuthorized requires ECDSA recover == stored signer (HelixClaims.sol:263-264); setSigner is onlyAdmin (347-348), owner is admin; node checks ok; no 1271, twin or other card"
  claims: "e615cd4f010835041009d4163ae970f54a2bb4907456bf32d15983be8cadb848"
related: []
---

## What happens

This contract pays ETH and mints items to holders on claims signed with ECDSA by one stored signer key. If that key's account takes real code, claims stop until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x72f84c7a5e95176f04928360ee908c2d7091cf36#code) recovers the signature with ECDSA and requires the stored signer, an account without code at the block.
- [setSigner](https://etherscan.io/address/0x72f84c7a5e95176f04928360ee908c2d7091cf36#code) replaces the signer; only admins call it, and the [owner](https://etherscan.io/address/0xa24b48663aef19f656d94d0896d92a37e303bc5b) is one.

## Reviewer notes

### Mechanism

claim (HelixClaims.sol, lines 176-255) runs the onlyAuthorized modifier (lines 257-266): it hashes the claims as EIP-712 typed data, recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas, and requires the result to equal the stored signer. The body then pays the account its unclaimed ETH (sendValue) and mints the unclaimed ERC-1155 items to the caller. setSigner (lines 347-349) writes the signer and is onlyAdmin: the AdminManager mapping, which setAdminPermissions (admin-only) changes. At the block the signer is 0xde0b...462c, an account with no code and nonce 0; the owner 0xa24b...bc5b is an admin, an account with no code and nonce 66, and also owns the proxy's ProxyAdmin 0x6dcb...cc52, so it can also upgrade the code. Under EIP-8151 a signer whose account takes real code recovers to nothing, every claim reverts with 'Unauthorized claim', and the ETH held stays until an admin sets a new signer or the ProxyAdmin owner upgrades.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the implementation's bytecode holds neither 0x1626ba7e nor the legacy 0x20c13b0b, and the modifier compares the recovered address directly.
- Ruled out: A failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so no gas amount is fixed in the code.
- Ruled out: Key state: the signer is set, has no code and has nonce 0; a key that never sent a transaction is presumed live, and the admin can replace it.
- Ruled out: The claim function's tx.origin == msg.sender gate (line 181) concerns claimers, not the signer, and is not a finding on its own.
- Ruled out: Copies: the dossier lists no other address running this code; this card is about this proxy and its own storage.

### Questions

- Was claim called in the 90 days before block 26,438,999? The dossier has no activity leads for this row, and a narrow log read of the last 2,000 blocks found no ERC-1155 transfers from this address, which does not settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
