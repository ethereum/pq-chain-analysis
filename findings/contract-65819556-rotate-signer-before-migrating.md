---
id: contract-65819556-rotate-signer-before-migrating
format: 2
title: Gentle Panther NFT sale stops accepting orders if its admin moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the admin key moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65819556d419e7d1d28724cda827273d76a08c92'
  code: bytecode
  code_url: https://etherscan.io/address/0x65819556d419e7d1d28724cda827273d76a08c92#code
  proxy_of: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the admin role to a new ECDSA key and sign sale orders with it before moving the admin account to
  real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: name()(string)
  is: GENTLE PANTHER
  says: the token's name read through the proxy is GENTLE PANTHER
  for:
  - what
- id: buy-sel
  selector: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  fn: buy((address,address,address,address[],uint256,uint256,uint256,uint256,uint256[]),(uint8,bytes32,bytes32))
  says: the implementation has a buy function taking an order and a v,r,s signature
  for:
  - what
- id: recover
  bytecode: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  has: 6001816119c36020860186613f5956
  says: the recover routine loads precompile address 1 (ecrecover) for the order signature
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  has: 90855afa15
  says: the precompile is called by STATICCALL with GAS, all remaining gas
  for:
  - evidence-1
- id: buy-role
  bytecode: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  has: 6000610bbe83836119a5565b90506000610bcf6060850185614346565b915060009050610be3610100860186614346565b915060009050610bf38185611161565b610c1b5760405163449c064d
  says: buy recovers the signer, checks it holds role 0 and else reverts with NotAdminRole
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x2982d6ace7e6d688b1032fa10a4f580b750c9162'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - notes
- id: admin-one
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the admin role at the block
  for:
  - justification
  - what
- id: admin-0
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0af139ac4fcc161cdda615f7a9eb28da38b7668b'
  says: the admin role holder is 0x0af139ac
  for:
  - action
  - what
- id: admin-eoa
  code: '0x0af139ac4fcc161cdda615f7a9eb28da38b7668b'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - what
- id: admin-live
  nonce: '0x0af139ac4fcc161cdda615f7a9eb28da38b7668b'
  min: 2771
  says: the admin account has sent at least 2,771 transactions
  for:
  - notes
- id: role-admin
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is managed by itself
  for:
  - notes
- id: grant-ok
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dead'
  from: '0x0af139ac4fcc161cdda615f7a9eb28da38b7668b'
  is: []
  says: the admin can grant the admin role to another address by a direct call
  for:
  - action
  - justification
- id: grant-other
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: is missing role
  says: an account without the admin role cannot grant it
  for:
  - notes
- id: supply
  call: '0x65819556d419e7d1d28724cda827273d76a08c92'
  fn: totalSupply()(uint256)
  is: 316
  says: 316 tokens are minted at the block
  for:
  - evidence-2
- id: pool
  storage: '0x65819556d419e7d1d28724cda827273d76a08c92'
  slot: '0x192'
  is: '0x00000000000000000000000000000000000000000000000100000203000000c7'
  says: the mint pool counters show 515 IDs in all (0x203) and 199 left (0xc7)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-65819556, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gentle Panther NFT proxy (unverified implementation 0x2982d6ac, added): buy mints only for an order
    signed with ECDSA by a DEFAULT_ADMIN_ROLE holder (one EOA, nonce 2,771), no ERC-1271; that admin can grant the
    role to a new key. 316 of 515 minted. Migration notice, PQ-17, INFORMATIONAL, candidate on bytecode evidence.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy-role bytecode shows buy reverts NotAdminRole unless the ecrecovered signer holds role 0; one EOA holds it, grantRole by it works; pool has 199 IDs left, so the path is live"
  claims: "a293ebdcac3a6999ca78f8afe8bbc927128ece4a76511d9f95ccaa219aa78bef"
related: []
---

## What happens

This Gentle Panther NFT contract sells tokens through buy, which mints for an order signed with ECDSA by a holder of its admin role. One account holds that role. If it moves to real code, its signatures stop counting and buy fails; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x2982d6ace7e6d688b1032fa10a4f580b750c9162#code) recovers the order's signer with ecrecover and reverts with NotAdminRole unless it holds the admin role.
- At the block 316 of 515 tokens are minted, so the [sale](https://etherscan.io/address/0x65819556d419e7d1d28724cda827273d76a08c92) is still open.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x2982d6ac behind this EIP-1967 proxy. buy (0x530b6062, order tuple plus v,r,s) sets the reentrancy guard, calls the recover routine at 0x19a5 (EIP-191 hash of the order, then STATICCALL to precompile 1 with all gas), then hasRole(DEFAULT_ADMIN_ROLE = 0, recovered) through the routine at 0x1161 (AccessControl mapping at slot 0xc9) and reverts NotAdminRole(signer) if false. It then requires the order's NFT address to be this contract, the currency to be ETH, the deadline not passed, msg.value equal to the price and to the sum of the profit shares, pays each share with a 2,300-gas transfer, marks the order ID used (mapping at slot 0x197) and mints from a random-ID pool whose counters sit in slot 0x192 (515 in all, 199 left). getRoleAdmin(0) is 0, so the admin grants or revokes the role directly with grantRole and revokeRole, by its own call, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and the recover routine calls only the precompile (checks erc1271).
- Ruled out: A fixed gas amount: the STATICCALL to the precompile passes GAS, all remaining gas (check recover-gas).
- Ruled out: A closed path: the ID pool has 199 tokens left and no pause selector is in the code; the reentrancy lock is free (slot 0x12d is 1).
- Ruled out: Other runners: the study's copies table lists only this proxy running implementation 0x2982d6ac.
- Ruled out: A rechecked signature: the buyer submits the admin's order signature in the same buy call, and nothing checks it later.
- Ruled out: The admin key unset or a contract: getRoleMember(0,0) is an account with no code and nonce 2,771.
- Ruled out: A direct path: safeMint and saftMintWithIds mint without a signature, but for callers an internal mapping approves, not for buyers paying in ETH; buy itself has no unsigned branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
