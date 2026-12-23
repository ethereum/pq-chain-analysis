---
id: appognft721-be5edd70-rotate-signer-before-migrating
format: 2
title: Mint stops if the owner moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the owner account takes real code, and the owner can transfer ownership first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  name: APPOGNFT721
  code: verified
  code_url: https://etherscan.io/address/0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new account before moving the current owner account to real code.
evidence_level: source
checks:
- id: mintfn
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 78
  - 82
  has: ) external virtual returns (uint256 _tokenId) {
  says: mint is external and has no role or owner gate on its entry
  for:
  - what
- id: mint
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 78
  - 94
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint verifies an owner signature through verifySign and mints the token to the caller
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 156
  - 179
  has: owner == ecrecover(
  says: verifySign recovers the signer with ecrecover and requires it to equal the stored owner
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rotate
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 54
  - 68
  has: owner = newOwner;
  says: transferOwnership sets owner to the new address and moves ADMIN_ROLE to it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotategate
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  line: 56
  has: onlyRole("ADMIN_ROLE")
  says: only an ADMIN_ROLE holder can call transferOwnership
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: owner()(address)
  is: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  says: the stored owner address at the block
  for:
  - evidence-2
- id: adminrole
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: true
  says: the owner holds ADMIN_ROLE
  for:
  - action
  - evidence-2
  - what
- id: transfercall
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: transferOwnership(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: true
  says: a call from the owner to transferOwnership succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: minttransfer
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 96
  - 112
  has: function mintAndTransfer(
  says: mintAndTransfer mints without an owner signature
  for:
  - notes
- id: oprole
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  line: 101
  has: onlyRole("OPERATOR_ROLE")
  says: mintAndTransfer is restricted to OPERATOR_ROLE
  for:
  - notes
- id: oproleowner
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: false
  says: the owner does not hold OPERATOR_ROLE
  for:
  - notes
- id: defaultadmin
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: false
  says: the owner does not hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: roleadmin
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: ADMIN_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: supply
  call: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted
  for:
  - notes
- id: ctor
  source: '0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155'
  file: contracts/GoMVBNFT721.sol
  lines:
  - 48
  - 49
  has: _setupRole("ADMIN_ROLE", msg.sender);
  says: the constructor grants ADMIN_ROLE and OPERATOR_ROLE and no DEFAULT_ADMIN_ROLE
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
- who: r-be5edd70, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): AppogNFT721''s owner-signed mint path recovers
    the stored owner with ECDSA and works today, but stops if the owner account takes real code until ownership
    is transferred to a new key. transferOwnership replaces the owner (the owner holds ADMIN_ROLE and a simulated
    call succeeds); the owner has no code at the block; an EIP-7702 delegation still recovers. mintAndTransfer mints
    without a signature but needs OPERATOR_ROLE, which the owner does not hold. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show mint recovers ecrecover signer compared with stored owner; owner has ADMIN_ROLE and can transferOwnership; no ERC-1271."
  claims: "35a806e3522a1da145dce2d6619def983b4823985073d9fb27ae47575d21b238"
related: []
---

## What happens

Any caller can mint a token with a signature from the owner. The contract recovers the signer with ECDSA and compares it with the stored owner. If the owner account takes real code, recovery returns nothing and signed minting fails until ownership is transferred; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xbe5edd70ef9dd58764b33a6e372f5999d4fe9155#code) recovers the signer with ECDSA in verifySign and requires it to equal the stored owner.
- [The owner](https://etherscan.io/address/0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476) holds ADMIN_ROLE and can call transferOwnership to replace the signing key.
- [The owner account](https://etherscan.io/address/0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476) has no code at the block, so the signed mint works today.

## Reviewer notes

### Mechanism

mint (GoMVBNFT721.sol lines 78-94) is external with no access modifier: it marks the nonce used, calls verifySign with msg.sender and mints the token to the caller. verifySign (lines 156-179) hashes this contract, the caller, the token URI and the nonce, recovers the signer with ecrecover and requires it to equal the stored owner. owner is set in the constructor and replaced by transferOwnership (lines 54-68), which only an ADMIN_ROLE holder can call; it revokes ADMIN_ROLE from the old owner and grants it to the new owner. At block 26,438,999 the owner holds ADMIN_ROLE and has no code, and a call from it to transferOwnership succeeds. mintAndTransfer mints without a signature but is restricted to OPERATOR_ROLE, which the owner does not hold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 fallback: verifySign compares ecrecover directly with owner (lines 164-178).
- Ruled out: no fixed gas amount: verifySign calls ecrecover directly without a gas cap, so nothing fails on activation day; the signature is checked in the same call that mints it, so no earlier party relies on it across transactions.
- Ruled out: the owner account has no code at the block and the contract has minted one token (totalSupply 1), so the signed mint path is live; the row's activity data shows no calls in the 90 days to the block.
- Ruled out: mintAndTransfer needs OPERATOR_ROLE, which the owner does not hold, so it is not a direct minting path for the owner.
- Ruled out: grantRole and revokeRole need DEFAULT_ADMIN_ROLE, which the owner does not hold; the constructor grants only ADMIN_ROLE and OPERATOR_ROLE. The owner's setter is transferOwnership, and a call from the owner to it succeeds at the block.
- Ruled out: the contract is not a proxy and is not upgradeable; this address is the one in use (one token minted, totalSupply 1).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
