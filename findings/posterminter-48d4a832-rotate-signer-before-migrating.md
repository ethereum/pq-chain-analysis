---
id: posterminter-48d4a832-rotate-signer-before-migrating
format: 2
title: Deca poster mints stop when the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the admin replaces the key by a plain call, and the money is the operator''s
  own.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  name: PosterMinter
  project: deca
  code: verified
  code_url: https://etherscan.io/address/0x48d4a832f975f0411e6788d86fc9014b42c22de9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the RoleAuthority's admin grant the PosterSigner role to a fresh key and revoke the old one before
  the signing account takes real code.
evidence_level: source
checks:
- id: payable
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 113
  - 117
  has: external payable nonReentrant
  says: mint is a payable function the buyer calls with its payment
  for:
  - justification
  - what
- id: payablefirst
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 61
  - 66
  has: external payable nonReentrant
  says: mintFirst is payable too and sets a custom mint period
  for:
  - notes
- id: rolegate
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 227
  - 229
  has: roleAuthority.isPosterSigner(signer)
  says: the signer named in the call must hold the PosterSigner role, else the mint reverts
  for:
  - evidence-1
  - what
- id: recover
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 249
  - 249
  has: signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(messageHash), signature)
  says: the signature must recover exactly the signer named in the call
  for:
  - evidence-1
  - what
- id: pureverify
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 244
  - 250
  has: internal pure returns (bool)
  says: the recovery and comparison run in a pure function that runs no account's code
  for:
  - justification
- id: ecgas
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: ECDSA.sol
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with no gas amount set and throws on an empty answer
  for:
  - notes
- id: ownermint
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 173
  - 186
  has: if (!ownerMint) {
  says: an owner mint pays no fee recipients, so its price stays on the minter
  for:
  - whose
- id: project
  source: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  file: contracts/deca-posters/PosterMinter.sol
  lines:
  - 14
  - 15
  has: mints Deca Posters
  says: the verified source names the Deca Posters project
  for:
  - project
- id: signercode
  code: '0x46bf170dfeb05481c30ce81c2e1ebcd40cac9a9a'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-3
  - what
- id: signernonce
  nonce: '0x46bf170dfeb05481c30ce81c2e1ebcd40cac9a9a'
  is: 0
  says: the signing key has never sent a transaction; it is presumed live
  for:
  - notes
- id: role
  call: '0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd'
  fn: isPosterSigner(address)(bool)
  args:
  - '0x46bf170dfeb05481c30ce81c2e1ebcd40cac9a9a'
  is: true
  says: the key that signed its mints holds the PosterSigner role at the block
  for:
  - action
  - evidence-3
  - what
- id: minterrole
  call: '0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd'
  fn: isPosterMinter(address)(bool)
  args:
  - '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  is: true
  says: the minter is still allowed to mint posters at the block
  for:
  - what
- id: getsroleadmin
  call: '0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x75460cd2438507cebf24e9a86fea7b45050b8d0e9c1cf28be33420594068f0e5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the PosterSigner role's admin is the default admin role
  for:
  - action
  - justification
- id: dadmin
  call: '0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd'
  fn: defaultAdmin()(address)
  is: '0xc930007c180c322c7923b4967838e6ee8de5e0e2'
  says: the RoleAuthority's default admin at the block
  for:
  - action
  - justification
- id: admincode
  code: '0xc930007c180c322c7923b4967838e6ee8de5e0e2'
  is: empty
  says: the default admin is a key account with no code
  for:
  - action
- id: adminnonce
  nonce: '0xc930007c180c322c7923b4967838e6ee8de5e0e2'
  min: 1
  says: the default admin has sent transactions
  for:
  - notes
- id: raimpl
  storage: '0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bfb096e5c808de69af3362a1e97000aa39eed9fb'
  says: the RoleAuthority proxy runs the implementation the role source is read from
  for:
  - notes
- id: grantfn
  source: '0xbfb096e5c808de69af3362a1e97000aa39eed9fb'
  file: AccessControlUpgradeable.sol
  lines:
  - 151
  - 151
  has: onlyRole(getRoleAdmin(role))
  says: granting a role needs the role's admin role
  for:
  - action
  - justification
- id: raactor
  source: '0xbfb096e5c808de69af3362a1e97000aa39eed9fb'
  file: contracts/auth/RoleAuthority.sol
  lines:
  - 118
  - 119
  has: return hasRole(POSTER_SIGNER_ROLE, account);
  says: isPosterSigner is the PosterSigner role's membership
  for:
  - notes
- id: firstperiod
  source: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  file: contracts/deca-posters/PosterInfo.sol
  lines:
  - 79
  - 81
  has: posterExpiryTimestamp[_tokenId] = _mintEndsAt;
  says: a poster's mint period is set once, at its first signed mint
  for:
  - what
- id: v2tx
  tx: '0xb65175213722f4035dc3cb86a0ca117f77c4626151663849a2ade5ecdc7cdea7'
  to: '0xde323db6d78a4e3b697192dbc4ed9dffbb8eca19'
  ok: true
  says: a real mint through the successor minter contract succeeded
  for:
  - notes
- id: v2src
  source: '0xde323db6d78a4e3b697192dbc4ed9dffbb8eca19'
  file: PosterMinterV2.sol
  lines:
  - 883
  - 883
  has: contract PosterMinterV2 is IPosterMinterV2, ReentrancyGuard {
  says: the successor minter's verified source names it PosterMinterV2
  for:
  - notes
- id: lastmint
  tx: '0x8448b3701547c4dca7da95618ecaa357e1f99ffa6d1f43bb693fa447184c6dc7'
  to: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  ok: true
  says: a real mint to this minter at block 18473607 succeeded
  for:
  - evidence-2
- id: omtx
  tx: '0x02b0e68279140f72923fca10b128658d62e8fd1ecb810cf283959b7d39a5e305'
  to: '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  ok: true
  says: a real owner mint to this minter succeeded
  for:
  - whose
- id: heldeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48d4a832f975f0411e6788d86fc9014b42c22de9'
  is: '100000000000000000'
  says: the minter holds 0.1 ETH at the block
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: period0
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000000'
  is: false
  says: poster 1696960627521000000's mint period has elapsed at the block
  for:
  - what
- id: period1
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000001'
  is: false
  says: poster 1696960627521000001's mint period has elapsed at the block
  for:
  - what
- id: period2
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000002'
  is: false
  says: poster 1696960627521000002's mint period has elapsed at the block
  for:
  - what
- id: period3
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000003'
  is: false
  says: poster 1696960627521000003's mint period has elapsed at the block
  for:
  - what
- id: period4
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000005'
  is: false
  says: poster 1696960627521000005's mint period has elapsed at the block
  for:
  - what
- id: period5
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000008'
  is: false
  says: poster 1696960627521000008's mint period has elapsed at the block
  for:
  - what
- id: period6
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000009'
  is: false
  says: poster 1696960627521000009's mint period has elapsed at the block
  for:
  - what
- id: period7
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000010'
  is: false
  says: poster 1696960627521000010's mint period has elapsed at the block
  for:
  - what
- id: period8
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000011'
  is: false
  says: poster 1696960627521000011's mint period has elapsed at the block
  for:
  - what
- id: period9
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1696960627521000012'
  is: false
  says: poster 1696960627521000012's mint period has elapsed at the block
  for:
  - what
- id: period10
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000000'
  is: false
  says: poster 1697324945482000000's mint period has elapsed at the block
  for:
  - what
- id: period11
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000001'
  is: false
  says: poster 1697324945482000001's mint period has elapsed at the block
  for:
  - what
- id: period12
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000002'
  is: false
  says: poster 1697324945482000002's mint period has elapsed at the block
  for:
  - what
- id: period13
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000003'
  is: false
  says: poster 1697324945482000003's mint period has elapsed at the block
  for:
  - what
- id: period14
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000004'
  is: false
  says: poster 1697324945482000004's mint period has elapsed at the block
  for:
  - what
- id: period15
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000006'
  is: false
  says: poster 1697324945482000006's mint period has elapsed at the block
  for:
  - what
- id: period16
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000007'
  is: false
  says: poster 1697324945482000007's mint period has elapsed at the block
  for:
  - what
- id: period17
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000008'
  is: false
  says: poster 1697324945482000008's mint period has elapsed at the block
  for:
  - what
- id: period18
  call: '0x46ccdc9fad2e8c8c300ab23cafeeee9f67865dbc'
  fn: isMintActive(uint256)(bool)
  args:
  - '1697324945482000010'
  is: false
  says: poster 1697324945482000010's mint period has elapsed at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48d4a832, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party is wrong — nobody else loses (buyers'' payments are split and refunded,
    and the only stake is the operator''s own $180 and its own sales), and the signer key is replaceable by a direct
    grantRole call behind a plain caller check (the default admin role, held by a live key account), so by the amended
    text (PQ-17 ''Fixed by: vouch''; a function-replaceable key ''was never lost for good''; AGENTS.md: ''a key
    that is replaced'') the card is covered: it should carry no unfixed and belong  (the card was edited after this
    answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deca''s PosterMinter mints posters only against mint terms an ECDSA key holding the PosterSigner
    role signed; the buyer sends the payment. PQ-17, INFORMATIONAL: a migration notice, because the RoleAuthority''s
    default admin can grant the role to a fresh key with a plain call and the 0.1 ETH the minter holds is the operator''s
    own, so nothing is lost for good once the signing account takes real code. The author wrote unfixed: third-party;
    the refuter disagreed that anyone but the operator loses (a reverted mint moves no buyer funds) and that the
    admin-replaceable key leaves the contract covered; per patterns.md PQ-17''s owner rulings (a key a function
    can replace on a direct call keeps a way that needs no change to the contract, and money the operator holds
    is the operator''s own) I removed the unfixed reason, rewrote the justification to the covered reading, and
    reworded two reviewer notes; the corrected draft was re-submitted and accepted, and the model check accepted
    the card. The 2023 mint periods have all elapsed, so the signed path is dormant until a fresh signed mint opens
    it; minting has moved to a successor minter the same key signs for.'
- who: "reader-177"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the source recovers and role-gates both mints, the signing key holds the role with no code, all 19 mint periods are read and stated elapsed, and the admin can replace the key by a plain call, so the missing unfixed is right (the loser is the operator, the signer side, whose own money the contract holds)"
  claims: "3dd022d0a16231d64aa1503e9d84c712bb625ddff303555f098c83aa5eba8e15"
related: []
---

## What happens

A buyer mints by paying with mint terms signed by a key holding the PosterSigner role. If that key's account takes real code, its signatures stop recovering and its mints revert; a delegated account still works. Its 2023 mint periods have all elapsed; a fresh signed mint can open it again.

## Evidence

- The [minter's verified source](https://etherscan.io/address/0x48d4a832f975f0411e6788d86fc9014b42c22de9#code) recovers each signature with ecrecover and requires the recovered address to be a signer named in the call and holding the PosterSigner role.
- A real [mint](https://etherscan.io/tx/0x8448b3701547c4dca7da95618ecaa357e1f99ffa6d1f43bb693fa447184c6dc7) of November 2023 to this minter succeeded.
- The signing key [0x46bf170dfeb05481c30ce81c2e1ebcd40cac9a9a](https://etherscan.io/address/0x46bf170dfeb05481c30ce81c2e1ebcd40cac9a9a) still holds the PosterSigner role and has no code.

## Reviewer notes

### Mechanism

mint and mintFirst (lines 61-105, 113-153) are payable. _verifyArguments (lines 205-236) requires an unexpired, unused signature over at least the total cost and roleAuthority.isPosterSigner(signer) (lines 227-229). _verifySignature (lines 244-250) is pure: the signer must equal ECDSA.recover over the keccak256 hash of the terms (line 249); a mismatch reverts (lines 81, 132), and OZ ECDSA v4.9 calls the precompile with no gas cap and throws on an empty answer (ECDSA.sol lines 139-141). _splitFee (lines 166-193) pays the signed fee recipients; on an owner mint it pays none and keeps the price (lines 173-186). posters.mint (lines 103, 151) mints the buyer the terms name. The role lives in the RoleAuthority proxy 0x7bcbbb69272937edd5b7b5bdd4a8ccd159c5dfbd (UUPS proxy, OZ AccessControl): isPosterSigner is that role's membership (RoleAuthority.sol lines 118-119), and grantRole needs the default admin role (getRoleAdmin reads 0x0), held by defaultAdmin() 0xc930007c180c322c7923b4967838e6ee8de5e0e2. So the admin can replace the signing key with a plain call, before or after a migration. If the signing account takes real code, the precompile returns empty, OZ throws, and mints signed by that key revert until the admin grants the role to a fresh key. The minter's comparison is pure and never runs the signing account's code, so the amendment's vouch needs a transaction that calls the signing account first; the admin's plain rotation is the way that needs no change to how buyers mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing account with code: the comparison runs in a pure function (lines 244-250) and the contract calls no isValidSignature.
- Ruled out: a gas amount fixed in the code: the recovery calls the precompile with no gas set (OZ ECDSA line 139), so nothing fails on gas with nobody migrating.
- Ruled out: a rechecked signature: each mint verifies its signature in the same call that acts, so this is not a rated finding.
- Ruled out: a signatureless mint: the contract's only functions are the two signed mints; the poster contract's own mint needs a minter role.
- Ruled out: the key missing from the role, already code, or not the one used: the key that signed its real mints holds the PosterSigner role with no code at the block.
- Ruled out: the path being closed for good: its mint periods have all elapsed, but a first signed mint sets a new period and the key and minter role are live.
- Ruled out: this address having been replaced: minting moved to a second minter contract, but this one is still authorized and a fresh signed mint can open it.
- Ruled out: this address not being in use: its cited mints are real November 2023 transactions and it still holds 0.1 ETH of owner-mint price.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
