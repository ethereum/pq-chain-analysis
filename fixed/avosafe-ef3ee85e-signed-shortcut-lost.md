---
id: avosafe-ef3ee85e-signed-shortcut-lost
format: 2
title: Avocado wallet owner loses relayed calls once moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls need the owner's ECDSA signature; the owner can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef3ee85ef22ceb958a78b557753951cc2a6ab8dc'
  name: AvoSafe
  label: 'deployed by Instadapp: Avocado Broadcaster 3'
  code: verified
  code_url: https://etherscan.io/address/0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee#code
  proxy_of: '0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee'
  copies: 504
  family: d59e4428ca49ed6d37c4f22a7f156b2d
  admin: '0x59fad02e76c4e08836aa01ab0ab807db33b35000'
value:
  usd: 10712
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly as its owner, or move funds out, before moving the owner account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xef3ee85ef22ceb958a78b557753951cc2a6ab8dc'
  slot: '0x0'
  is: '0x0000000000000000000000093718f4bf9140f333bca79cb279f09f0bb8e6ddee'
  says: the proxy delegates to the AvoWallet implementation stored in slot 0
  for:
  - proxy_of
  - what
  - whose
- id: owner
  call: '0xef3ee85ef22ceb958a78b557753951cc2a6ab8dc'
  fn: owner()(address)
  is: '0x59fad02e76c4e08836aa01ab0ab807db33b35000'
  says: the wallet's owner is this account
  for:
  - action
  - whose
- id: ownereoa
  code: '0x59fad02e76c4e08836aa01ab0ab807db33b35000'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: forwarder
  source: '0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 167
  - 181
  has: if (!_verifySig(digest_, signature_)) {
  says: a cast sent by the forwarder needs a valid signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 450
  - 452
  has: return recoveredSigner_ == owner;
  says: the signature is recovered with ECDSA and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 183
  - 184
  has: '} else if (msg.sender == owner) {'
  says: the owner can call cast directly without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef3ee85e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Avocado wallet (AvoSafe proxy; slot 0 holds the AvoWallet implementation 0x3718f4bf, which
    the author states as proxy_of with a storage check, where the scaffold read none): cast from the avoForwarder
    runs only on the owner''s EIP-712 signature recovered with ECDSA and compared with the stored owner, while cast
    from the owner itself needs no signature. An owner whose account takes real code loses only the relayed route:
    a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. No ERC-1271 path. The owner has no code
    at the block. The card covers this address only, not the 504 others running this code. The refuter agreed on
    every part. Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a forwarder-sent cast requires _verifySig's ECDSA.recover to equal owner (AvoWallet.sol:450-452), while msg.sender==owner casts skip the signature entirely (lines 183-184)"
  claims: "e6f3f88827f42c1090c0abd01581050b5dc085a70f2da4d8184e27a6b1670f77"
related: []
---

## What happens

This Avocado wallet runs actions sent by a relayer when its owner signs them with ECDSA. If the owner's account takes real code, relayed calls stop; an EIP-7702 delegation keeps working, and the owner can still call the wallet directly.

## Evidence

- [cast](https://etherscan.io/address/0x3718f4bf9140f333bca79cb279f09f0bb8e6ddee#code) checks the owner's ECDSA signature for the forwarder and lets the owner call directly.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy that delegates every call to the implementation in storage slot 0 (AvoWallet 0x3718f4bf). cast (lines 161-189) from the avoForwarder recomputes the EIP-712 digest and requires _verifySig, which compares ECDSA.recover with the stored owner (lines 449-452). cast from msg.sender == owner skips the signature (lines 183-184). Under EIP-8151 an owner whose account has real code no longer recovers, so relayed casts revert, while the owner's direct cast still runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 504 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _verifySig only compares ECDSA.recover with owner (lines 449-452).
- Ruled out: a locked wallet: cast accepts msg.sender == owner without a signature (lines 183-184).
- Ruled out: the owner already having code: its code is empty at the block, nonce 13.
- Ruled out: 504 addresses run this code family; they are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
