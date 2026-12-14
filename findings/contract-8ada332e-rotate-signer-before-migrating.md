---
id: contract-8ada332e-rotate-signer-before-migrating
format: 2
title: Auction owner must replace the pool signer before it takes real code
status: candidate
severity: INFORMATIONAL
justification: New pools stop if the signer's account takes real code; the owner can set a new signer today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d#code
  proxy_of: '0xb8b81d951ae6c5b6264aac150a976ff86329f3b9'
  copies: 2
  family: 46dc363fc0f989769b335ce8f099e9cf
  upgradeable: 'yes'
  admin: '0x075879e395ac48712471f3d9db26f64ccdcc13c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner from the owner account to install a new signer before the current signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  fn: signer()(address)
  is: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  says: signer() returns the stored signer key
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: ec
  bytecode: '0xb8b81d951ae6c5b6264aac150a976ff86329f3b9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xb8b81d951ae6c5b6264aac150a976ff86329f3b9'
  has: 5b6099546001600160a01b039081169116146139aa57
  says: the implementation compares the recovered address with the address in slot 0x99 before reverting 'invalid
    signature'
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: create-live
  call: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  data: '0x5997ea5e00000000000000000000000000000000000000000000000000000000077777770000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000094c51733f83000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000001800000000000000000000000007ae89e0730cc05ecf952f6eb9b5ec19083342699000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000006a94d74f4300000000000000000000000000000000000000000000000000000000000064ddda880000000000000000000000000000000000000000000000000000000000000258000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c542d4e4654204d7574616e7420456e676c6973682041756374696f6e000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000248b000000000000000000000000000000000000000000000000000000000000248c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018041866663b077bb6bf2baffaea2451a2472ed70000000000000000000000000000000000000000000000000494654067e100000000000000000000000000000000000000000000000000000000000000000041fa9945a453acef7a98e9e9a2c6dfba315ccd94ef3e6f7e76cf9c022c50fbe9b22ae08c5698e121e4bb5a82234babd1e7ccf43664acc1bba04141e50a56934f691b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x18041866663b077bb6bf2baffaea2451a2472ed7'
  reverts_with: invalid signature
  says: a pool-creation call with a fresh id, a future deadline and a signature not from the signer reverts with
    'invalid signature'
  for:
  - what
- id: setter
  bytecode: '0xb8b81d951ae6c5b6264aac150a976ff86329f3b9'
  has: 5b609980546001600160a01b0319166001600160a01b039290921691909117905556
  says: the implementation has code that writes a new address into slot 0x99
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-sets
  call: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: 0x
  says: setSigner called from the owner account succeeds
  for:
  - action
  - justification
  - what
- id: not-owner
  call: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'setSigner called from another account reverts with ''Ownable: caller is not the owner'''
  for:
  - evidence-1
  - what
- id: owner
  call: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: owner() returns the owner account
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: admin-owner
  call: '0x075879e395ac48712471f3d9db26f64ccdcc13c9'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: owner() of the proxy admin returns the same owner account
  for:
  - notes
- id: no1271
  selector: '0xb8b81d951ae6c5b6264aac150a976ff86329f3b9'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the isValidSignature selector is absent from the implementation's code
  for:
  - what
- id: tx
  tx: '0xce63204be14298002d10ba826f5eb7e023e511ffcabedbfbabd3b39db117c6f2'
  to: '0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d'
  ok: true
  says: the transaction calls this address and succeeds
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ada332e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: pool creation needs one stored signer key; the owner
    can replace it with setSigner today. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "376264db00e929cad9579599cc2f9a6256e6ef5474e71874c6a6cd59ee041620"
related: []
---

## What happens

Pool creation on this auction contract needs an ECDSA signature from one stored signer key. Pool creation is open: a fresh request reaches the signer check. If the signer's account takes real code, creation stops; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [code](https://etherscan.io/address/0xb8b81d951ae6c5b6264aac150a976ff86329f3b9#code) recovers the signer with ECDSA and compares it with one stored key; owner-only setSigner replaces it.
- A pool was created through the signed path in [this transaction](https://etherscan.io/tx/0xce63204be14298002d10ba826f5eb7e023e511ffcabedbfbabd3b39db117c6f2).

## Reviewer notes

### Mechanism

The proxy 0x8ada332ea4a16c08c033b1f17682a8c0d8bb275d runs 0xb8b81d951ae6c5b6264aac150a976ff86329f3b9 (unverified; code hash matches the dossier). Pool creation (selector 0x5997ea5e) calls an internal check at 0x388d: it reverts 'signature expired' when the deadline has passed, hashes the request with the caller and chain id, recovers the signer with the ecrecover precompile forwarding all gas (0x3e6b), and compares the result with the address in slot 0x99 (0x395a), reverting 'invalid signature'. A second caller of the same check sits at 0x3545 (probably the bid function 0x67b84648). One key gates both paths. signer() returns 0xaa425b2843ac25fdf4f13648c0e539f1ff40b607, an account with no code. setSigner (0x6c19e783) runs onlyOwner, refuses the zero address ('invalid signer') and writes slot 0x99 (0x3590-0x35b0). owner() is 0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7, an account with no code; an eth_call of setSigner from it succeeds at the block, and from another account reverts 'Ownable: caller is not the owner'. The same account owns the proxy admin 0x075879e395ac48712471f3d9db26f64ccdcc13c9, so it can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with real code: the implementation has no isValidSignature selector, and the recovered address is compared with the stored key directly. No contract can rely on an isValidSignature answer from this address.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL at 0x3e6a), so nothing breaks with nobody migrating.
- Ruled out: An unset key: slot 0x99 holds a nonzero signer, so no junk-signature question arises.
- Ruled out: A closed path: an eth_call of pool creation with a fresh id and a future deadline reaches 'invalid signature', so the guards before the signer check pass at the block.
- Ruled out: Bids on the four existing pools revert at the block with 'Address: insufficient balance' before any signature check, from the original creator account; this is not an effect of the change.
- Ruled out: The family has a second address running this code; this card covers this address only.

### Questions

- Who holds the signer key? The action addresses the owner, who can replace it whoever holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
