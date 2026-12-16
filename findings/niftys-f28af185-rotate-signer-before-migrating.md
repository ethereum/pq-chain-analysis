---
id: niftys-f28af185-rotate-signer-before-migrating
format: 2
title: Niftys signed mints stop if a signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the admins can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  name: Niftys
  project: niftys
  code: verified
  code_url: https://etherscan.io/address/0xf28af1858b35580274d4aa4229bb294e905ec0bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  file: contracts/v2/NiftysERC721A.sol
  lines:
  - 96
  - 99
  has: return hasRole(SIGNER, signer);
  says: the recovered signer of the mint data is accepted only if it holds the SIGNER role
  for:
  - evidence-1
  - justification
  - what
- id: signedmint
  source: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  file: contracts/v2/NiftysERC721A.sol
  lines:
  - 120
  - 133
  has: if (validateSignature(to, quantity, nonce, expires, sig) == false) revert Unauthorized();
  says: authorizedMint mints to the named address only with a valid signer signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: directmint
  source: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  file: contracts/v2/NiftysERC721A.sol
  line: 102
  has: function mint(address to, uint256 quantity) external isMinter whenNotPaused {
  says: MINTER holders mint without a signature
  for:
  - what
- id: grant
  source: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 129
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the SIGNER role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin1
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: true
  says: 0x66fa...a771 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin2
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: true
  says: 0x5323...a391 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin1code
  code: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: empty
  says: the first admin has no code
  for:
  - evidence-2
- id: admin2code
  code: '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: empty
  says: the second admin has no code
  for:
  - evidence-2
- id: admin1nonce
  nonce: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  min: 205
  says: the first admin has sent transactions
  for:
  - notes
- id: admin2nonce
  nonce: '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  min: 9
  says: the second admin has sent transactions
  for:
  - notes
- id: nosigner1
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: false
  says: the first admin does not hold SIGNER
  for:
  - what
- id: nosigner2
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: false
  says: the second admin does not hold SIGNER
  for:
  - what
- id: deploygrants
  logs: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - null
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  from: 15690518
  to: 15692517
  count: 0
  says: no SIGNER grant in the deployment window
  for:
  - notes
- id: paused
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: team
  call: '0xf28af1858b35580274d4aa4229bb294e905ec0bf'
  fn: contractURI()(string)
  is: https://api.niftys.com/v1/public/metadata/ethereum/0xf28af1858b35580274d4aa4229bb294e905ec0bf
  says: the contract's metadata is served by Niftys' own API
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f28af185, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/key-state: the signed-mint path has never been used (both tokens were minted by direct
    mint() from 0x66fa...) and no SIGNER holder is known, so the card must say signed mints are dormant and that
    the admins could reopen them by granting SIGNER, not describe a live signer (the card was edited after this
    answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Niftys mints on an approval signed with ECDSA by a holder of its SIGNER role; no ERC-1271 path.
    The two admins (live accounts) administer the role, so it breaks only if a signer migrates unprepared: a migration
    notice, PQ-17 INFORMATIONAL (was LOW), a candidate. Correction after the card check: the card now says outright
    that whether anyone holds SIGNER is not established (neither admin does). Open question: an explorer''s log
    index shows no SIGNER grant since deployment (all RoleGranted logs at block 15,690,518), but the span is too
    wide for a re-runnable log check, so the card does not call signed minting dormant.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignature (NiftysERC721A.sol:96-99) accepts only a SIGNER holder via ecrecover; getRoleAdmin(SIGNER)=0x00, held by two codeless admins with nonces 205 and 9; not paused"
  claims: "23d78edaec89da63d084319bf068051f58d8ce37ef25b8c02c4a16457a0e1cbd"
related: []
---

## What happens

This NFT contract mints on an approval signed with ECDSA by a holder of its signer role. A signer whose account moves to real code is refused; EIP-7702 delegations still work. Whether anyone holds the signer role is not established; neither admin does, and they can grant it. Minters mint directly.

## Evidence

- The [verified source](https://etherscan.io/address/0xf28af1858b35580274d4aa4229bb294e905ec0bf#code) recovers the mint approval's signer and accepts it only if it holds the signer role.
- Two [admin accounts](https://etherscan.io/address/0xf28af1858b35580274d4aa4229bb294e905ec0bf#readContract) without code can grant and revoke the signer role.

## Reviewer notes

### Mechanism

authorizedMint (NiftysERC721A.sol, lines 120-133, whenNotPaused) calls validateSignature (lines 89-100), which hashes (chain id, this address, to, quantity, nonce, expires), applies the eth-signed-message prefix, recovers the signer with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 170) and returns hasRole(SIGNER, signer). There is no ERC-1271 branch. The SIGNER role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), held at the block by 0x66fa...a771 (deployer, nonce 205, no code) and 0x5323...a391 (constructor global admin, nonce 9, no code); either can grantRole/revokeRole SIGNER. mint and mintBatch (lines 102-118) let MINTER holders mint without a signature. The contract is not paused; maxIssuance is 0 (no cap); 2 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature has none (lines 89-100).
- Ruled out: a proxy or upgrade path: not a proxy; the scaffold found no upgrade function.
- Ruled out: a pause or cap closing the path: paused() is false and maxIssuance is 0, so no cap is set.
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: the two admins holding the signer role themselves: hasRole(SIGNER) is false for both.

### Questions

- Does any account hold the SIGNER role at block 26,438,999? Neither admin holds it, and an explorer's log index shows no SIGNER grant since deployment (only DEFAULT_ADMIN and two other roles, all at block 15,690,518); a RoleGranted scan with topic 0x2aeb38be...ca40 up to the block would settle it. If nobody holds it, signed minting is dormant until an admin grants the role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
