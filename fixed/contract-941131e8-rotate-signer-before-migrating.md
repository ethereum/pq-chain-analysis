---
id: contract-941131e8-rotate-signer-before-migrating
format: 2
title: USDC claim validators must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims need three validator signatures; a validator on real code stops counting until the admin replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x941131e857a6100a37298c2c571c7f4c823caded'
  code: bytecode
  code_url: https://etherscan.io/address/0x941131e857a6100a37298c2c571c7f4c823caded#code
  proxy_of: '0xf5656c7d6533c49928ca46e08189d174d285023e'
  copies: 2
  family: 7c54a2b23e957866c1e3adefde6bf6c3
  upgradeable: 'yes'
  admin: '0x568a23222363c923aef0268696b68e43c932e7df'
value:
  usd: 3461
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any validator with addValidator and revokeValidator before that validator's account moves to real
  code.
evidence_level: bytecode
checks:
- id: claimsel
  selector: '0xf5656c7d6533c49928ca46e08189d174d285023e'
  fn: claim(uint256,bytes32,bytes[],address[])
  says: the implementation has the signed claim function
  for:
  - evidence-2
  - justification
  - what
- id: addsel
  selector: '0xf5656c7d6533c49928ca46e08189d174d285023e'
  fn: addValidator(address)
  says: the implementation has addValidator
  for:
  - evidence-2
- id: noerc1271
  bytecode: '0xf5656c7d6533c49928ca46e08189d174d285023e'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: min3
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: minValidator()(uint32)
  is: '3'
  says: three validator signatures are required
  for:
  - evidence-2
  - justification
  - what
- id: vals
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '3'
  says: three validators hold the role
  for:
  - justification
  - what
- id: usdc
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: usdcAddress()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the contract pays in USDC
  for:
  - what
  - whose
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x941131e857a6100a37298c2c571c7f4c823caded'
  is: '3461438253'
  says: the contract holds about 3,461 USDC
  for:
  - what
  - whose
- id: tx1
  tx: '0x0f3ab03ac7677ea7f6102daf1e3ab201fea65ea5dbe2fc49e27f8be95960114e'
  to: '0x941131e857a6100a37298c2c571c7f4c823caded'
  ok: true
  says: a signed claim succeeded
  for:
  - evidence-1
  - justification
  - what
- id: addok
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: addValidator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x3688d570E3A3015EA417549a79547FDbD4AA29D8'
  is: ''
  says: the admin can add a validator
  for:
  - action
  - what
- id: revok
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: revokeValidator(address)()
  args:
  - '0x11c27eC908dCD8aA37A41F0654aA26256f1ac9E1'
  from: '0x3688d570E3A3015EA417549a79547FDbD4AA29D8'
  is: ''
  says: the admin can revoke a validator
  for:
  - action
  - what
- id: addno
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: addValidator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Yata: caller is not admin'
  says: other callers cannot add validators
  for:
  - action
  - what
- id: notpaused
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - notes
- id: dep
  call: '0x941131e857a6100a37298c2c571c7f4c823caded'
  fn: depositOf(address)(uint256)
  args:
  - '0x3d63d018a14ebe525e90d49a03ed3d8764555d34'
  is: '7000000000'
  says: the evidence claimer deposited 7,000 USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-941131e8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users (deposit/depositOf; the evidence claimer deposited 7,000 USDC), not ''not established'';
    the card could add that the operator can refund deposits (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy (implementation 0xf5656c7d, unverified): a claim of its USDC needs ECDSA signatures from
    at least 3 validators (exactly 3 set, all key accounts; no ERC-1271, no fixed gas); the admin (key account)
    can add and revoke validators. Not paused. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter''s objection
    is taken: the USDC is users'' deposits (depositOf records them; the evidence claimer has 7,000 USDC recorded),
    so whose is users; an operator can also refund deposits without validator signatures. Stays a candidate (bytecode
    only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passes on the node, and the signers named in the cited claim are the three current validators, all EOAs; validators the admin can replace before migrating make this a PQ-17 migration notice, INFORMATIONAL, impact liveness."
  claims: "afb454e197edb830b12a4a8a44a7aa2f414788f10cf13359dcfba2cd5646b006"
related: []
---

## What happens

This contract holds USDC and pays claims that carry ECDSA signatures from its validators; at least three are required and three are set. A validator whose account takes real code stops counting, so claims stop; an EIP-7702 delegation keeps working. The admin can add and revoke validators.

## Evidence

- [A claim](https://etherscan.io/tx/0x0f3ab03ac7677ea7f6102daf1e3ab201fea65ea5dbe2fc49e27f8be95960114e) that succeeded with the three validators' signatures.
- [The code](https://etherscan.io/address/0xf5656c7d6533c49928ca46e08189d174d285023e#code) has claim, addValidator, revokeValidator and setMinValidator; minValidator is 3 at the block.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy. claim(uint256,bytes32,bytes[],address[]) (selector 0xbcc2eb97) recovers signatures with the ecrecover precompile, forwarding all gas (GAS then STATICCALL at byte 9738), and needs minValidator (3) holders of VALIDATOR_ROLE. Three role members are set, all EOAs, the same three addresses recovered in the claims of block 15,929,288. addValidator and revokeValidator revert 'Yata: caller is not admin' for other callers and succeed from the DEFAULT_ADMIN_ROLE holder 0x3688d570..., an EOA with nonce 13.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: Paused: paused() is false at the block.

### Questions

- Whose USDC this is (depositors or the operator) is not shown by a check on unverified code.
- No call reached this address in the 90 days before the block; whether claims still happen is not known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
