---
id: contract-29b763df-rotate-signer-before-migrating
format: 2
title: TurboCards signed mints stop if a minter moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a minter moves its account to real code; the admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29b763df6548920151a60116e502591c33f0241e'
  code: bytecode
  code_url: https://etherscan.io/address/0x29b763df6548920151a60116e502591c33f0241e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99f87af396cfb887e1e7b67a0a584922ccc9e2a5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant MINTER_ROLE to a new key and revoke the old one before a minter moves its account to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x29b763df6548920151a60116e502591c33f0241e'
  has: 73c38c7729029c6989a6780ec0b7c61d0a770df3485af4
  says: the code delegate-calls the fixed address 0xc38c7729 (PUSH20 then GAS DELEGATECALL)
  for:
  - upgradeable
- id: size
  code: '0x29b763df6548920151a60116e502591c33f0241e'
  is: contract
  bytes: 44
  says: the address holds a 44-byte minimal proxy with no upgrade function
  for:
  - upgradeable
- id: name
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: name()(string)
  is: Optimum TurboCards
  says: the collection's name read through the address
  for:
  - what
- id: mint
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 215
  - 222
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature mints to the request's recipient after verifyRequest
  for:
  - evidence-1
  - what
- id: verify
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 186
  - 189
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: the recovered signer must hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 336
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the signer is recovered from the EIP-712 request
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: checks
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 358
  - 371
  has: require(success, "invalid signature");
  says: verifyRequest checks only the signature, the uid, the request's window and the recipient
  for:
  - what
- id: pause
  selector: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  fn: pause()
  absent: true
  says: the implementation has no pause function
  for:
  - what
- id: erc1271
  selector: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - notes
- id: grant
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it
  for:
  - action
- id: roleadmin
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admins
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - justification
- id: admin0
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x99f87af396cfb887e1e7b67a0a584922ccc9e2a5'
  says: the admin is the owner 0x99f87af3, a live account
  for:
  - action
  - justification
  - what
- id: m1
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 1
  is: '0xa845193f0a80fc904666ca2fd80ac41a8b247726'
  says: 0xa845193f holds MINTER_ROLE
  for:
  - evidence-2
  - what
- id: m1code
  code: '0xa845193f0a80fc904666ca2fd80ac41a8b247726'
  is: empty
  says: minter 0xa845193f has no code
  for:
  - evidence-2
  - what
- id: lasttx
  tx: '0x78fec8ade8466b84125d93aea401338d56e60f0799806240e1ce8b59d5b73b71'
  to: '0x29b763df6548920151a60116e502591c33f0241e'
  ok: true
  says: a signed mint succeeded in block 26,406,365
  for:
  - evidence-2
  - what
- id: lastlog
  logs: '0x29b763df6548920151a60116e502591c33f0241e'
  topic: '0x110d160a1bedeea919a88fbc4b2a9fb61b7e664084391b6ca2740db66fef80fe'
  from: 26406365
  to: 26406365
  has: a845193f0a80fc904666ca2fd80ac41a8b247726
  says: TokensMintedWithSignature in that block names signer 0xa845193f
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29b763df, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17; signed mints live, the owner (only admin) can grant MINTER_ROLE
    to a new key.'
- who: "reader-61"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC721.sol:186-189) needs an ECDSA signer with MINTER_ROLE, admin-granted; live: no pause or cap, only per-request window, signed mint at 26,406,365"
  claims: "8ae7eb043fa4c56240d3cf757fbbc91650fe585178c97fcf7116daf302460221"
related: []
---

## What happens

Optimum TurboCards mints an NFT to anyone with a request signed with ECDSA by a MINTER_ROLE holder. It is live: no pause guards it, and a minter with no real code signed the mint of block 26,406,365. A minter whose account takes real code stops counting; the admin can grant the role to a new key.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) accepts a request only if its ECDSA signer holds MINTER_ROLE.
- The [latest signed mint](https://etherscan.io/tx/0x78fec8ade8466b84125d93aea401338d56e60f0799806240e1ce8b59d5b73b71) was signed by minter 0xa845193f, an account with no real code.

## Reviewer notes

### Mechanism

The 44-byte code delegate-calls the fixed implementation 0xc38c7729 (thirdweb TokenERC721). mintWithSignature (lines 215-234) calls verifyRequest (358-371): verify (186-189) recovers the EIP-712 request with OpenZeppelin ECDSA (ecrecover, ECDSAUpgradeable line 139) and requires the uid unused and hasRole(MINTER_ROLE, signer); then the request's own validity window and a non-zero recipient. It mints, sets royalty and forwards the price to the fee and sale recipients. At block 26,438,999 MINTER_ROLE has two members, 0x99f87af3 (owner, the only DEFAULT_ADMIN_ROLE member) and 0xa845193f, both without code; MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE, so the owner can grantRole and revokeRole. 195 tokens minted. A minter can also mint directly with mintTo (onlyRole(MINTER_ROLE)), but that is the minter's own act, not the buyers' signed mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for minters with code: verify recovers with ECDSA only (lines 186-189) and the ERC-1271 selector is absent from the implementation's code.
- Ruled out: a pause or supply cap: the implementation has no pause() and verifyRequest checks only signature, uid, window and recipient (lines 358-371).
- Ruled out: unused implementation: this address is the clone in use; its name and roles are read through it, and the implementation itself is not filed.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls ecrecover with all gas, no fixed amount.
- Ruled out: a proxy the scaffold missed: the 44-byte code is a minimal proxy that delegate-calls the fixed implementation 0xc38c7729 and has no upgrade path (checks clone, size).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
