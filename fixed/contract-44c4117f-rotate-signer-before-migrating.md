---
id: contract-44c4117f-rotate-signer-before-migrating
format: 2
title: Fixed-price swap stops creating pools if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  code: bytecode
  code_url: https://etherscan.io/address/0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04#code
  proxy_of: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  copies: 1
  upgradeable: 'yes'
  admin: '0x075879e395ac48712471f3d9db26f64ccdcc13c9'
value:
  usd: 3
  basis: held
activity: {}
impact: liveness
action: Have the owner set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 5b604080513360208083019190915281830187905246606083015260808083018790528351808403909101815260a090920190925280519101207f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c829052603c902061379d8185613a00565b6099546001600160a01b03908116911614
  says: hashes caller, request hash, chain id and expiry as a signed message, recovers it and compares with the
    signer in slot 0x99
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to the ecrecover precompile (address 1) with all remaining gas, not a fixed
    amount
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: slot
  storage: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  slot: '0x99'
  is: '0x000000000000000000000000aa425b2843ac25fdf4f13648c0e539f1ff40b607'
  says: the proxy's slot 0x99, which the check compares with, holds the signer 0xaa42…b607
  for:
  - what
- id: signer
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  fn: signer()(address)
  is: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  says: signer() returns 0xaa42…b607
  for:
  - what
- id: signercode
  code: '0xaa425b2843ac25fdf4f13648c0e539f1ff40b607'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: create1
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  data: '0xd7caafbd00000000000000000000000000000000000000000000000000000000000bde310000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006b49d5e8000000000000000000000000000000000000000000000000000000006b49d5e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: pool creation (0xd7caafbd) signed by a key that is not the signer reverts with 'invalid signature'
  for:
  - evidence-1
  - what
- id: create2
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  data: '0xdb4e9d7700000000000000000000000000000000000000000000000000000000000bde310000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006b49d5e8000000000000000000000000000000000000000000000000000000006b49d5e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: the second pool-creation function (selector 0xdb4e9d77) refuses the same signature the same way
  for:
  - what
- id: usedmsg
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 1c1bdbdb081b595cdcd859d9481d5cd959
  says: the creation path records each signed message and refuses a reused one ('pool message used')
  for:
  - notes
- id: dispatch
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 636c19e7831461051057
  says: selector 0x6c19e783, setSigner(address), is dispatched to 0x0510
  for:
  - action
  - evidence-2
- id: setsigner
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 5b6110e361271a565b610ea98161283656
  says: setSigner (0x10db) runs the owner check at 0x271a, then the routine at 0x2836
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 5b6033546001600160a01b031633146110fe57
  says: the routine at 0x271a lets only the address in slot 0x33 (the owner) through
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store
  bytecode: '0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51'
  has: 5b609980546001600160a01b0319166001600160a01b0392909216919091179055
  says: the routine at 0x2836 writes the new non-zero signer into slot 0x99
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: the owner is 0xc6a3…10d7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerslot
  storage: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  slot: '0x33'
  is: '0x000000000000000000000000c6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: slot 0x33, which the owner check reads, holds 0xc6a3…10d7
  for:
  - action
- id: ownercode
  code: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: 687
  says: the owner has sent 687 transactions, so its key is in use
  for:
  - justification
- id: padmin
  call: '0x075879e395ac48712471f3d9db26f64ccdcc13c9'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: the proxy's admin contract is owned by the same account, which can also upgrade the proxy
  for:
  - notes
- id: count
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  fn: getPoolCount()(uint256)
  is: 4
  says: four pools have been created
  for:
  - what
- id: pool3
  call: '0x44c4117f2b97b5e7b0e6c3bd144894c7a1b5cf04'
  data: '0xac4afa380000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000825282945ea67bd8f6d081a67ea54803d4f3e177000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000065406b5800000000000000000000000000000000000000000000000000000000654116700000000000000000000000000000000000000000000000000000000000000000'
  says: the last pool opened at 1698720600 and closed at 1698764400 (2023-10-31)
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
- who: r-44c4117f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The proxy 0x44c4117f over unverified code 0x03ccaeec (added as a row
    in this lane; the code matches Bounce''s audited checkCreator, a lead only) creates pools (0xd7caafbd, 0xdb4e9d77)
    only with an ECDSA signature from the signer in slot 0x99 (0xaa42..b607, no code), all gas forwarded, no ERC-1271;
    the owner 0xc6a3..10d7 (no code, 687 transactions, also owns the proxy admin) can replace it with setSigner:
    PQ-17 migration notice, INFORMATIONAL. All four pools closed in October 2023; swapPermit uses the same check.
    It holds 3.3 USDT. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections. No
    corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with slot 0x99 (no ERC-1271); setSigner is onlyOwner and writes slot 0x99; the owner key is live (687 txs); signer has no code."
  claims: "e3fcca580f436ef1aac1a82fdbda9cf3671e4a14a59847a6ee19856f334999a1"
related: []
---

## What happens

Creating a pool needs an ECDSA signature from one stored signer key, an account without code. If that account takes real code, creation stops; an EIP-7702 delegation keeps working. The owner can replace the signer. Its four pools closed in October 2023.

## Evidence

- The [bytecode](https://etherscan.io/address/0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51#code) recovers the signature and compares it with the stored signer; another key's signature gets 'invalid signature'.
- In the same [bytecode](https://etherscan.io/address/0x03ccaeecb9d3ad2d029e114833525e23a8a3bd51#code), setSigner lets only the owner write a new signer.

## Reviewer notes

### Mechanism

The proxy runs unverified code. Both pool-creation functions (0xd7caafbd, 0xdb4e9d77) take the pool request, an expiry and a signature. The check at 0x36e6 requires the expiry to be in the future, hashes abi.encode(msg.sender, request hash, chainid, expiry) as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (all remaining gas to address 1) and requires the result to equal slot 0x99, the signer; otherwise 'invalid signature'. The creation path also marks each message used. A second call site of the same check sits in a swap path (0x1bd9). setSigner (0x6c19e783) is onlyOwner (slot 0x33) and writes a non-zero address into slot 0x99. The owner is an account in use (687 transactions) and also owns the proxy's admin contract. The signer key has never sent a transaction, so it is presumed live; it only signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: A closed path: at the block both creation functions reach the signer comparison and refuse another key's signature, so creation is open.
- Ruled out: Not in use: this proxy holds its own owner, signer and four pools; the dossier lists no other copy of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
