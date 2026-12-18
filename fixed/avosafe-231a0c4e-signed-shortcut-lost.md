---
id: avosafe-231a0c4e-signed-shortcut-lost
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
  address: '0x231a0c4ef29ad3508dfbf37d2bb6fb870370130e'
  name: AvoSafe
  code: verified
  code_url: https://etherscan.io/address/0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90#code
  proxy_of: '0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90'
  copies: 4
  family: d93ce468f9e935848ef67b309e7fd140
  admin: '0x9800020b610194dba52cf606e8aa142f9f256166'
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly as its owner, or move funds out, before moving the owner account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x231a0c4ef29ad3508dfbf37d2bb6fb870370130e'
  slot: '0x0'
  is: '0x00000000000000000000000aebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90'
  says: the proxy delegates to the AvoWallet implementation stored in slot 0
  for:
  - proxy_of
  - what
- id: owner
  call: '0x231a0c4ef29ad3508dfbf37d2bb6fb870370130e'
  fn: owner()(address)
  is: '0x9800020b610194dba52cf606e8aa142f9f256166'
  says: the wallet's owner is this account
  for:
  - action
  - whose
- id: ownereoa
  code: '0x9800020b610194dba52cf606e8aa142f9f256166'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: forwarder
  source: '0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90'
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
  source: '0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90'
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
  source: '0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90'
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
- who: r-231a0c4e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AvoSafe proxy running the AvoWallet implementation 0xebc40fa9 (slot 0): a cast relayed by the forwarder
    needs a signature that ECDSA.recover maps to the owner (AvoWallet.sol 449-452), with no ERC-1271 path, but the
    owner can still call cast directly (183-184). Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL
    PQ-19; owner 0x9800...6166 plain; holds about $12. This is one of the 4 proxies runs.tsv counts for 0xebc40fa9
    (the others are not named yet). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cast from avoForwarder requires _verifySig (ECDSA.recover == owner, AvoWallet.sol:180,450) while msg.sender == owner runs cast directly (183); owner EOA, impl in slot 0"
  claims: "27d902f28572edf98a3a3c88bcc2d3e3116a1a75cf561b77d3f416f7992e3407"
related: []
---

## What happens

This Avocado wallet runs actions sent by a relayer when its owner signs them with ECDSA. If the owner's account takes real code, relayed calls stop; an EIP-7702 delegation keeps working, and the owner can still call the wallet directly.

## Evidence

- [cast](https://etherscan.io/address/0xebc40fa9762bc32802717e7ecc8a2c5cd1cf8b90#code) checks the owner's ECDSA signature for the forwarder and lets the owner call directly.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy that delegates every call to the implementation in storage slot 0 (AvoWallet 2.0.0). cast() from the avoForwarder recomputes the EIP-712 digest and requires _verifySig, which runs ECDSA.recover and compares the result with the stored owner. cast() from msg.sender == owner skips the signature. Under EIP-8151 an owner whose account has real code no longer recovers, so relayed casts revert with InvalidSignature, while the owner's own direct cast still executes. upgradeTo is onlySelf, so the owner key also governs upgrades through cast.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _verifySig only compares ECDSA.recover with owner (lines 449-453).
- Ruled out: a locked wallet: cast accepts msg.sender == owner without a signature (lines 183-184).
- Ruled out: the owner already having code: its code is empty and its nonce is 984 at the block.
- Ruled out: copies of this code at 4 other addresses are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
