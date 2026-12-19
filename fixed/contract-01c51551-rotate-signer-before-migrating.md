---
id: contract-01c51551-rotate-signer-before-migrating
format: 2
title: Moana token member keys to rotate before an account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a member moves its account to real code; the owner can add another member first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x01c5155120a91c0d9edda9d3434c163d9d1c91b2#code
  proxy_of: '0xbc39a812c6fc274f447090cead6f4c48c0df1836'
  copies: 17
  family: 0991a5c81252396c784d477c1960d338
  upgradeable: 'yes'
  admin: '0x8a7e2f5522a2b88c304b6e55012e4de998b9e13e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner add a new plain-address member and remove the old one before a member's account takes real
  code.
evidence_level: bytecode
checks:
- id: sig
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signer
  says: a valid ECDSA signature by an address that is not a member is refused with 'Invalid signer'
  for:
  - evidence-1
  - justification
  - what
- id: recover-msg
  bytecode: '0xbc39a812c6fc274f447090cead6f4c48c0df1836'
  has: 5574696c733a2065637265636f7665722072657475726e65642030
  says: 'the implementation carries the revert text ''Utils: ecrecover returned 0'', raised when the recovery gives
    no address'
  for:
  - evidence-1
  - justification
  - what
- id: add
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  data: '0xca6d56dc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd214bc9f411d6f92ece8eca1af56a2c0bb913afb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can add a member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  data: '0x0b1ca49a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd214bc9f411d6f92ece8eca1af56a2c0bb913afb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can remove a member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  data: '0xca6d56dc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot add a member
  for:
  - evidence-2
  - what
- id: owner-safe
  call: '0xd214bc9f411d6f92ece8eca1af56a2c0bb913afb'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0 multisig
  for:
  - evidence-2
- id: supply
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero at the pinned block
  for:
  - what
- id: supply-old
  call: '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  fn: totalSupply()(uint256)
  is: '0'
  at: 24000000
  says: the token's supply was zero 2.4 million blocks earlier
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01c5155120a91c0d9edda9d3434c163d9d1c91b2'
  is: '0'
  says: the contract holds no ETH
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
- who: r-01c51551, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Moana token member keys to rotate before an account takes real code. Moana''s isValidSignature recovers
    an ECDSA signer and accepts it only if the owner added it as a member. A member whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. Its token supply is zero and it holds no ETH. Filed INFORMATIONAL
    PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node returned Invalid signer for a non-member signature and owner-only add/remove; members are plain-address ECDSA signers, so a member moving to real code is refused until the owner rotates it."
  claims: "ed07727ef7e68fb36bffa47af93c57c5a9a00dd08fc5c3f6c6905c85007d0cd7"
related: []
---

## What happens

Moana's isValidSignature recovers an ECDSA signer and accepts it only if the owner added it as a member. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its token supply is zero and it holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xbc39a812c6fc274f447090cead6f4c48c0df1836#code) refuses a valid ECDSA signature from an address that is not a member.
- [addMember and removeMember](https://etherscan.io/address/0xbc39a812c6fc274f447090cead6f4c48c0df1836#code) are owner-only; the owner is a Safe multisig.

## Reviewer notes

### Mechanism

Decompiled implementation (unverified): isValidSignature(bytes32,bytes) requires a 65-byte signature, ecrecovers it, reverts 'Utils: ecrecover returned 0' on a zero result and 'Invalid signer' when the recovered address is not in the members mapping; otherwise it returns the ERC-1271 magic value. addMember and removeMember are onlyOwner. Under EIP-8151 an account with real code recovers nothing, so a member that migrated fails the check; the owner Safe replaces it. A member's direct call to deposit() (gated by membership) is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: ERC-1271 for members with code: the recovered address is only looked up in the members mapping, no code-size branch is in the decompiled path.
- Ruled out: a direct-call shortcut for the same act: a signature accepted here is read by third parties; no function lets a member do that act by calling.
- Ruled out: unused implementation: this address is the proxy in use; its implementation holds no state of its own.
- Ruled out: copies: 16 other addresses run the same code; their members and owners are their own state, not read here.

### Questions

- Who are the current members? They are known only from MemberAdded/MemberRemoved logs; the reader can read them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
