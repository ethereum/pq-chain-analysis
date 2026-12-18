---
id: contract-4d7250b9-signed-shortcut-lost
format: 2
title: Signed NFT claims stop if the minter's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed claim stops; the minter or owner can still mint to claimants directly by a call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d7250b9ddc0e4b795333010841de128e2c780d1#code
  proxy_of: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  copies: 10
  family: 3d41c3dd09b78f3708a5b2e4cb4b5a07
  upgradeable: 'yes'
  admin: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint to claimants with mintTo, or grant a new minter key with setMinter, before the minter's account moves
  to real code.
evidence_level: bytecode
checks:
- id: sigcheck
  bytecode: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  has: 5b6001600160a01b0316816001600160a01b0316148061277e575061277e600080516020614f6283398151915282611a50565b6127ca5760405162461bcd60e51b815260206004820152601c60248201527f5369676e617475726520766572696669636174696f6e206572726f7200000000
  says: the recovered address must be owner() or hold MINTER_ROLE (constant at 0x4f62), else 'Signature verification
    error'
  for:
  - evidence-1
  - justification
  - what
- id: roleconst
  bytecode: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  has: 9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6
  says: the code holds the MINTER_ROLE id as a constant
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 1 that forwards all remaining gas
  for:
  - what
- id: reject
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  data: '0xc561b3fe0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009b11c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041022816393680ff600183ef62013cbde2cb568785050cc7e1aec1725eb9d44b4e124665f7caefd48cf6091d43fcc979e6ac4e66802211f768a61ee450b2d4a2e41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signature verification error
  says: a claim signed by a key that is neither the owner nor a minter reverts at the signature check
  for:
  - evidence-1
  - what
- id: accept
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  data: '0xc561b3fe0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009b11c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041022816393680ff600183ef62013cbde2cb568785050cc7e1aec1725eb9d44b4e124665f7caefd48cf6091d43fcc979e6ac4e66802211f768a61ee450b2d4a2e41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d7250b9ddc0e4b795333010841de128e2c780d1':
      stateDiff:
        '0x1365816837b2ad9157194ec0cbee97e8c9900cb1f89698925370dad488363ac9': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'the same claim succeeds once its signing key holds the minter role: the claim path is open at the block'
  for:
  - evidence-1
  - what
- id: minter
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x2039f2adc533cc6746d4f9dcac604daa282dcfe5'
  is: true
  says: 0x2039f2adc533cc6746d4f9dcac604daa282dcfe5 holds the minter role at the block
  for:
  - evidence-2
- id: mintercode
  code: '0x2039f2adc533cc6746d4f9dcac604daa282dcfe5'
  is: empty
  says: the minter account has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: owner()(address)
  is: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: 489
  says: 'the owner account has sent 489 transactions: a live key'
  for:
  - notes
- id: setminter
  bytecode: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  has: 5b33611eac611a41565b6001600160a01b031614611ed25760405162461bcd60e51b8152600401610d1390614c2f565b61128c600080516020614f6283398151915282612e1e56
  says: setMinter requires the caller to be owner(), then grants MINTER_ROLE to its argument
  for:
  - action
- id: setbyowner
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  data: '0xfca3b5aa0000000000000000000000002222222222222222222222222222222222222222'
  from: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: 0x
  says: setMinter called by the owner succeeds at the block
  for:
  - action
- id: setbyother
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: setMinter(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x2039f2adc533cc6746d4f9dcac604daa282dcfe5'
  reverts_with: 'Ownable: caller is not the owner'
  says: setMinter called by anyone else reverts
  for:
  - notes
- id: paused
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens are minted
  for:
  - what
- id: maxsupply
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: maxSupply()(uint256)
  is: 5
  says: the cap is five tokens
  for:
  - what
- id: tokenname
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: name()(string)
  is: RTEST_RM_V6
  says: the collection's name on chain
  for:
  - what
- id: claimtx
  tx: '0x98d42d987e6b613d52cbb19961a78a7fe678711c85cc45589b2397e617120710'
  to: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  ok: true
  says: a real signed claim (selector 0xc561b3fe) succeeded
  for:
  - evidence-2
- id: no1271
  bytecode: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: minttosel
  selector: '0x59fad1a24c236467faf950fbdeb1eeb21c56cedd'
  fn: mintTo(uint256,address,string)
  says: the code has mintTo
  for:
  - evidence-3
- id: minttominter
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  data: '0x59927bbe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x2039f2adc533cc6746d4f9dcac604daa282dcfe5'
  override:
    '0x2039f2adc533cc6746d4f9dcac604daa282dcfe5':
      code: '0x6000'
  is: 0x
  says: the minter mints a token to a claimant with mintTo, no signature, even with real code at its account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minttoowner
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  data: '0x59927bbe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: 0x
  says: the owner mints a token to a claimant directly with mintTo
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minttoother
  call: '0x4d7250b9ddc0e4b795333010841de128e2c780d1'
  fn: mintTo(uint256,address,string)()
  args:
  - '1'
  - '0x1111111111111111111111111111111111111111'
  - x
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Caller is not a minter nor owner
  says: mintTo checks that the caller is a minter or the owner, not a signature
  for:
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d7250b9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 after the refuter showed mintTo lets the owner or a minter mint directly; the reworked
    card was refuted again and agreed.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode and simulated calls: the claim path recovers with precompile 1 and requires owner() or MINTER_ROLE (a stranger's signature reverts, a minter-role key's succeeds), the minter and owner have no code, mintTo is in the code and succeeds from the minter (even with code at its account) and the owner while a stranger is refused, the contract is unpaused with 2 of 5 minted, and no ERC-1271 selector is present."
  claims: "d8a1ceef102eeb7fd3a336025ee9f4af2211195958a4b528ddebdb642456ccbf"
related: []
---

## What happens

The RTEST_RM_V6 collection mints a token on a claim signed by the owner or a minter. It is not paused, and two of at most five tokens exist. If the signer's account moves to real code, signed claims stop; an EIP-7702 delegation keeps working. The minter or owner can still mint to claimants directly.

## Evidence

- [The claim check](https://etherscan.io/address/0x59fad1a24c236467faf950fbdeb1eeb21c56cedd#code) accepts a signature that recovers to the owner or a minter; one by any other key reverts.
- [A claim](https://etherscan.io/tx/0x98d42d987e6b613d52cbb19961a78a7fe678711c85cc45589b2397e617120710) went through with a signature; the minter 0x2039…fe5 holds the role, its account without code.
- [mintTo](https://etherscan.io/address/0x59fad1a24c236467faf950fbdeb1eeb21c56cedd#code) lets the minter or the owner mint to any address by a direct call; anyone else is refused.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x59fa…cedd. Three entry points jump to one routine (0x2725) that builds an EIP-712 digest of the claim struct (type hash 0x6a9f…d4ad, domain name and version hashes in slots 0x15f and 0x160), recovers it through precompile 1 with all gas forwarded, and requires the result to equal owner() (slot 0xfb) or to hold MINTER_ROLE in the AccessControl mapping at slot 0x65; otherwise it reverts with 'Signature verification error'. Used signatures are recorded ('Signature already used'). Recomputing the October 2022 claim's digest recovers 0x2039…fe5, which holds MINTER_ROLE at the block. A fresh claim signed by a throwaway key reverts at the check, and succeeds when a state override grants that key MINTER_ROLE, so the path is open at the block. setMinter (0xfca3b5aa) is owner-only and grants MINTER_ROLE to any address. mintTo (0x59927bbe) checks only that the caller is the owner or holds MINTER_ROLE ('Caller is not a minter nor owner') and mints to any address; it succeeds at the block from the minter, also with code at its account, and from the owner, up to the supply cap.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: ERC-1271 for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the staticcall to precompile 1 forwards all gas (GAS before STATICCALL), so the higher recovery price does not break it.
- Ruled out: A closed path: not paused, two of five minted, and a claim with a minter's signature succeeds at the block under a role override.
- Ruled out: Copies: nine other addresses share this code per the study; their state was not read here.
- Ruled out: A stored signer with no other path (rotate the signer first): mintTo gives the minter and the owner the same mint by a direct call, so the claim is a signed shortcut; setMinter can also grant a new key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
