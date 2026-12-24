---
id: contract-87e321f2-signer-key
format: 2
title: "Bridge pays claims on one stored key's forgeable ECDSA signature"
status: candidate
severity: MEDIUM
justification: "One forged key mints or pays out tokens; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x87e321f2bef7111b8c3c311da5156fc605bcfe76#code
  proxy_of: "0xf0e9317e5861b318807f15998003e365d46c9022"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11"
value:
  usd: 6
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on claims."
evidence_level: bytecode
checks:
- id: "claimsel"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x634a04864214"
  says: "the claim function's entry selector is in the runtime code"
  for: [what, evidence-1]
- id: "eip191"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the claim's message is hashed behind the Ethereum signed-message prefix"
  for: [evidence-1]
- id: "sbound"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: "the recovery applies the standard ECDSA library's s-value bound and calls the precompile with all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "invalidsig"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x4252494447453a20696e76616c6964207369676e6174757265"
  says: "a signature that does not match the stored key reverts 'BRIDGE: invalid signature'"
  for: [what, evidence-1]
- id: "spentmark"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x105b1c9958591e481cdc195b9d"
  says: "a claim hash already used reverts 'Already spent', so a claim cannot be replayed"
  for: [notes]
- id: "mintsel"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x6340c10f1960e01b"
  says: "the claim's payout can mint the claimed token"
  for: [what]
- id: "transfersel"
  bytecode: "0xf0e9317e5861b318807f15998003e365d46c9022"
  has: "0x63a9059cbb60e01b"
  says: "the claim's payout can move the token to the recipient"
  for: [what]
- id: "signer"
  call: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  fn: "signer()(address)"
  is: "0x4a68e0df7451aaaf0292663a10554e565b48d0fe"
  says: "the stored signing key at the block"
  for: [what, evidence-1]
- id: "signerslot"
  storage: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  slot: "0xcc"
  is: "0x0000000000000000000000004a68e0df7451aaaf0292663a10554e565b48d0fe"
  says: "the signing key sits in storage, in the slot the claim's check compares the recovered address against"
  for: [evidence-1]
- id: "owner"
  call: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  fn: "owner()(address)"
  is: "0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11"
  says: "the owner at the block, the only account that can install a new signing key"
  for: [evidence-3]
- id: "setgate"
  call: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  fn: "setSigner(address)"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x0000000000000000000000000000000000000009"
  reverts_with: "Ownable: caller is not the owner"
  says: "only the owner can install a new signing key"
  for: [evidence-3]
- id: "claimtx"
  tx: "0xec0d679f191eccf6d34fc4d6f5554d8bfd46338240e9d1744ff473fb70a3a9ee"
  to: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  ok: true
  says: "the one claim, a July 2023 transaction that succeeded with a signature from the stored key"
  for: [evidence-2, what]
- id: "upgrade"
  call: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  data: "0x3659cfe6000000000000000000000000f0e9317e5861b318807f15998003e365d46c9022"
  from: "0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11"
  is: "0x"
  says: "an upgrade passes when 0xcd91…2f11 calls it"
  for: [evidence-3, justification, action, notes]
- id: "upgrade-other"
  call: "0x87e321f2bef7111b8c3c311da5156fc605bcfe76"
  data: "0x3659cfe6000000000000000000000000f0e9317e5861b318807f15998003e365d46c9022"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-87e321f2-rotate-signer-before-migrating
---

## What happens

This bridge mints or pays out a token when a claim carries an ECDSA signature from one stored key. A quantum attacker who derives that key can sign claims to itself for every token the bridge holds or mints.

## Evidence

- [The claim](https://etherscan.io/address/0xf0e9317e5861b318807f15998003e365d46c9022#code) recovers the signer with ECDSA and reverts unless it is the stored key.
- [A signed claim](https://etherscan.io/tx/0xec0d679f191eccf6d34fc4d6f5554d8bfd46338240e9d1744ff473fb70a3a9ee) went through in 2023.
- The [owner](https://etherscan.io/address/0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11) can upgrade the code and store another key.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xf0e9317e. The claim (0x4a048642) takes a token, a recipient, a network name, a source transaction and a signature, refuses a used claim hash, recovers with ECDSA over the eth-signed hash and requires the address in slot 0xcc. It then mints a token flagged mintable, or transfers it. setSigner and upgradeTo are the owner's. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 855 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf0e9317e5861b318807f15998003e365d46c9022
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xcd91fa1da682620552ba422cb93a2e8c4e2d2f11
- Sourcify for 0x87e321f2bef7111b8c3c311da5156fc605bcfe76: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xf0e9317e5861b318807f15998003e365d46c9022: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $6
- Ruled out: replaying an old claim: its hash is marked as spent.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
