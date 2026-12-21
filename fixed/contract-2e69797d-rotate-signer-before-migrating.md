---
id: contract-2e69797d-rotate-signer-before-migrating
format: 2
title: Signer role key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the live admin can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d#code
  copies: 3
  family: 1bbffa52c7e3f865f806de7bbd7cb7cc
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 876055
  basis: held
activity: {}
impact: liveness
action: Before the signer moves to real code, grant SIGNER_ROLE to a new key and revoke the old one from the admin
  account.
evidence_level: bytecode
checks:
- id: isvalidsel
  selector: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: halforder
  bytecode: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the ECDSA low-s bound used before recovery
  for:
  - evidence-1
  - what
- id: rolecheck
  bytecode: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708361184f565b61102d57506001600160e01b03199150610de59050565b50630b135d3f60e11b
  says: isValidSignature checks the recovered key against SIGNER_ROLE, returning 0xffffffff if it lacks it and 0x1626ba7e
    if it holds it
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE is keccak('SIGNER_ROLE')
  for:
  - what
- id: signers-one
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: one key holds the signer role at the block
  for:
  - evidence-2
  - what
- id: signer-is
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x71eE594280e058006A33e9B25B31Ce3ABF91A7D0'
  says: the role member is 0x71ee594280e058006a33e9b25b31ce3abf91a7d0
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  is: 305
  says: the signer has sent 305 transactions
  for:
  - what
- id: admin
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: defaultAdmin()(address)
  is: '0xc493F943a1fd910D01dcaBea86e61415ce43E787'
  says: 0xc493f943a1fd910d01dcabea86e61415ce43e787 is the default admin
  for:
  - action
  - evidence-3
  - justification
- id: admincode
  code: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: empty
  says: the admin has no code
  for:
  - evidence-3
  - justification
- id: adminnonce
  nonce: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 209
  says: 'the admin has nonce 209: a live key'
  for:
  - action
  - evidence-3
  - justification
- id: grant-ok
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc493F943a1fd910D01dcaBea86e61415ce43E787'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: grant-dead
  call: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot grant it
  for:
  - action
- id: revokesel
  selector: '0x2e69797d37e888d62974a1ffa20816a5f55f898d'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole to remove an old signer
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers via ecrecover and checks SIGNER_ROLE; one codeless signer, live admin can rotate (grantRole ok); checks match PQ-17."
  claims: "035c402039039c296b2d8817444a75ec5eba01e82544d688f4cd2537b6163a46"
related: []
---

## What happens

This contract confirms signatures for other contracts (ERC-1271) when ECDSA recovers a key holding its signer role. One key, an account without code, holds that role at the block. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d#code) answers the ERC-1271 magic value only if the ECDSA-recovered key holds SIGNER_ROLE.
- [The contract](https://etherscan.io/address/0x2e69797d37e888d62974a1ffa20816a5f55f898d#readContract) has one SIGNER_ROLE member, 0x71ee594280e058006a33e9b25b31ce3abf91a7d0, an account with no code.
- [The account 0xc493f943a1fd910d01dcabea86e61415ce43e787](https://etherscan.io/address/0xc493f943a1fd910d01dcabea86e61415ce43e787) has no code, nonce 209, and is the default admin that can grant the role.

## Reviewer notes

### Mechanism

Unverified, 19,994 bytes, not a proxy: an OpenZeppelin AccessControlDefaultAdminRules contract with enumerable roles. In the decompiled code (selector 0x1626ba7e, lines 323-343) and the bytecode, isValidSignature checks the low-s bound, recovers with precompile 1, then checks hasRole(SIGNER_ROLE, recovered); false returns 0xffffffff, true returns 0x1626ba7e. It never asks the signer through ERC-1271. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE, held by the account 0xc493...e787 (also owner()). One member holds the role at the block; grantRole from the admin succeeds, from another account it reverts. Under EIP-8151 a signer whose account takes real code stops recovering, so its signatures are refused until the admin installs a new key. Same code hash as the parent card's contract 0xce0e...0b6a, which has no member.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271 for the signer: the only 0x1626ba7e answer comes from the role check on the recovered key, no call to the signer, so a signer with real code is not asked another way.
- Ruled out: path closed: the admin is an account with no code and a live nonce, and grantRole from it succeeds at the block.
- Ruled out: replays: none is cited; this card rests on the code and the state read here.
- Ruled out: activity: no check here reads calls to this address in the last 90 days; the card states only what it holds.
- Ruled out: whose and project: nothing read shows whose tokens the confirmations authorise or which team runs it; both left empty.

### Questions

- Who relies on these ERC-1271 confirmations (what the contract's signatures authorise, and how often it is called) is not established from unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
