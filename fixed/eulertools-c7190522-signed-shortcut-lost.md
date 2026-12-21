---
id: eulertools-c7190522-signed-shortcut-lost
format: 2
title: Euler Tools permit stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the gasless way to set an allowance, and only by moving its account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  name: EulerTools
  project: euler-tools
  code: verified
  code_url: https://etherscan.io/address/0xfec84307ec6fba786ef570f0fcb9036c2b98297c#code
  proxy_of: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  copies: 2
  family: a515c39c7ec981b7a7a6ccb2fc4767ce
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell future holders that permit stops once their account takes real code, and that approve sets the allowance
  directly.
evidence_level: source
checks:
- id: token-name
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: name()(string)
  is: Euler Tools
  says: 'the token''s own name is Euler Tools: the chain names the project'
  for:
  - project
  - what
- id: supply
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the token has no supply at the block: it is empty'
  for:
  - what
- id: minter-none
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 0
  says: no minter key holds the role the signed bridge claim requires
  for:
  - what
- id: unpaused
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: admin-count
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 2
  says: two addresses hold the default admin role that grants a minter
  for:
  - what
- id: admin-1
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3cfda9e71fb2840f10aa9ca9b665b44f8aed283a'
  says: the first admin key is this address
  for:
  - what
- id: admin-2
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0x4884a0409f5f3748a3dfd3fd662199cdc6b01b2b'
  says: the second admin key is this address
  for:
  - what
- id: admin-1-code
  code: '0x3cfda9e71fb2840f10aa9ca9b665b44f8aed283a'
  is: empty
  says: the first admin key is an externally owned account
  for:
  - what
- id: admin-2-code
  code: '0x4884a0409f5f3748a3dfd3fd662199cdc6b01b2b'
  is: empty
  says: the second admin key is an externally owned account
  for:
  - what
- id: role-admin
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role
  for:
  - what
- id: grant-fn
  source: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  file: AccessControlUpgradeable.sol
  line: 136
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole installs a key in a role, and only the role's admin can call it
  for:
  - what
- id: permit-recover
  source: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  file: draft-ERC20PermitUpgradeable.sol
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signature with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  file: draft-ERC20PermitUpgradeable.sol
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit accepts the signature only when it recovers to the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  file: ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: approve sets the allowance by a direct call from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  has: 1626ba7e
  absent: true
  says: 'the code holds no final isValidSignature selector: a signer with code is never asked through its account'
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: bridge-sig
  source: '0xfec84307ec6fba786ef570f0fcb9036c2b98297c'
  file: EulerTools.sol
  lines:
  - 90
  - 94
  has: require(_hash == signature.value && hasRole(MINTER_ROLE, account)
  says: the signed bridge claim accepts a signature only from a stored minter key
  for:
  - notes
- id: old-token
  call: '0xc7190522df188816736cf62fe11ae619ca1cf73c'
  fn: _oldToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no old token is set, so the token migration cannot run either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c7190522, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Euler Tools token (live but empty at the block: totalSupply 0, MINTER_ROLE has no members, _oldToken
    unset so migrate reverts; two live admin EOAs could set a minter and restart the bridge, so the path is dormant,
    not closed): permit recovers the holder with plain ecrecover and no ERC-1271 fallback, and approve works signature-free.
    Kept as a PQ-19 migration notice, INFORMATIONAL: a holder whose account takes real code loses only permit; the
    address holds nothing. Fix: tell holders permit stops once their account takes real code. No corrections: author
    and refuter agreed; the refuter re-ran 16 checks including a simulated grantRole(MINTER_ROLE,...) from an admin
    (succeeds) and a live approve eth_call (true). The token''s second signed path — bridgeOut/bridgeOutMinter accepting
    a stored MINTER_ROLE key the admins can replace — is named in ruled_out as stored-signer territory, not judged
    here; a lead for the lane task. The project slug euler-tools rests only on the on-chain name(), the weakest
    fact on the card.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 18 checks re-ran ok; source shows plain ECDSA recover with owner match (draft-ERC20PermitUpgradeable.sol 62) and no ERC-1271 fallback, approve sets the same allowance signature-free; supply 0, no minter, two live admins could restart the bridge \u2014 dormancy stated honestly"
  claims: "ea95d043fa9670eaaee4c841974efc4264310b2080bd202713a929a4da473a69"
related: []
---

## What happens

The Euler Tools token is live but empty: no supply and no minter key, so its signed bridge claims cannot run; two admin keys could set a minter and start them. Its gasless permit stops for an account that takes real code; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xfec84307ec6fba786ef570f0fcb9036c2b98297c#code) recovers the signature and requires it to match the holder named in the call.
- [approve](https://etherscan.io/address/0xfec84307ec6fba786ef570f0fcb9036c2b98297c#code) sets the same allowance from the caller's own address, without a signature.

## Reviewer notes

### Mechanism

The proxy runs the verified EulerTools token at 0xfec84307ec6fba786ef570f0fcb9036c2b98297c, an ERC-20 with a permit and bridge claims. permit (draft-ERC20PermitUpgradeable.sol, lines 47-66) hashes the permit struct with its typehash, recovers the signer with plain ECDSA (line 62) and requires it to equal the owner named in the call (line 63); no ERC-1271 branch exists in the runtime code. approve (ERC20Upgradeable.sol, line 141), increaseAllowance (line 186) and decreaseAllowance (line 206) set the same allowance from the caller's address without a signature. Under EIP-8151 the recovery returns nothing for an account with real code: permit reverts for that holder, approve keeps working, and an EIP-7702 delegation still recovers. Nothing locks: the allowance is set directly. The second signed path is the bridge claim: bridgeOut (EulerTools.sol, line 63) and bridgeOutMinter (line 74) recover the ticket's signature (line 91) and require the recovered address to hold MINTER_ROLE (line 94). At the block no minter is set and the token has no supply: no signature can pass and that path cannot run; migrate also reverts, no old token is set (line 45). The path is not closed: grantRole (AccessControlUpgradeable.sol, line 136), callable by the two externally owned admin keys, can install a minter; addAllowedToken (EulerTools.sol, line 32) sets the token for a chain. Once a minter exists, its key is a stored signer set the admins can replace - a different root issue, not judged here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the runtime code, and permit and the bridge check recover with plain ECDSA.
- Ruled out: The direct path missing: approve, increaseAllowance and decreaseAllowance set the allowance from the caller's address, so the same act stays open without a signature.
- Ruled out: A rated issue hiding behind the notice: the recoveries are plain internal calls with all gas available, and the dossier holds no traces or replays for this address, so nothing fails under the change with nobody migrating.
- Ruled out: The bridge claim as the root issue: it compares the recovered address with a stored minter key, which fits a stored signer set the admins can replace, not this row's signed shortcut; that path is dormant here (no minter, no supply) and is left to its own row.
- Ruled out: Implementation not in use: this address is the ERC-1967 proxy itself, and the token's name, supply and roles read through it, so the code judged is the code in use at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
