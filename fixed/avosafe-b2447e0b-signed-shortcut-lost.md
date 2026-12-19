---
id: avosafe-b2447e0b-signed-shortcut-lost
format: 2
title: Avocado wallet loses relayed signed calls if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and the owner can still call cast
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2447e0bcc67e87bd6a9d0e87d421c1c4fdab0a4'
  name: AvoSafe
  code: verified
  code_url: https://etherscan.io/address/0x0e01a0ec931199d3c467751d97a34018c0c304bd#code
  proxy_of: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xca5872f6d6942320146f0c353857aa7952533e90'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call cast directly from the owner account once it has real code; relayed signed casts through the forwarder
  stop working.
evidence_level: source
checks:
- id: impl
  storage: '0xb2447e0bcc67e87bd6a9d0e87d421c1c4fdab0a4'
  slot: '0x0'
  is: '0x0000000000000000000000000e01a0ec931199d3c467751d97a34018c0c304bd'
  says: slot 0, the AvoSafe implementation slot, holds AvoWallet 0x0e01a0ec
  for:
  - proxy_of
  - what
- id: proxyfwd
  source: '0xb2447e0bcc67e87bd6a9d0e87d421c1c4fdab0a4'
  file: contracts/AvoSafe.sol
  line: 67
  has: let result := delegatecall(gas(), avoWalletImpl_, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the implementation read from slot 0
  for:
  - proxy_of
  - what
- id: owner
  call: '0xb2447e0bcc67e87bd6a9d0e87d421c1c4fdab0a4'
  fn: owner()(address)
  is: '0xca5872f6d6942320146f0c353857aa7952533e90'
  says: the wallet's one owner at the block
  for:
  - action
  - upgradeable
  - what
  - whose
- id: ownerslot
  source: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  file: contracts/AvoWallet/AvoWallet.sol
  line: 101
  has: owner = owner_;
  says: owner is written only in initialize, so the wallet belongs to that one owner
  for:
  - whose
- id: ownernonce
  nonce: '0xca5872f6d6942320146f0c353857aa7952533e90'
  is: 97
  says: the owner key has sent transactions, so it is live
  for:
  - upgradeable
- id: ownercode
  code: '0xca5872f6d6942320146f0c353857aa7952533e90'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the owner holds an EIP-7702 delegation, not real code, so it still recovers
  for:
  - what
- id: recover
  source: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 276
  - 278
  has: return recoveredSigner_ == owner;
  says: _verifySig recovers with ECDSA and accepts only the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: fwdsig
  source: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 158
  - 163
  has: if (isSenderForwarder_) {
  says: cast checks the signature only when the forwarder calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  file: contracts/AvoWallet/AvoWallet.sol
  line: 148
  has: if (msg.sender != owner && isSenderForwarder_ != true) {
  says: the owner may call cast directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: forwarder
  call: '0xb2447e0bcc67e87bd6a9d0e87d421c1c4fdab0a4'
  fn: avoForwarder()(address)
  is: '0x8CDaAC0371a443985c6Faf07938dDAa7A5818674'
  says: the forwarder allowed to relay signed casts
  for:
  - what
- id: upgrade
  source: '0x0e01a0ec931199d3c467751d97a34018c0c304bd'
  file: contracts/AvoWallet/SelfUpgradeable.sol
  lines:
  - 27
  - 31
  has: _avoWalletImpl = avoWalletImpl_;
  says: upgradeTo, callable only by the wallet itself through cast, replaces the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b2447e0b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Avocado wallet proxy (AvoWallet 1.0.0, verified): relayed casts through the forwarder need the owner''s
    ECDSA signature, but the owner (0xca5872f6, EIP-7702 delegation, 97 txs) can call cast directly (line 148) and
    the owner is set only by initialize: signed-shortcut-lost (PQ-19): moved. The forwarder''s executeV1 still targets
    this address. No ETH. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Avocado wallet proxy (AvoWallet 1.0.0, verified): relayed casts through the forwarder need the owner's ECDSA signature, but the owner (0xca5872f6, EIP-7702 delegation, 97 txs) can call cast directl..."
  claims: "d8a6d2246799546926b4a4ed1211af86917c874f43176cc9437187f97bcb439a"
related: []
---

## What happens

This Avocado wallet runs cast for its one owner, called directly by the owner or relayed by the Avocado forwarder with the owner's ECDSA signature. If the owner moves to real code, relayed casts stop; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [_verifySig](https://etherscan.io/address/0x0e01a0ec931199d3c467751d97a34018c0c304bd#code) recovers the signer with ECDSA and accepts only the stored owner, and cast asks for it only from the forwarder.
- [cast](https://etherscan.io/address/0x0e01a0ec931199d3c467751d97a34018c0c304bd#code) also runs when the owner calls it directly, with no signature.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy that delegates every call to the implementation in storage slot 0 (AvoWallet 1.0.0 at 0x0e01a0ec). cast (AvoWallet.sol 136-204) accepts a caller that is the owner or the forwarder (line 148); only for the forwarder does it build the EIP-712 digest and call _verifySig (lines 158-163), which recovers with OpenZeppelin ECDSA (all gas forwarded) and compares with the stored owner (lines 276-278). owner is written only in initialize (line 101), already run here (slot 1 holds the owner and the initialized byte). The forwarder proxy 0x8cdaac03 runs AvoForwarder 0x8c578c65 at the block; executeV1 lets any relayer call cast on the owner's CREATE2 address (lines 216-239), which for owner 0xca5872f6 is this address (factory 0xae0fd706, salt keccak(owner), avoSafeBytecode 0x9aa11970). The owner holds an EIP-7702 delegation and has sent 97 transactions. Under EIP-8151 an owner with real code no longer recovers, so relayed casts revert with InvalidSignature; the owner calling cast directly passes line 148 without a signature. upgradeTo (SelfUpgradeable 27-32) is onlySelf, so only a cast can upgrade, to a version the registry accepts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _verifySig has none (lines 276-278), only ECDSA against owner.
- Ruled out: a setter for owner: none; owner is written only in initialize (line 101), and slot 1 shows it initialized, so the root issue is not rotate-signer-before-migrating; only an upgrade by the owner's own cast changes the logic.
- Ruled out: signer-upgrade-only (the old root issue): the owner keeps the same act by calling cast directly (line 148), so nothing locks; this is the signed-shortcut case.
- Ruled out: a fixed gas amount: ECDSAUpgradeable.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: the path closed: the forwarder at the block still routes executeV1 to this address (no broadcaster guard in lines 216-239), and validUntil is per signature; the forwarder is an upgradeable proxy whose admin slot holds 0x821725bbf46c3385d7d3f20863d881413d5b3117.
- Ruled out: the logic contract 0x0e01a0ec itself: settled as not in use (owner zero, initializers locked); this proxy is the copy in use, with its own owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
