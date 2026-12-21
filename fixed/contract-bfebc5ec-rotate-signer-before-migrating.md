---
id: contract-bfebc5ec-rotate-signer-before-migrating
format: 2
title: Signer role keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a role key moves its account to real code; a live role admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  code: decompiled
  code_url: code/0xfa7f851e8c575977cac0c18aa910108298c62e55357dfb104a0615e6863069ad.sol
  proxy_of: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  copies: 2
  family: 54b7a1c285bc42881fe64cf299bfa7bb
  upgradeable: 'yes'
value:
  usd: 2730
  basis: held
activity:
  txs_90d: 3778
impact: liveness
action: Grant roles 0xd8aa…9e63 and 0x02 (orders) and 0x05 (ERC-1271) to a new key; revoke them from a key before
  it takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  says: this proxy runs 0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b
  for:
  - what
- id: fwd
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: 5b630b135d3f60e11b5f356001600160e01b031916908114631060b34360e01b821417631d7811f560e21b821463a3db40c160e01b90921491909117171561001557365f80375f80368173ed9ec81f941b1a91128ca177b3767dd5366d358a5af4
  says: the fallback forwards isValidSignature and three other selectors by delegate call to 0xed9ec81f941b1a91128ca177b3767dd5366d358a
  for:
  - what
- id: ivs
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 5b6110a8926110a2913691610748565b90613393565b604051632474521560e21b8152600560048201526001600160a01b038216602482015290602082604481305afa9182156104db575f926111f0575b508161116d575b81611108575b506110fd575f8080611083565b630b135d3f60e11b9056
  says: it recovers the signer with ECDSA, asks hasRole(0x05, signer) and returns 0x1626ba7e on a match, else 0xffffffff
  for:
  - notes
- id: roles
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 5b604051632474521560e21b8152600260048201526001600160a01b039190911660248201529050602081604481305afa9081156104db575f9161114e575b50155f6110f0565b611167915060203d6020116105c9576105bb8183610133565b5f611146565b604051632474521560e21b81527fd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e6360048201526001600160a01b0382166024820152909150602081604481305afa
  says: it also accepts holders of role 0x02 and role 0xd8aa0f31…9e63, asked through this contract's hasRole
  for:
  - notes
- id: ecr
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 82805260015afa15
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - notes
- id: sgrole
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0x91d14854d8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e630000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe7818'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9b7827167b2f267e89a2419cb1473b474ffe7818 holds role 0xd8aa…
  for:
  - evidence-2
- id: sgrole2
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0x91d1485400000000000000000000000000000000000000000000000000000000000000020000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe7818'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9b7827167b2f267e89a2419cb1473b474ffe7818 holds role 0x02
  for:
  - evidence-2
- id: sgcode
  code: '0x9b7827167b2f267e89a2419cb1473b474ffe7818'
  is: empty
  says: the role key is a plain account
  for:
  - evidence-2
- id: sgnonce
  nonce: '0x9b7827167b2f267e89a2419cb1473b474ffe7818'
  is: 0
  says: the role key has sent no transaction; it signs off chain
  for:
  - evidence-2
- id: adm
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0x91d148540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admcode
  code: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: empty
  says: the admin is a plain account
  for:
  - evidence-3
  - justification
- id: admnonce
  nonce: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: 160
  says: 'the admin has sent 160 transactions: a live key'
  for:
  - evidence-3
  - justification
- id: grantok
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0x2f2ff15dd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: 0x
  says: the admin can grant role 0xd8aa… to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revokeok
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0xd547741fd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e630000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe7818'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: 0x
  says: the admin can revoke role 0xd8aa… from 0x9b7827167b2f267e89a2419cb1473b474ffe7818
  for:
  - action
  - evidence-3
  - justification
- id: revoke2ok
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0xd547741f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe7818'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  is: 0x
  says: the admin can revoke role 0x02 from 0x9b7827167b2f267e89a2419cb1473b474ffe7818
  for:
  - action
  - evidence-3
- id: revokedenied
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  data: '0xd547741fd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e630000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe7818'
  from: '0x9b7827167b2f267e89a2419cb1473b474ffe7818'
  reverts_with: '0xe2517d3f0000000000000000000000009b7827167b2f267e89a2419cb1473b474ffe78180000000000000000000000000000000000000000000000000000000000000000'
  says: an account without the admin role cannot change roles
  for:
  - action
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  is: '2013982712'
  says: the contract holds 2,014 USDC
  for:
  - what
- id: impl-ord
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: 309a469a614870565b5190207b0ca2ba3432b932bab69029b4b3b732b21026b2b9b9b0b3b29d05199960211b5f52601c52603c5f2090565b92610260810190613455565b3691610eb0565b906148e9565b5f516020615da75f395f51905f52612474565b610e145756
  says: hashes the order with ADDRESS and CHAINID, adds the eth-signed prefix, recovers it and requires role 0xd8aa…
    via hasRole
  for:
  - evidence-1
  - justification
  - what
- id: ord-role02
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: 5b6002612474
  says: the second order check (0xae6db958's path) requires role 0x02 of the recovered key
  for:
  - evidence-1
  - justification
  - what
- id: impl-ecr
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: '8280526001'
  says: 'the recovery is OpenZeppelin tryRecover: a staticcall to precompile 1 with all remaining gas'
  for:
  - evidence-1
  - what
- id: ord-entry
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: 8061124e61125c926133ed565b61125781613487565b61361456
  says: 0x60c19d36's body (0x11ee) runs the order check 0x3487 for order types below 4 after only the reentrancy,
    pause, used-id and field checks
  for:
  - evidence-1
  - what
- id: ord-sel
  bytecode: '0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b'
  has: 6360c19d36146103b257
  says: the dispatcher sends selector 0x60c19d36 to 0x03b2, which jumps to the order entry 0x11ee
  for:
  - evidence-1
  - what
- id: ord-event-tx
  logs: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  topic: '0x45b66fbcfe44fb546d0f6f139540baea8abd698bf2fe4e0a73a1762678c94414'
  from: 26344176
  to: 26344176
  min: 1
  says: the event emitted after the order check (0x3614, topic at code offset 0x5cc7) appears in the scan's sample
    transaction's block
  for:
  - evidence-1
- id: ord-event-window
  logs: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  topic: '0x45b66fbcfe44fb546d0f6f139540baea8abd698bf2fe4e0a73a1762678c94414'
  from: 26437000
  to: 26438999
  count: 5
  says: five signed-order executions in the 2,000 blocks to the study's block
  for:
  - what
- id: gate-caller
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 5b50604051632474521560e21b81526020818061127b3360048301610efb565b0381305afa
  says: outside an operation, isValidSignature first asks this contract's hasRole for CALLER
  for:
  - what
- id: gate-role7
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 5b600781526001600160a01b0390911660208201526040019056
  says: the role asked for the caller is 7
  for:
  - what
- id: gate-reentrancy
  bytecode: '0xed9ec81f941b1a91128ca177b3767dd5366d358a'
  has: 5b90915f5160206137bd5f395f51905f525c158061125c575b80611211575b611093575b506001600160e01b03199291505056
  says: while an operation is in progress it returns 0xffffffff; otherwise it checks the caller, the pause, then
    recovers
  for:
  - notes
- id: role7-holder
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000007'
  - '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  is: true
  says: 0x73b920dc…e154 holds role 7
  for:
  - what
- id: role7-code
  code: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  is: contract
  says: the role-7 holder is a contract
  for:
  - what
- id: junk-role7
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  from: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: asked by the role-7 caller, a signature by a key without a role is refused
  for:
  - notes
- id: grant02
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  data: '0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the admin can grant role 0x02 to a new key
  for:
  - action
  - evidence-3
  - justification
- id: not-paused
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: grant05
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  data: '0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the admin can grant role 5 to a new key
  for:
  - action
- id: revoke05
  call: '0xbfebc5ecac789643a61fadf15048a37dc9612dcf'
  from: '0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7'
  data: '0xd547741f00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000c9cec4c550b5a2586a2fa9f0b9115381aa67004'
  is: 0x
  says: the admin can revoke role 5 from 0x0c9cec4c
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bfebc5ec-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the ERC-1271 path also accepts role 0x05, held by the plain key 0x0c9cec4c550b5a2586a2fa9f0b9115381aa67004
    (nonce 0, granted at 26,247,778). Fix: ''Grant signer roles 0xd8aa…9e63 and 0x02 (orders) and 0x05 (ERC-1271
    answers) to a new key and revoke them from the old one before a role key''s account takes real code.'' Back
    it with grant05/revoke05 and r5-holder; what-2 could also say that a role key''s ERC-1271 answers fail. (the
    card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trade-order contract proxy (2 addresses): anyone may execute an order signed by a
    key holding signer role 0xd8aa... or 0x02 (OZ ECDSA, no ERC-1271 fallback); its ERC-1271 module answers for
    one trusted contract with role 0x05 keys; takers rely on it, so not the automation ruling; the admin can grant
    and revoke all three roles. 2,014 USDC (whose unset). LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter''s
    wrong-code objection was redone by the author; its last objection (role 0x05 in the action) was applied by the
    reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

Anyone can execute a trade order here that a key holding a signer role signed; ECDSA recovers the key and its role is checked. It also answers ERC-1271 for one contract it trusts. It holds 2,014 USDC. If a role key's account takes real code, its orders fail; an EIP-7702 delegation keeps working.

## Evidence

- [The order check](https://etherscan.io/address/0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b#code) hashes the order with this address and chain id, recovers the signer by ECDSA and requires a role.
- [0x9b7827…7818](https://etherscan.io/address/0x9b7827167b2f267e89a2419cb1473b474ffe7818), a plain account that has sent no transaction, holds two of the signer roles.
- [0xc107ae16…34d7](https://etherscan.io/address/0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7), a plain account with nonce 160, holds the admin role and can grant and revoke signer roles.

## Reviewer notes

### Mechanism

EIP-1967 proxy of 0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b (unverified). Order entry 0x60c19d36 (body 0x11ee) runs only the reentrancy guard, the pause, a used-id check and field checks, then the order check 0x3487: the order is hashed with ADDRESS and CHAINID, given the eth-signed-message prefix, recovered with OpenZeppelin tryRecover (precompile 1, all remaining gas; an error reverts) and the recovered key must hold role 0xd8aa0f31…9e63 (hasRole, 0x2474). Entry 0xae6db958 does the same with role 0x02 after a caller check on role 0xccc6…0f46. A good order emits 0x45b66fbc…: 5 times in the 2,000 blocks to the study block, and in the scan's sample transaction 0xde6d9c0e… (a LI.FI user's swap). The fallback also forwards isValidSignature to the module 0xed9ec81f…358a: it returns 0xffffffff while an operation is in progress; otherwise the caller must hold role 7 (only the contract 0x73b920dc64ab6156f2d22b85ab9a9b06e597e154, granted at 26,160,278) and the contract must not be paused, then it recovers and accepts roles 0x05, 0x02 or 0xd8aa…. Roles 0x02 and 0xd8aa… are administered by DEFAULT_ADMIN_ROLE, held at the block by 0xc107ae169b02e5b6e7c1c2824aae96b3e47c34d7, 0x7946669eb357fea297ed3941e1435fba1346292e (plain accounts) and the proxy 0x09e841868da1c94ac5fbc317dff2e00f82a8d0f4 (from RoleGranted/RoleRevoked logs since creation at 25,095,501).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the order check and the module pass the recovered address only to hasRole; no code-size branch and no call to the signer.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; the dossier lists no replay.
- Ruled out: key-state: 0x9b7827167b2f267e89a2419cb1473b474ffe7818 holds roles 0x02 and 0xd8aa…, has no code and nonce 0 (it signs off chain); it is the one address recovered in 924 calls in the two weeks before the block.
- Ruled out: in use: 3,778 transactions in the 90 days before the block, last at block 26,438,919; not paused.
- Ruled out: whose: the balance's owners are not shown, so whose is left unset.
- Ruled out: project: no verified source or on-chain name identifies the team; the old note's function names are not in this code's selectors.
- Ruled out: old card rated LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.
- Ruled out: direct-path: the taker's order needs a role-signed order; the operator cannot do the taker's swap, so the automation ruling does not apply.
- Ruled out: rechecked-later: the order is checked in the same call that executes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
