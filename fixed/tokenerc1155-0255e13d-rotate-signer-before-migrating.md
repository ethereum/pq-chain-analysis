---
id: tokenerc1155-0255e13d-rotate-signer-before-migrating
format: 2
title: FitEdition Rewards refuses signed mints from a minter with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing minter key moves to real code; none signs now, and the admin wallet can
  grant the role first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  name: TokenERC1155
  code: verified
  code_url: https://etherscan.io/address/0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f#code
  copies: 24
  family: 48d52cf08933e395de0651f681f4cb5b
  admin: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a minter key's account moves to real code, have the admin wallet grant the minter role to another
  key with grantRole.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  line: 401
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 205
  - 207
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered signer must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: verifyreq
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 248
  - 249
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature runs the signature check before minting
  for:
  - evidence-1
  - what
- id: idcheck
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 253
  - 258
  has: require(_req.tokenId < nextTokenIdToMint, "invalid id");
  says: a signed mint either creates the next id or mints an id below nextTokenIdToMint
  for:
  - what
- id: idcheck2
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 223
  - 228
  has: require(_tokenId < nextTokenIdToMint, "invalid id");
  says: a direct mint either creates the next id or mints an id below nextTokenIdToMint
  for:
  - what
- id: nextid
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: nextTokenIdToMint()(uint256)
  is: '0'
  says: no token id has been created, so nothing was minted
  for:
  - what
- id: zero
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, and recover reverts
  for:
  - what
- id: no1271
  bytecode: '0x235e74dfa0d6b582530014c3f150d3a710022666'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x235e74dfa0d6b582530014c3f150d3a710022666'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: grant
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role grants it
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin1
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - action
  - evidence-2
  - justification
- id: admin0
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  says: the admin is 0x1b90...241a
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter1
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: the minter role has one member
  for:
  - evidence-2
  - justification
  - what
- id: minter0
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  says: the minter is 0x1b90...241a
  for:
  - evidence-2
  - justification
  - what
- id: wcode
  code: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  is: contract
  bytes: 45
  says: the admin and minter account holds real code (a 45-byte clone), not a delegation
  for:
  - evidence-2
  - justification
  - what
- id: wclone
  bytecode: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  has: 73f22175c80c6e074c171811c59c6c0087e2a6a3465af4
  says: the wallet delegates to 0xf221...a346
  for:
  - notes
- id: wadmin
  call: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  data: '0xe9523c97'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000006a022c7f29a57bb5ff81a7f2fbe96155d267694'
  says: getAllAdmins returns one admin, 0x06a0...7694
  for:
  - action
  - evidence-2
- id: eoa
  code: '0x06a022c7f29a57bb5ff81a7f2fbe96155d267694'
  is: empty
  says: the wallet's admin is an account without code
  for:
  - notes
- id: grantsim
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  from: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: grantRole(MINTER_ROLE, 0x...dead) called by the wallet succeeds at the block
  for:
  - action
  - justification
  - what
- id: execsim
  call: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  from: '0x06a022c7f29a57bb5ff81a7f2fbe96155d267694'
  data: '0xb61d27f60000000000000000000000000255e13df7cc1bdd28f7f79b85c11b5696cbef1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000442f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the wallet's admin key makes the wallet execute that grantRole call, and it succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directmint
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: contracts/prebuilts/token/TokenERC1155.sol
  lines:
  - 216
  - 221
  has: ) external nonReentrant onlyRole(MINTER_ROLE) {
  says: a minter can mint by a direct call, without a signed request
  for:
  - notes
- id: clone
  bytecode: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  has: 73235e74dfa0d6b582530014c3f150d3a7100226665af4
  says: the clone delegates to 0x235e...2666
  for:
  - notes
- id: implowner
  call: '0x235e74dfa0d6b582530014c3f150d3a710022666'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no owner
  for:
  - notes
- id: implnoadmin
  call: '0x235e74dfa0d6b582530014c3f150d3a710022666'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0'
  says: the implementation has no admin
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: allgas
  source: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls ecrecover through Solidity with all remaining gas
  for:
  - notes
- id: name
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: name()(string)
  is: FitEdition Rewards
  says: the clone is initialized with the name FitEdition Rewards
  for:
  - what
- id: owner
  call: '0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f'
  fn: owner()(address)
  is: '0x1b9073e0a0bbc828f84c45991cafd0b81213241a'
  says: the clone has its own owner, 0x1b90...241a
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
- who: r-0255e13d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenERC1155 ''FitEdition Rewards'' at 0x0255e13d is a 44-byte clone of 0x235e...2666. mintWithSignature
    recovers the EIP-712 request signer with OZ ECDSA (a zero recovery reverts) and requires MINTER_ROLE. There
    is no ERC-1271 path. At block 26438999 the only minter and only admin is 0x1b90...241a, a thirdweb Account smart
    wallet with real code, so no signed mint can pass today. nextTokenIdToMint is 0, so nothing has been minted.
    The wallet''s admin EOA 0x06a0...7694 can make the wallet grant MINTER_ROLE (simulated with execute->grantRole
    at the block), so the path is dormant, not closed. Rating: INFORMATIONAL migration notice, PQ-17 rotate-signer-before-migrating:
    any granted ECDSA minter must be replaced before its account moves to real code. The token holds no ETH. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ECDSA-only mint verification and pinned role reads establish dormancy; successful wallet execute/grantRole simulations prove reopening and signer rotation remain possible; no duplicate exists."
  claims: "b96aa321c3af0a125d21f762ab37e462c697ffe53f0b2d613a255657d12b5201"
related: []
---

## What happens

FitEdition Rewards mints on a request a minter signs with ECDSA; it has minted no token yet. Its only minter is a smart wallet with real code, which cannot sign; the wallet can grant the role to a key. That key is refused once its account takes real code; an EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x0255e13df7cc1bdd28f7f79b85c11b5696cbef1f#code) recovers the request's signer with ECDSA and requires the minter role; the code never asks that account.
- The [smart wallet](https://etherscan.io/address/0x1b9073e0a0bbc828f84c45991cafd0b81213241a) holds the admin and minter roles; a call from its admin key makes it grant the minter role.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to 0x235e...2666 (TokenERC1155), initialized here with its own owner and the name FitEdition Rewards. mintWithSignature calls verifyRequest, which calls verify: recoverAddress hashes the request as EIP-712 and recovers the signer with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero. verify requires the uid unused and hasRole(MINTER_ROLE, signer); verifyRequest checks the validity window and marks the uid used; the function then mints and collects the signed price from the caller. Under EIP-8151 a minter with real code recovers zero, so its requests revert; an EIP-7702 delegated account still recovers. At block 26,438,999 the minter role and DEFAULT_ADMIN_ROLE each have one member, 0x1b90...241a, a 45-byte clone of a smart wallet (Account) whose only admin is 0x06a0...7694, an account without code. A contract account holds no ECDSA key, so no signed mint can pass today; nextTokenIdToMint is 0, so no token id was ever created and nothing was minted. DEFAULT_ADMIN_ROLE administers the minter role. Simulated at the block, grantRole(MINTER_ROLE, x) from the wallet succeeds, and the wallet's execute of that call from its admin key succeeds, so the path can be opened by a live key; any key it grants then needs replacing before its account moves to real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: verify recovers with ECDSA only (lines 205-207), and neither isValidSignature selector is in the implementation's code.
- Ruled out: the same act by a direct call: a minter can call mintTo itself (lines 216-221), but that mints without the buyer's request, its validity window, uid and payment, so it is a different act.
- Ruled out: a closed path: the signing key is held by an account with real code at the block, but a live key (the wallet's admin, through execute) can grant the minter role to another account, so the contract is dormant, not closed.
- Ruled out: an unused implementation: this address is an initialized clone with its own owner and admin; the implementation it runs has owner zero and no admin.
- Ruled out: a gas budget fixed in code: recover calls ecrecover through Solidity, which forwards all gas (ECDSA line 139).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
