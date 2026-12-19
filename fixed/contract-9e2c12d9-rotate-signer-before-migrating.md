---
id: contract-9e2c12d9-rotate-signer-before-migrating
format: 2
title: New auction pools need the stored signer's key, replace it before it migrates
status: candidate
severity: INFORMATIONAL
justification: New pools need the stored signer's ECDSA signature; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  label: 'deployed by Bounce Finance: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee#code
  proxy_of: '0xc94d0b92399f4331df32ebcb2315b456840bee17'
  copies: 2
  family: 6a6626ea562a52217b91bdfe7932b289
  upgradeable: 'yes'
  admin: '0x30c081dc8f84044f7b8e969933b8114d1d3b5372'
value:
  usd: 1842
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  fn: signer()(address)
  is: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  says: the stored signer key at the block
  for:
  - justification
- id: signereoa
  code: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: owner
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  fn: owner()(address)
  is: '0xff6b84601f1724dc5fab0f4b90f3e68e9a6f414e'
  says: the owner is a live contract account
  for:
  - action
  - evidence-3
  - justification
- id: safe
  call: '0xff6b84601f1724dc5fab0f4b90f3e68e9a6f414e'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - action
  - evidence-3
- id: rotate
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xff6b84601f1724dc5fab0f4b90f3e68e9a6f414e'
  is: 0x
  says: the owner can call setSigner with a new key
  for:
  - action
  - evidence-3
  - justification
- id: notowner
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can replace the signer
  for:
  - action
  - evidence-3
- id: createtx94
  tx: '0xa6a901ba9615b5eb52906047306b2c3b8bb1e30791bad36a2253f883f818874c'
  to: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  ok: true
  says: a real transaction (creator's nonce 15) created pool 94 via the signed pool-creation function
  for:
  - evidence-1
  - what
  - whose
- id: createtx95
  tx: '0x1930dcbb103a6768ea1fb909ace09165ac16259af0de6aefe4665548a6b02028'
  to: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  ok: true
  says: a real transaction (creator's nonce 17) created pool 95 via the signed pool-creation function
  for:
  - evidence-2
  - what
  - whose
- id: createdeadline
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0xdb4e9d77000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: signature expired
  says: the creation function checks a signature deadline before anything else
  for:
  - what
- id: createsiglen
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0xdb4e9d77000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature length'
  says: with a future deadline and no signature, creation fails on the ECDSA check
  for:
  - justification
  - what
- id: createfromowner
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0xdb4e9d77000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xff6b84601f1724dc5fab0f4b90f3e68e9a6f414e'
  reverts_with: 'ECDSA: invalid signature length'
  says: calling from the owner Safe itself fails on the same ECDSA check, not an owner check
  for:
  - whose
- id: root95
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0x688a8197000000000000000000000000000000000000000000000000000000000000005f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: pool 95's whitelist root is unset (zero), so swap() needs no proof
  for:
  - notes
- id: flag95
  call: '0x9e2c12d9240bf267fbebd510d47ac3abd4d9d9ee'
  data: '0x1c48b4d3000000000000000000000000000000000000000000000000000000000000005f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: pool 95 is the fixed-swap type that uses this whitelist check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e2c12d9-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fixed-swap auction behind an EIP-1967 proxy (implementation 0xc94d0b92, unverified). Its two
    pool-creation functions (0xdb4e9d77, 0xd7caafbd) accept a new pool only with the stored signer''s ECDSA signature
    (bytecode compares with slot 0x99, signer()), for every caller including the owner. There is no ERC-1271 path.
    Pools 94 and 95 were created this way (txs 0xa6a901ba…, 0x1930dcbb…). The owner, a 2-of-3 Safe, can replace
    the signer with setSigner. Re-rated LOW -> INFORMATIONAL PQ-17. Holds about 1.01 ETH. Creation is dormant but
    not closed. History: the author''s first card was about signed swaps. The first refuter showed that swap() lets
    any buyer into a public pool (zero whitelist root) without a signature, which is the auction''s design. The
    author rewrote the card around pool creation, and the second refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pool creation (0xdb4e9d77) fails the ECDSA check even from the owner Safe; signer() is a stored EOA key that setSigner (owner-only, checked) replaces"
  claims: "556a3e474354e541b65b03bce18a533193a2caa3a752c975eec826f8a119312d"
related: []
---

## What happens

This auction contract opens a new pool only when the creator supplies an ECDSA signature from one stored signer key. If that signer's account takes real code, new pools stop being createable; an EIP-7702 delegation keeps working.

## Evidence

- [tx](https://etherscan.io/tx/0xa6a901ba9615b5eb52906047306b2c3b8bb1e30791bad36a2253f883f818874c) created pool 94 by calling the pool-creation function with a signature appended.
- [tx](https://etherscan.io/tx/0x1930dcbb103a6768ea1fb909ace09165ac16259af0de6aefe4665548a6b02028) created pool 95 the same way, 287 blocks later.
- [setSigner](https://etherscan.io/address/0xc94d0b92399f4331df32ebcb2315b456840bee17#code) replaces the signer; only the owner, a 2-of-3 Safe, can call it.

## Reviewer notes

### Mechanism

Unverified implementation 0xc94d0b92 behind an EIP-1967 proxy (admin a ProxyAdmin). The pool-creation function (selector 0xdb4e9d77, a sibling 0xd7caafbd behaves the same) takes a Pool struct, a deadline and a bytes signature; it reverts 'signature expired' if the deadline has passed, hashes the call (including the caller's own address and chainid) with an eth_sign prefix, recovers the ECDSA signer and compares it (bytecode PC 0x3d38-0x3d48: SLOAD slot 0x99, the signer() slot, masked to an address and EQ'd against the recovered value) to the stored signer, reverting 'invalid signature' on a mismatch; calling with an empty signature reverts 'ECDSA: invalid signature length' from the owner Safe itself exactly as from an unrelated address, so the gate is the signature, not msg.sender or the owner. Two real transactions (nonce 15 and 17 of the creator 0xF7Eb4967, both to this proxy, both status 1) used this selector to create pools 94 and 95, whose on-chain parameters (token0, amount0, amount1, openAt, closeAt) match the decoded calldata exactly. setSigner(address) (0x6c19e783) is onlyOwner; the owner is a Safe 1.3.0, threshold 2. Signer 0xAa425B28 is an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: swap(uint256,uint256,bytes32[]) already lets any buyer into a pool whose whitelist root is unset, with no signature at all: this is the auction's public-pool design, not an EIP-8151 fault, and is out of this card.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the implementation.
- Ruled out: msg.sender or owner gating: calling the creation function with an invalid-length signature reverts the same way whether the caller is the owner Safe or an arbitrary address.
- Ruled out: unverified source: Sourcify and Blockscout hold no verified source for 0xc94d0b92 (checked 2026-12-10).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
