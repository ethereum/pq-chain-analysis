---
id: contract-d3094d86-signer-upgrade-only
format: 2
title: Two-key wallet loses its signed calls if a key holder moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; that key leaves the wallet only by an upgrade both keys
  sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5#code
  proxy_of: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before key 0x00554ccc or 0x618bccf8 takes real code, both sign an upgrade replacing it and swap it in the
  owner list.
evidence_level: bytecode
checks:
- id: threshold
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the threshold slot that execute reads before checking signatures holds 2
  for:
  - evidence-1
  - justification
  - what
- id: notenough
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0xd4fa4534000000000000000000000000d3094d86eacd7b3d887a5e6861e17cd2aae905b5000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a48c37a85f905799f30f3490fd1e1eec50e049d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not enough signatures provided
  says: 'execute refuses a call that carries one signature: two are needed'
  for:
  - evidence-1
  - what
- id: sigfail
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0xd4fa4534000000000000000000000000d3094d86eacd7b3d887a5e6861e17cd2aae905b5000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a48c37a85f905799f30f3490fd1e1eec50e049d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000021b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signature validation failure
  says: execute recovers two ECDSA signatures from keys outside the stored signer set and refuses the call
  for:
  - evidence-1
  - what
- id: selfcall
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0xd4fa4534000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a48c37a85f905799f30f3490fd1e1eec50e049d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000021b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not a self-call
  says: execute only calls the wallet itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: upgrade
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  fn: upgradeTo(address)()
  args:
  - '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only callable from within contract
  says: upgradeTo can be called only by the wallet itself, that is through execute signed by two signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: implslot
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  says: the proxy runs the implementation at 0xa48c37a8 through its fallback
  for:
  - notes
- id: nonce0
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0x05c410410b7fbb14e05a13d481c27587a62ba9161ea30bddc6a28788cc5f6196'
  is: 0
  says: 'the nonce execute increments after each signed call is still 0: no signed call has run'
  for:
  - what
- id: no1271
  bytecode: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  has: 631626ba7e
  absent: true
  says: the proxy never pushes the ERC-1271 isValidSignature selector, so it does not ask a signer with code
  for:
  - what
- id: no1271old
  bytecode: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  has: 6320c13b0b
  absent: true
  says: the proxy never pushes the legacy isValidSignature selector either
  for:
  - what
- id: implowners
  bytecode: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  has: 4475706c6963617465206f776e6572
  says: the implementation keeps its own owner list (its code holds the text Duplicate owner)
  for:
  - notes
- id: signer1
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: 1
  says: 0x00554ccc is in the proxy's signer mapping (keccak(abi.encode(signer, base)))
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer2
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0xb6c1c7a87d79bd721528c13310f321210105136879f59684e0189d81e6d77b48'
  is: 1
  says: 0x618bccf8 is in the proxy's signer mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: implowner1
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0xe846ef434e62413da142b63c7a2906576518f2abba7ee6fc1d0ba034334c6ddc'
  is: 1
  says: 0x00554ccc is an owner in the implementation's owner mapping (slot 0) in the proxy's storage
  for:
  - action
  - what
- id: implowner2
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0xb54ac6a88b33ce7358a6dd5b777f90bcd7a739b9e59ea25432acb4c52a131da2'
  is: 1
  says: 0x618bccf8 is an owner in the implementation's owner mapping
  for:
  - action
  - what
- id: owner1nonce
  nonce: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: 429
  says: the first signer has sent 429 transactions
  for:
  - action
- id: owner2nonce
  nonce: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: 0
  says: the second signer has never sent a transaction
  for:
  - action
- id: createtx
  tx: '0x216139df975cb0377812631bbacc1ba7ac492ff475deb76cbaf177b6fbce3ad1'
  ok: true
  says: the deployment by 0x00554ccc, whose constructor sets both signers and initializes the implementation with
    the same two owners
  for:
  - notes
- id: onesig
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0x52712770000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signature validation failure
  says: the ETH withdrawal 0x52712770, open to any caller, lets one 65-byte signature past its count check and recovers
    it
  for:
  - what
- id: ownerlistguard
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0x3985b20b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid caller address
  says: the implementation's owner functions refuse a caller who is neither an owner nor the wallet
  for:
  - notes
- id: ownerlistsig
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0x19db1e340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  reverts_with: Invalid signature length
  says: the owner-list function called directly by the live owner still demands signatures
  for:
  - action
- id: implsignerowner
  bytecode: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  has: 5369676e6572206973206e6f74206f776e6572
  says: the implementation checks recovered signers against its owner list ('Signer is not owner')
  for:
  - what
- id: no1271impl
  bytecode: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - what
- id: no1271oldimpl
  bytecode: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature
  for:
  - what
- id: slot4
  storage: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  slot: '0x4'
  is: 40000000000000000
  says: 0.04 ETH, the value limit passed to the implementation's initializer
  for:
  - notes
- id: ownercaller
  call: '0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5'
  data: '0x3985b20b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  reverts_with: Invalid signature length
  says: the owner 0x00554ccc passes the caller check of the implementation's settings function and is then asked
    for signatures
  for:
  - notes
- id: limitmsg
  bytecode: '0xa48c37a85f905799f30f3490fd1e1eec50e049d0'
  has: 5769746864726177616c20616d6f756e742065786365656473206e6f6e207365
  says: the implementation refuses withdrawals above a non-secured value limit ('Withdrawal amount exceeds non se...')
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-d3094d86, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 2-of-2 proxy wallet over unverified 0xa48c37a8 (bytecode): execute needs two distinct signers from
    the proxy''s own list, which only an upgrade both sign can change; no ERC-1271. Refuter 1 objected that the
    implementation''s owner list and one-signature withdrawal were missing: the author rewrote the card (both steps
    and both keys, 0x00554ccc with 429 txs and 0x618bccf8, in the action; the one-signature limit stays a question,
    untestable at 0 ETH); a fresh refuter agreed. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 proxy wallet over unverified 0xa48c37a8 (bytecode): execute needs two distinct signers from the proxy's own list, which only an upgrade both sign can change; no ERC-1271. Refuter 1 objected ..."
  claims: "ceb99578f7a06baaca2ee15c0b9d17cd096e7fe259aa6ad2504e20dcfcadcdbf"
related: []
---

## What happens

This wallet acts on ECDSA signatures of its two keys: its calls on itself, upgrades included, need both; its ETH withdrawal passes its count with one. No signed call has run. A key whose account takes real code stops counting, so signed calls and upgrades stop; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5#code) requires two signatures from its stored keys for any call on itself and refuses signatures from other keys.
- [upgradeTo](https://etherscan.io/address/0xd3094d86eacd7b3d887a5e6861e17cd2aae905b5#code) refuses every caller but the wallet itself, so replacing a key in the stored signer set needs both keys to sign an upgrade.

## Reviewer notes

### Mechanism

Proxy (unverified, read from bytecode): execute(address,bytes,bytes) requires the target to be the proxy, no ETH, 4+ bytes of data, then at least the threshold (slot 0x1f71...c588 = 2) of 65-byte signatures, each recovered with ecrecover, ascending, and marked 1 in keccak(signer, 0x7205...651d); then nonce++ (slot 0x05c4...6196 = 0) and a self-call. Keys 0x00554ccc and 0x618bccf8 are marked. The proxy writes only its implementation slot and that nonce; upgradeTo/upgradeToAndCall are self-call only, so its signer set changes only through an upgrade signed by both. Other calls delegate to 0xa48c37a8, which keeps an owner mapping at slot 0 (both keys = 1) and checks recovered signers against it ('Signer is not owner'). Its ETH withdrawal 0x52712770 is open to any caller and lets one signature past its count check (slot 7 = 1); a non-secured value limit is stored (slot 4 = 0.04 ETH). Its owner-list (0x19db1e34, 0x283d8d24) and settings functions accept an owner or the wallet as caller and then demand owner signatures. Deployed by 0x00554ccc in tx 0x216139df.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with code: neither the proxy nor the implementation pushes 0x1626ba7e or 0x20c13b0b.
- Ruled out: rotate-signer-before-migrating: the implementation's owner list can be changed by owners' signatures without an upgrade, but the proxy's signer set, which gates every self-call and upgrade, has no setter; a key holder that migrates without an upgrade leaves execute unable to reach two signatures for good.
- Ruled out: a rated issue: every recovery forwards all remaining gas (GAS before STATICCALL), so no fixed gas amount breaks at activation.
- Ruled out: an unused implementation: this is the proxy deployed by 0x00554ccc and initialized with both keys; no copies or dependents are recorded.

### Questions

- Is the stored 0.04 ETH (slot 4) the amount a single owner signature may withdraw, with larger withdrawals needing both? The wallet holds 0 ETH, so a call above the limit stops at its balance check first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
