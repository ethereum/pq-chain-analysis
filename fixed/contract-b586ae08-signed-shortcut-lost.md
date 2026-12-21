---
id: contract-b586ae08-signed-shortcut-lost
format: 2
title: Linx club token holders with real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the signed permit; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb586ae08d26b4402cdf39b49266250504263591b'
  code: bytecode
  code_url: https://etherscan.io/address/0xb586ae08d26b4402cdf39b49266250504263591b#code
  proxy_of: '0x8b1ada2cb1b4690cc25d0637cbf8ea7300358e92'
  copies: 7252
  family: d478d7d5ec367f20959640c026745136
  upgradeable: 'no'
  admin: '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: name()(string)
  is: Linx Investment Club
  says: the token at this address is named Linx Investment Club
  for:
  - what
- id: permit-sig
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit recovers an ECDSA signer and rejects it when it is not the named owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8b1ada2cb1b4690cc25d0637cbf8ea7300358e92'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b1ada2cb1b4690cc25d0637cbf8ea7300358e92'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can set an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: owner()(address)
  is: '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
  says: the owner is 0x6024…eb43
  for:
  - what
- id: owner-eoa
  code: '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
  is: 2
  says: the owner has sent two transactions
  for:
  - what
- id: mint-policy-guard
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  fn: updateMintPolicy(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can change the mint policy
  for:
  - what
- id: mint-policy-owner
  call: '0xb586ae08d26b4402cdf39b49266250504263591b'
  data: '0xbccfa72c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x60244b412d98735de9f4bea53ba5b3f96266eb43'
  is: 0x
  says: the owner can change the mint policy at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b586ae08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified minimal clone of 0x8b1a...8e92 (a token named Linx Investment Club), read from bytecode
    and calls: permit recovers an ECDSA signature and requires the owner, with no ERC-1271 path; approve works by
    a direct call. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL (was LOW). Dormant:
    total supply is 0, but the owner (an account without code) can change the mint policy, so the path is not closed.
    whose left empty (holds nothing). Candidate on bytecode evidence. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts on a non-owner ECDSA signer (permit-sig), the code has no ERC-1271 selector, and a direct approve succeeds with no signature (approve)"
  claims: "5b4669ac1943f1ad6a9204b707b60918f2f01ac9ee9b5418ed3f8632f317a568"
related: []
---

## What happens

Linx Investment Club is a club token whose holder can approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses only the permit; an EIP-7702 delegation keeps working. No tokens exist at the block; the owner can change who may mint.

## Evidence

- [permit](https://etherscan.io/address/0x8b1ada2cb1b4690cc25d0637cbf8ea7300358e92#code) rejects a signature that does not recover the owner, and the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0xb586ae08d26b4402cdf39b49266250504263591b) succeeds by a direct call with no signature; the total supply is zero.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0x8b1a…8e92. Its selectors and revert strings are those of an upgradeable OpenZeppelin ERC20 with ERC20Permit and the ECDSA library, plus club functions (mintTo, redeem, controllerTransfer, mint, burn and transfer policies). permit(owner, spender, value, deadline, v, r, s) recovers the signer with ECDSA and reverts with 'ERC20Permit: invalid signature' when it is not the owner; an eth_call with a well-formed signature that recovers another address gives that revert. The code holds neither ERC-1271 selector, so an owner with real code cannot use permit. approve(spender, amount) sets the caller's allowance with no signature; an eth_call from an arbitrary address returns true. At the block totalSupply() is 0, so no holder has a balance to approve today. owner() is an account with no code and nonce 2; updateMintPolicy is owner-only (another caller gets 'Ownable: caller is not the owner') and succeeds from the owner, so the owner can change who may mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 7,252 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a closed path: permit and approve are open at the block and the owner, an account without code, can change the mint policy, so tokens can be issued again.
- Ruled out: a fault without migration: no gas amount for the recovery is fixed in the scanner's read of the code, and the dossier lists no replays for this code family.
- Ruled out: copies: 7,252 addresses run this code with their own state; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
