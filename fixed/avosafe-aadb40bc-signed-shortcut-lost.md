---
id: avosafe-aadb40bc-signed-shortcut-lost
format: 2
title: Avocado wallet's relayed casts stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can still call cast directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaadb40bc935220cd94444f5bef0a1c9354dd87f1'
  name: AvoSafe
  code: verified
  code_url: https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code
  proxy_of: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  copies: 339
  family: 22e89b71d6799f97a21e2adafcfd8396
  admin: '0x0e581c134fa0d160d5e377c2e58f1e5b9f1f3ee6'
value:
  usd: 3997
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send casts directly from the owner, instead of through the forwarder, before the owner's account takes real
  code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xaadb40bc935220cd94444f5bef0a1c9354dd87f1'
  slot: '0x0'
  is: '0x00000000000000000000000cdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  says: the wallet's slot 0 names the AvoWallet logic 0xdf6bf33f it delegates to
  for:
  - proxy_of
  - what
- id: recover
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 457
  - 459
  has: return recoveredSigner_ == owner;
  says: a signed cast counts only if ECDSA recovers the owner
  for:
  - evidence-1
  - what
- id: forwarder-signed
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 167
  - 180
  has: if (!_verifySig(digest_, signature_)) {
  says: a cast relayed by the forwarder needs that signature
  for:
  - evidence-1
  - justification
  - what
- id: owner-direct
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  line: 183
  has: '} else if (msg.sender == owner) {'
  says: the owner can call cast itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xaadb40bc935220cd94444f5bef0a1c9354dd87f1'
  fn: owner()(address)
  is: '0x0e581c134fa0d160d5e377c2e58f1e5b9f1f3ee6'
  says: the owner is 0x0e58...3ee6
  for:
  - action
  - evidence-2
  - whose
- id: owner-code
  code: '0x0e581c134fa0d160d5e377c2e58f1e5b9f1f3ee6'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - justification
  - whose
- id: nonce-now
  call: '0xaadb40bc935220cd94444f5bef0a1c9354dd87f1'
  fn: avoSafeNonce()(uint88)
  is: '12'
  says: twelve signed casts have run at the block
  for:
  - what
- id: nonce-then
  call: '0xaadb40bc935220cd94444f5bef0a1c9354dd87f1'
  fn: avoSafeNonce()(uint88)
  is: '12'
  at: 21215634
  says: the twelfth ran by block 21,215,634 (November 2024); none since
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aadb40bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Avocado AvoSafe proxy (implementation AvoWallet 0xdf6bf33f, from slot 0): casts relayed through
    the forwarder need the owner''s ECDSA signature (plain ECDSA.recover, no fixed gas), while the owner can call
    cast directly (line 183). An owner whose account takes real code loses only relayed casts: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. Dormant: the signed-cast counter has been 12 since block
    21,215,634 (November 2024); about 2.2 ETH held, which the owner (no code) can move directly. The refuter agreed
    and corrected the ETH balance check by 187 wei in its own answer. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cast via forwarder needs ECDSA.recover == owner, no ERC-1271 (AvoWallet.sol:167-182, 456-460); owner calls cast directly (183); slot 0 names the logic; owner has no code"
  claims: "487ae20af68f2a8902be2011f800e9572f3186fc1f92c9061707d72ca4c282a1"
related: []
---

## What happens

This Avocado wallet runs batches of calls that its owner signs with ECDSA and a forwarder relays. If the owner's account takes real code, relayed casts stop; the owner can still call cast directly, and an EIP-7702 delegation keeps working. Its last signed cast ran in November 2024.

## Evidence

- [cast](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) relayed by the forwarder needs an ECDSA signature that recovers the owner, with no ERC-1271 branch.
- [cast](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) sent by the owner itself needs no signature; the owner 0x0e58...3ee6 is a plain account.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy whose slot 0 holds the AvoWallet logic 0xdf6bf33f; its fallback delegates every call there. cast checks a forwarder call's EIP-712 digest with _verifySig (lines 456-460), which compares ECDSA.recover with the stored owner; a call from the owner itself skips the signature (line 183). Under EIP-8151 an owner whose account has real code is not recovered, so only the relayed, signed route is lost. avoSafeNonce is 12 at the block and already 12 just after block 21,215,633, the last recovery the public table holds; no call reached the wallet in the 90 days to the block. It holds about 2.2 ETH, which the owner can move by a direct cast.

### Checks

- Header facts: this address alone, at block 26,438,999; 339 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _verifySig only compares ECDSA.recover with owner (lines 457-459).
- Ruled out: a locked wallet: cast accepts msg.sender == owner without a signature (line 183).
- Ruled out: the owner already having code: its code is empty at the block (nonce 22).
- Ruled out: the tool reads proxy_of empty; slot 0 holds the logic address and the verified AvoSafe fallback delegates to it (AvoSafe.sol line 67).
- Ruled out: copies of this code at 338 other addresses are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
