---
id: lexchexminter-0dd1a2a8-rotate-signer-before-migrating
format: 2
title: LeXcheXMinter admin signers must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an admin signer moves to real code; the owner can then replace it, and admins can mint
  directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dd1a2a89ec172ac322b6a7a6c869180cbd0f960'
  name: LeXcheXMinter
  code: verified
  code_url: https://etherscan.io/address/0x74724dcfa62fa1b7f8337a0fba5b060b0684379d#code
  proxy_of: '0x74724dcfa62fa1b7f8337a0fba5b060b0684379d'
  copies: 2
  family: 792f79091eb4292a8feac9dcb6e0d459
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace an admin signer with updateRole before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x74724dcfa62fa1b7f8337a0fba5b060b0684379d'
  file: src/creds/lexchexMinter.sol
  line: 429
  has: address recoveredSigner = digest.recover(signature);
  says: the authority signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x74724dcfa62fa1b7f8337a0fba5b060b0684379d'
  file: src/creds/lexchexMinter.sol
  line: 432
  has: BorgAuth(auth).onlyRole(BorgAuth(auth).ADMIN_ROLE(), recoveredSigner);
  says: the recovered signer must hold at least the admin role in the auth contract
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x74724dcfa62fa1b7f8337a0fba5b060b0684379d'
  file: src/creds/lexchexMinter.sol
  line: 226
  has: ) external onlyAdmin returns (bytes32 agreementId, uint256 tokenId) {
  says: requestMintFor mints for an admin that calls it directly, with no signature
  for:
  - justification
- id: updaterole
  source: '0x74724dcfa62fa1b7f8337a0fba5b060b0684379d'
  file: src/libs/auth.sol
  lines:
  - 83
  - 89
  has: function updateRole(
  says: updateRole sets a role for any address and needs the owner role
  for:
  - action
  - evidence-2
  - justification
- id: updaterole-sel
  selector: '0xeadead5c4a6747d4959489742c143bcdb95a01c2'
  fn: updateRole(address,uint256)
  says: the deployed auth contract has updateRole
  for:
  - action
- id: admin-a
  call: '0xeadead5c4a6747d4959489742c143bcdb95a01c2'
  fn: userRoles(address)(uint256)
  args:
  - '0xb8fa82fe034dca53de30ba6bc9b571c406c2afa4'
  is: 98
  says: this signer holds the admin role
  for:
  - evidence-2
  - what
- id: admin-b
  call: '0xeadead5c4a6747d4959489742c143bcdb95a01c2'
  fn: userRoles(address)(uint256)
  args:
  - '0x3b12bfc36931155a8dc26c6636d0c888e9a3f55c'
  is: 98
  says: a second account holds the admin role
  for:
  - evidence-2
  - what
- id: owner
  call: '0xeadead5c4a6747d4959489742c143bcdb95a01c2'
  fn: userRoles(address)(uint256)
  args:
  - '0x68ab3f79622cbe74c9683aa54d7e1bbdcae8003c'
  is: 99
  says: this account holds the owner role, which updateRole requires
  for:
  - action
  - evidence-2
  - justification
- id: treasury
  call: '0x0dd1a2a89ec172ac322b6a7a6c869180cbd0f960'
  fn: treasury()(address)
  is: '0x68ab3f79622cbe74c9683aa54d7e1bbdcae8003c'
  says: the minter's treasury is the account that holds the owner role
  for:
  - evidence-2
- id: safe
  call: '0x68ab3f79622cbe74c9683aa54d7e1bbdcae8003c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the treasury is a Safe multisig, version 1.3.0
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0dd1a2a8, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LeXcheXMinter admin signers must be rotated before their accounts take real code. LeXcheXMinter mints
    investor credentials when a request carries an EIP-712 signature from an address that holds the admin role in
    its auth contract. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working.
    Have the owner replace an admin signer with updateRole before that signer''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

LeXcheXMinter mints investor credentials when a request carries an EIP-712 signature from an address that holds the admin role in its auth contract. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [requestMint](https://etherscan.io/address/0x74724dcfa62fa1b7f8337a0fba5b060b0684379d#code) recovers the authority signature and requires the signer to hold the admin role.
- [The auth contract](https://etherscan.io/address/0xeadead5c4a6747d4959489742c143bcdb95a01c2#readContract) lists two admins, and the treasury Safe as owner able to change roles.

## Reviewer notes

### Mechanism

requestMint and requestRenewal call _verifyAuthoritySignature (lexchexMinter.sol, lines 408-433): it hashes the request with EIP-712, recovers the signer with ECDSA (line 429) and calls BorgAuth.onlyRole(ADMIN_ROLE, recoveredSigner) (line 432), which passes when userRoles[signer] >= 98. No ERC-1271 branch. updateRole (auth.sol, lines 83-89) sets any address's role and needs OWNER_ROLE; at the block the treasury Safe holds it. Admin-gated functions (requestMintFor, adminMintFor, requestRenewalFor) check msg.sender, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _verifyAuthoritySignature has none (lines 408-433).
- Ruled out: no direct path: requestMintFor, adminMintFor and requestRenewalFor are onlyAdmin by msg.sender, so an admin account with real code can still call them.
- Ruled out: role adapters: roleAdapters(98) and roleAdapters(99) are the zero address, so no adapter grants the admin role.
- Ruled out: the contract holds no ETH or priced tokens at the block; mint payments go to the treasury.
- Ruled out: the only call in the last 90 days (tx 0xe7b1c0e3...) goes through the treasury Safe and recovered no signer for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
