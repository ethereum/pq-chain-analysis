---
id: contract-79630c1f-rotate-signer-before-migrating
format: 2
title: Signer role keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; no signer is set today and the live admin
  grants the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae#code
  copies: 3
  family: 1bbffa52c7e3f865f806de7bbd7cb7cc
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 74098
  basis: held
activity: {}
impact: liveness
action: Before a SIGNER_ROLE holder's account moves to real code, grant the role to a new key and revoke the old
  one from the admin account.
evidence_level: bytecode
checks:
- id: isvalidsel
  selector: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: role-check
  bytecode: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708361184f565b61102d57506001600160e01b03199150610de59050565b50630b135d3f60e11b
  says: isValidSignature checks the recovered key against SIGNER_ROLE, returning 0xffffffff if it lacks it and 0x1626ba7e
    if it holds it
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  call: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE is keccak('SIGNER_ROLE')
  for:
  - what
- id: signers-none
  call: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 0
  says: no key holds the signer role at the block
  for:
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
- id: admin
  call: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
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
- id: adminnonce
  nonce: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 209
  says: 'the admin has nonce 209: a live key'
  for:
  - evidence-3
  - justification
- id: grant-ok
  call: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc493F943a1fd910D01dcaBea86e61415ce43E787'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revokesel
  selector: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole to remove an old signer
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  is: '3341799290647827883'
  says: the contract holds 3.34 WETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  is: '30925382124'
  says: the contract holds 30,925 USDT
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  is: '12603076898'
  says: the contract holds 12,603 USDC
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature bytecode check, zero SIGNER_ROLE members and live EOA admin able to grant/revoke all pass in brief.md; fits PQ-17; no duplicate card."
  claims: "f440ab0c0aa38658e3bb6a72c7b91a536d4928a2288a50dcf74dd64500f587f9"
related: []
---

## What happens

This contract confirms a signature for other contracts (ERC-1271) only if ECDSA recovers a key with its signer role. No key holds that role at the block, so it confirms none today; its admin can grant it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae#code) recovers the signer with ECDSA and returns the magic value only if it holds SIGNER_ROLE.
- [The contract](https://etherscan.io/address/0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae#readContract) has no SIGNER_ROLE member at block 26,438,999 and holds no ETH, but WETH, USDT and USDC.
- [0xc493f943a1fd910d01dcabea86e61415ce43e787](https://etherscan.io/address/0xc493f943a1fd910d01dcabea86e61415ce43e787), an account with nonce 209 and no code, is the default admin and can grant SIGNER_ROLE.

## Reviewer notes

### Mechanism

Unverified, not a proxy, same code hash as the filed card's contract 0xce0e...0b6a (OpenZeppelin AccessControlDefaultAdminRules with enumerable roles). The decompiled code (lines 323-343) and bytecode show isValidSignature checks the low-s bound, recovers with precompile 1, then hasRole(SIGNER_ROLE, recovered): false returns 0xffffffff, true 0x1626ba7e. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by the EOA 0xc493...e787 here (the parent's admin is a different account). Under EIP-8151 a granted signer whose account takes real code is no longer recovered.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271 for the signer: isValidSignature never calls the recovered key, so a signer with real code is not asked another way.
- Ruled out: path closed: no SIGNER_ROLE member today, but the admin is a live EOA whose grantRole succeeds at the block; the card states the dormancy.
- Ruled out: whose: nothing read shows whose tokens this contract signs for; left empty. project: no verified source or chain name; left empty.
- Ruled out: copies: the parent's contract 0xce0e...0b6a and the family's busiest copy (0x2e69...f898d) are separate addresses with their own roles and admins; not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
