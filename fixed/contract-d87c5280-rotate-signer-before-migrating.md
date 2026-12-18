---
id: contract-d87c5280-rotate-signer-before-migrating
format: 2
title: Vault refuses signed prices if its price signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the price signer moves its account to real code; operators can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd87c52809a972fdae2dbab69d438510f17f7409a#code
  proxy_of: '0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0b05b4c57e3341b3eb1063a458e4610932c562b9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new price signer with setPriceSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  fn: priceSigner()(address)
  is: '0xee68373b78fcbe49ccdaed5bca47cf13a9b729c1'
  says: the stored price signer at the block
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xee68373b78fcbe49ccdaed5bca47cf13a9b729c1'
  is: empty
  says: the price signer's account has no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xee68373b78fcbe49ccdaed5bca47cf13a9b729c1'
  is: 0
  says: the price signer has never sent a transaction, so it is presumed live
  for:
  - notes
- id: sig-b909
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0xb909c3cf000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Data not from trusted signer
  says: the state-changing function 0xb909c3cf refuses a price signed by another key
  for:
  - evidence-1
  - what
- id: sig-8090
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x80901228000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Data not from trusted signer
  says: function 0x80901228 refuses a price signed by another key
  for:
  - what
- id: sig-d03d
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0xd03d9c2a000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Data not from trusted signer
  says: function 0xd03d9c2a refuses a price signed by another key
  for:
  - what
- id: msg-bytes
  bytecode: '0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5'
  has: 44617461206e6f742066726f6d2074727573746564207369676e6572
  says: the implementation holds the revert text of the signer comparison
  for:
  - evidence-1
- id: ecdsa-bytes
  bytecode: '0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation holds the revert texts of an ECDSA recovery library
  for:
  - what
- id: all-gas
  bytecode: '0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5'
  has: 855afa158015
  says: the one precompile-shaped static call forwards all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: no-1271
  bytecode: '0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5'
  has: 1626ba7e
  absent: true
  says: the implementation never names the ERC-1271 selector
  for:
  - what
- id: maxage
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  fn: MAX_PRICE_AGE_SECONDS()(uint256)
  is: 600
  says: a signed price is accepted for at most 600 seconds
  for:
  - what
- id: rotate-op1
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb12779d4d00db5b851834b057df2ff6b8e87779a'
  is: 0x
  says: operator 0xb12779d4d00db5b851834b057df2ff6b8e87779a can replace the price signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-op2
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x58092273a044d6e1d23b5095ae873f6e24e906ed'
  is: 0x
  says: operator 0x58092273a044d6e1d23b5095ae873f6e24e906ed can replace the price signer at the block
  for:
  - action
  - evidence-2
  - what
- id: rotate-op3
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x405575eca1422b464c539e4db9f639b85d0b8e9f'
  is: 0x
  says: operator 0x405575eca1422b464c539e4db9f639b85d0b8e9f can replace the price signer at the block
  for:
  - action
  - evidence-2
  - what
- id: rotate-op4
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdac26bf679a57c10e1c1f41f547a9af073505a86'
  is: 0x
  says: operator 0xdac26bf679a57c10e1c1f41f547a9af073505a86 can replace the price signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-count
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 4
  says: four accounts hold the operator role
  for:
  - evidence-2
- id: rotate-other
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0x63323ddd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not an Operator
  says: a caller without the role cannot replace the price signer
  for:
  - evidence-2
- id: safe-threshold
  call: '0xdac26bf679a57c10e1c1f41f547a9af073505a86'
  fn: getThreshold()(uint256)
  is: 2
  says: the operator Safe needs 2 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0xdac26bf679a57c10e1c1f41f547a9af073505a86'
  fn: getOwners()(address[])
  is:
  - '0x36f1bb392841827d3808a3b209031a12235c8bce'
  - '0x6293d0a4477aec20ff972e155fdc0f4030529f11'
  - '0x405575eca1422b464c539e4db9f639b85d0b8e9f'
  - '0x108d6d3b9bc80ba27c3eb7606f150dec6eee53dd'
  says: the Safe has four owners
  for:
  - notes
- id: pa-owner
  call: '0x0b05b4c57e3341b3eb1063a458e4610932c562b9'
  fn: owner()(address)
  is: '0xdac26bf679a57c10e1c1f41f547a9af073505a86'
  says: the proxy admin is owned by the same 2-of-4 Safe
  for:
  - notes
- id: sig-c99c
  call: '0xd87c52809a972fdae2dbab69d438510f17f7409a'
  data: '0xc99c9aaf000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Data not from trusted signer
  says: function 0xc99c9aaf refuses a price signed by another key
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
- who: r-d87c5280, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: four functions, not three, refuse a price unless the stored signer signed it: 0xc99c9aaf
    also calls the signer check (reverts ''Data not from trusted signer''); the card should say four functions (the
    card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running unverified 0x77aaeffd). PQ-17 INFORMATIONAL, filed as a candidate (bytecode
    evidence): the vault (RampVault in its strings) refuses a price unless the stored price signer signed it with
    ECDSA within 600 seconds; four operator-role holders, one a 2-of-4 Safe, can setPriceSigner. Correction: the
    refuter showed a fourth signed function (0xc99c9aaf) that the card missed; the card now says four functions,
    with the refuter''s call as check sig-c99c. Open: whether the vault is still used and who holds the signer key.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "133fb9b088754237af6465544bcf4c5de53b8b5ccb739e37d60778bf9f29d029"
related: []
---

## What happens

Four functions of this vault refuse a price unless the stored price signer signed it with ECDSA in the last 600 seconds. If that signer's account moves to real code, they refuse every price until an operator installs a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation](https://etherscan.io/address/0x77aaeffdc07bb6427edf5ba5c8fd111584dfaad5#code) reverts with "Data not from trusted signer" when a price carries another key's signature.
- Four [operators](https://etherscan.io/address/0xd87c52809a972fdae2dbab69d438510f17f7409a#readProxyContract), one a 2-of-4 Safe, can call setPriceSigner at this block; other callers are refused.

## Reviewer notes

### Mechanism

The proxy runs unverified code whose strings name RampVault. Functions 0xb909c3cf (state-changing, EOA callers only; it holds the text 'Cannot withdraw bridged tokens'), 0x80901228 and 0xd03d9c2a take a price, a timestamp and (v, r, s); they hash them as an Ethereum signed message, recover the signer with an OpenZeppelin-style ECDSA library (STATICCALL to the precompile with all remaining gas), require it to equal the stored priceSigner, and require the timestamp within MAX_PRICE_AGE_SECONDS (600). setPriceSigner (0x63323ddd) replaces the key; callers without the operator role are refused with 'Not an Operator'. Under EIP-8151 a price signer with real code recovers to nothing and every signed price is refused until an operator installs a new key. Read from a decompilation and from calls at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS (bytes 85 5a fa), so the 6,100-gas price does not break it by itself.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a dead rotation: setPriceSigner succeeds at the block from each of the four OPERATOR_ROLE members, among them a Safe 1.3.0 with threshold 2 of 4 owners, which also owns the proxy admin and can upgrade.
- Ruled out: an unset key: priceSigner is set to an account with no code and nonce 0, presumed live.
- Ruled out: a fixed-gas or rechecked-signature issue: the signed price is checked when it is submitted, within 600 seconds of signing, so no party holds it for later.

### Questions

- Is the vault still in use, and which tokens does it hold? The dossier has no activity or token list, and no log scan was made; its priced value reads $0.
- Who holds the price signer key (the team's backend or a third party)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
