---
id: contract-b587566b-rotate-signer-before-migrating
format: 2
title: Ouroboros signature mints stop if the minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter key's account takes real code; the admin can grant the minter role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  name: "TokenERC721"
  code: verified
  code_url: https://etherscan.io/address/0xb587566b6c52f3eac667cfbad92b3f637fe3b083#code
  copies: 482
  family: b9dfa607c84e4dfed7aa88c5dfa5e97c
  upgradeable: 'no'
  admin: '0xbbd94280c9c0abf985bd4ca62985e3fe2f33c5cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to a new key with grantRole before the current minter's account moves to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  has: 3d3d3d3d363d3d37363d73c38c7729029c6989a6780ec0b7c61d0a770df3485af43d3d93803e602a57fd5bf3
  says: the address is a minimal-proxy clone whose code fixes its implementation 0xc38c7729; no upgrade path
  for:
  - upgradeable
  - what
- id: verify-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 186
  - 188
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a signature mint passes only when the recovered signer holds MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 335
  - 337
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: direct-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  line: 197
  has: function mintTo(address _to, string calldata _uri) external nonReentrant onlyRole(MINTER_ROLE)
  says: mintTo mints by direct call from a MINTER_ROLE holder
  for:
  - evidence-2
- id: no-1271
  selector: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - what
- id: grant-fn
  selector: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole
  for:
  - action
  - justification
- id: minter
  call: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xbbd94280c9c0abf985bd4ca62985e3fe2f33c5cc'
  says: the MINTER_ROLE holder is 0xbbd94280
  for:
  - action
  - what
- id: minter-count
  call: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: MINTER_ROLE has one member
  for:
  - action
- id: minter-eoa
  code: '0xbbd94280c9c0abf985bd4ca62985e3fe2f33c5cc'
  is: empty
  says: the minter and admin is a plain address with no code today
  for:
  - action
- id: role-admin
  call: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers MINTER_ROLE
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbbd94280c9c0abf985bd4ca62985e3fe2f33c5cc'
  is: true
  says: 0xbbd94280 holds DEFAULT_ADMIN_ROLE and can grant the minter role
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb587566b6c52f3eac667cfbad92b3f637fe3b083'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b587566b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ouroboros, a thirdweb TokenERC721 clone: signed mints need a signer holding MINTER_ROLE; its one
    holder, 0xbbd94280, is codeless and also holds the admin role, so it can grant MINTER_ROLE to a new key before
    migrating. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC721.sol:186-188) needs an ECDSA-recovered MINTER_ROLE signer; sole minter 0xbbd94280 is an EOA holding DEFAULT_ADMIN_ROLE, so it can grantRole first"
  claims: "b57fb7cc8ae39a28176135075e550435a5d7d7987558fcab1deb79715ad3bb1d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's signature mint recovers in the verified implementation with no ERC-1271, its one code-less minter can mint directly, and the empty supply is checked"
  claims: "f63a3d1c56bee06a64bb05fe68f35b2ac16b0c8d072300d7ab7ea4971253effa"
related: []
---

## What happens

This ERC-721 collection mints against requests signed by a holder of the minter role, recovered with ECDSA. If that holder's account takes real code, signature mints stop until the admin grants the role to a new key; an EIP-7702 delegation keeps working. Nothing has been minted yet.

## Evidence

- [verify](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) accepts a request only when the recovered signer holds MINTER_ROLE.
- [mintTo](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) lets a MINTER_ROLE holder mint by direct call, without a signature.

## Reviewer notes

### Mechanism

The address is a minimal-proxy clone (PUSH0 variant) whose code fixes the implementation 0xc38c7729 (TokenERC721, contractVersion 1); the clone is initialized as Ouroboros with owner 0xbbd94280. mintWithSignature verifies the request: recoverAddress recovers the signer from the EIP-712 hash with ECDSA (lines 335-337) and verify requires that signer to hold MINTER_ROLE (lines 186-188). The only MINTER_ROLE member at the block is 0xbbd94280, a plain address that also holds DEFAULT_ADMIN_ROLE, the admin role of MINTER_ROLE, so it can grantRole the minter role to a new key before it migrates. mintTo (line 197) lets a minter mint directly. totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 482 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: the implementation has no isValidSignature selector and recoverAddress only recovers with ECDSA.
- Ruled out: a fixed gas amount for the recovery: the implementation's only STATICCALL forwards GAS.
- Ruled out: signed shortcut kept by direct call: a buyer cannot mint directly; mintTo is the minter's own act, so the trusted key is a stored role holder.
- Ruled out: two replays of another clone of this code (0x29b763df, tx 0x78fec8ad and 0xda6d7994) fail under EIP-8151 alone; they call that clone, not this address, so they are not this card's and belong to a gas-limit row of that clone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
