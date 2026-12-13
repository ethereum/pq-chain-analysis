---
id: contract-314ee4d3-rotate-signer-before-migrating
format: 2
title: Attested entries stop if the engine key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the engine key takes real code; the registry's owner can set another engine key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x314ee4d3f7377e7a47812f828f61c24c15dd9128"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x314ee4d3f7377e7a47812f828f61c24c15dd9128#code
  proxy_of: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the registry's owner set an engine key that stays without code before the current engine key migrates.
evidence_level: bytecode
checks:
- id: sel
  bytecode: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  has: "6326e7a4f4"
  says: the implementation dispatches 0x26e7a4f4, the attested entry
  for: [what]
- id: ecdsa
  bytecode: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  has: "7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the implementation carries OpenZeppelin's ECDSA recovery (its s bound)
  for: [what, evidence-1]
- id: engine-error
  bytecode: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  has: "6308b2419560e11b"
  says: the implementation reverts InvalidEngineSignature (0x1164832a, built by a shift) when the recovered signer is not the engine
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what, evidence-1]
- id: no-1271-shl
  bytecode: "0x822173eceba495036a9a6ec54e63999c79a7e746"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what, evidence-1]
- id: registry
  storage: "0x314ee4d3f7377e7a47812f828f61c24c15dd9128"
  slot: "0x9ab5bf54f06b29ee85846e1165ef6b3afdd7211c6fe5730f2fc7a89773778500"
  is: "0x000000000000000000000000ca79c2600079f555d7b02808b14a341f14714454"
  says: the contract reads the engine key from the registry 0xca79c260
  for: [what, evidence-2]
- id: engine
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0xe9e974b8"
  is: "0x0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf"
  says: the registry names 0x1d77d146 as the engine key
  for: [what, evidence-2]
- id: engine-code
  code: "0x1d77d1461c642829ddb058747848e840f275d2bf"
  is: empty
  says: the engine key's account has no code
  for: [what, evidence-2]
- id: reg-owner
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  fn: owner()(address)
  is: "0x6a9CadAf81FB3C98cD7c41690fB7D130b627fF28"
  says: the registry's owner is the same Safe that owns this contract
  for: [notes, justification, action]
- id: set-engine-owner
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0x1b4e39d2000000000000000000000000000000000000000000000000000000000000beef0101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  is: "0x"
  says: the registry's owner-only 0x1b4e39d2, which writes the engine slot, goes through from the owner at the block
  for: [justification, action, evidence-2]
- id: set-engine-stranger
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0x1b4e39d2000000000000000000000000000000000000000000000000000000000000beef0101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for: [justification]
- id: upgrade-owner
  call: "0x314ee4d3f7377e7a47812f828f61c24c15dd9128"
  data: "0x4f1ef286000000000000000000000000822173eceba495036a9a6ec54e63999c79a7e74600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  is: "0x"
  says: upgradeToAndCall goes through from the registry's owner at the block
  for: [notes]
- id: upgrade-stranger
  call: "0x314ee4d3f7377e7a47812f828f61c24c15dd9128"
  data: "0x4f1ef286000000000000000000000000822173eceba495036a9a6ec54e63999c79a7e74600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xb00278a9"
  says: anyone else is refused
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26126-2dd5-726f-ba6f-451a575d07f1"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers the engine signature (OZ s bound, InvalidEngineSignature); the registry names a codeless engine key and its owner's setter call goes through"
  claims: "344dd045afa76a702a61e4b233c20966ad34bd370b0e67442b996bfcbc404c85"
related: []
---

## What happens

This contract accepts a caller's entry only with an attestation signed by an engine key, recovered with ecrecover and compared with the key a registry names. If that key's account takes real code, every attestation is refused until the registry's owner sets another key.

## Evidence

- [The implementation](https://etherscan.io/address/0x822173eceba495036a9a6ec54e63999c79a7e746#code) recovers the attestation signer with ECDSA and reverts InvalidEngineSignature unless it is the engine; it has no ERC-1271 path.
- [The registry](https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454#code) names 0x1d77d146 as the engine key, an account without code; its owner can set another.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of 0x822173ec, unverified. Selector 0x26e7a4f4 builds a digest of the chain id, this contract, the caller, a version and an expiry, reads the registry address from its own storage, staticcalls the registry's 0xe9e974b8 for the engine key, recovers the signature with OpenZeppelin's ECDSA.recover and compares the two (pc 0x75e to 0x834). No path checks the signer's code or calls ERC-1271. Under EIP-8151 an engine key with real code is not recovered and every attestation reverts.

### Checks

- Header facts at block 26,590,000; row 420 of the post-snapshot proxy rows (#524), alone in its family.
- The ecrecover call is the pre-Shanghai encoding (pc 0xd5c) that the strict site scanner misses; the s bound and the InvalidEngineSignature error mark it.
- Registry 0xca79c260 is an ERC-1967 proxy of the unverified 0x5e461f10; 0xe9e974b8 returns the low 20 bytes of its first namespaced slot. Its selector 0x1b4e39d2 takes (address, bytes32, bytes32, bytes, bytes, bytes): after the Ownable check (pc 0xfee) it requires a non-zero address and first word, then writes the address into that slot (pc 0x510 to 0x537). An eth_call from the owner goes through; one from another address reverts.
- The implementation's _authorizeUpgrade (pc 0x8c9) requires the caller to be owner(), which reads the registry's owner (pc 0x3f8); an upgrade call from that Safe goes through, one from another address reverts 0xb00278a9.
- Engine key 0x1d77d146: no code, nonce 0 at the block.
- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x822173eceba495036a9a6ec54e63999c79a7e746
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28
- Sourcify/Blockscout for 0x314ee4d3f7377e7a47812f828f61c24c15dd9128: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x822173eceba495036a9a6ec54e63999c79a7e746: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode of the implementation and of the registry it reads (task #561).
- 2026-12-10: second reading (#1449): the registry's 0x1b4e39d2 decoded as the owner's engine-key setter and the upgrade guard read; questions closed, action filled.
