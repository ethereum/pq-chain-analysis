---
id: contract-d5c93db7-signed-shortcut-lost
format: 2
title: Relayed calls through this forwarder stop for signers with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code; that user loses the gasless relayed path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  label: 'deployed by Rockside: Relayer 1'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5c93db749eb5e3e8c1e9311219985a54a0170b4#code
  proxy_of: '0xeb44374573f4791553d94e7b82cb3100b8f264d6'
  copies: 10
  family: 64ecd7915fba7d2e5d5c237c39c9870a
value:
  usd: 4449
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  slot: '0xeb8e929d60cd64fa98ec5363fe06b59a1224241a3c075680e7fd7afe9ed1f2a4'
  is: '0x000000000000000000000000eb44374573f4791553d94e7b82cb3100b8f264d6'
  says: the proxy runs implementation 0xeb44...64d6
  for:
  - proxy_of
- id: goodsig
  call: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  data: '0x7abaf7c900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000021a6c63e13c3335178c0abf2c9bb447e87cb8a7f00000000000000000000000097fc79315a3e9bc52ba5913890004f45c74a1d3b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000fd51da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b6955c2818b3d39fd110012172a723155137d2c29863bc2f56b6722ba7ca5f1b0b28daaa6bae97aa8adccebe1dd474ac9ef627cbc1c1123f8bb0f2b99bd698fc1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f60000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb3900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004452a438b80000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa5b39e8438264691103ff4a35c8034658fee1227'
  reverts_with: Nonce is invalid
  says: a real user signature from 2020 passes the relayer and signer checks and stops only at the used nonce
  for:
  - justification
  - what
- id: badsig
  call: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  data: '0x7abaf7c900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000021a6c63e13c3335178c0abf2c9bb447e87cb8a7f00000000000000000000000097fc79315a3e9bc52ba5913890004f45c74a1d3b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000fd51da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b6955c2918b3d39fd110012172a723155137d2c29863bc2f56b6722ba7ca5f1b0b28daaa6bae97aa8adccebe1dd474ac9ef627cbc1c1123f8bb0f2b99bd698fc1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f60000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb3900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004452a438b80000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa5b39e8438264691103ff4a35c8034658fee1227'
  reverts_with: Signer is not valid
  says: 'the same call with one signature byte changed is refused: the recovered address must equal the named signer'
  for:
  - evidence-1
  - justification
  - what
- id: notrelayer
  call: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  data: '0x7abaf7c900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000021a6c63e13c3335178c0abf2c9bb447e87cb8a7f00000000000000000000000097fc79315a3e9bc52ba5913890004f45c74a1d3b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000fd51da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b6955c2818b3d39fd110012172a723155137d2c29863bc2f56b6722ba7ca5f1b0b28daaa6bae97aa8adccebe1dd474ac9ef627cbc1c1123f8bb0f2b99bd698fc1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f60000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb3900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004452a438b80000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid sender
  says: a sender the relayer list does not approve is refused
  for:
  - evidence-1
  - what
- id: relayers
  call: '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  fn: relayers()(address)
  is: '0x3a456db4cf796f5b4b212d189153046823b4aa10'
  says: the relayer list the forwarder asks
  for:
  - evidence-1
- id: refund
  bytecode: '0xeb44374573f4791553d94e7b82cb3100b8f264d6'
  has: 436f756c64206e6f7420726566756e642067617320746f2072656c61796572
  says: the implementation refunds the relayer's gas from the forwarder's balance ('Could not refund gas to relayer')
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd5c93db749eb5e3e8c1e9311219985a54a0170b4'
  is: '2465294482008850841'
  says: the forwarder holds about 2.47 ETH for gas refunds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5c93db7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Rockside relay forwarder (proxy, unverified): approved relayers submit calls users signed with ECDSA
    (no ERC-1271); a real 2020 transaction''s signature passes, a changed byte fails ''Signer is not valid'', an
    unapproved sender fails ''Invalid sender''. Relayers are checked as callers, not by signature; a user whose
    account takes real code loses only the relayed path (the 2020 signer can call its wallet''s execute directly):
    moved from rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL PQ-19. Holds 2.47 ETH that
    repays relayers (operator). Stays a candidate (owners and destinations open). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block (relayer gate, signer recovery, nonce, refund string, impl slot, ETH balance); INFORMATIONAL PQ-19 migration notice fits, and whether a direct path exists stays an open question, so the card correctly stays a candidate."
  claims: "2b7980604a8bab7751d231d95af040d3519d5540caa5fb688c9fd9df42241113"
related: []
---

## What happens

This forwarder lets approved relayers submit a call that a user signed with ECDSA, and pays the relayer's gas from its own ETH. A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working.

## Evidence

- [The forwarder](https://etherscan.io/address/0xd5c93db749eb5e3e8c1e9311219985a54a0170b4#code) rejects a call whose signature does not recover the named signer, and accepts only relayers its relayer list approves.

## Reviewer notes

### Mechanism

The address is a proxy; the EIP-1967-style slot names implementation 0xeb44...64d6. Function 0x7abaf7c9(bytes,address signer,address destination,bytes,uint256,uint256 nonce) first asks the relayer list contract (relayers(), 0x3a45...aa10) whether msg.sender is a relayer (else 'Invalid sender'), recovers the signer from the signature with ecrecover and requires it to equal the signer argument (else 'Signer is not valid'), checks the signer's nonce, calls the destination and refunds the relayer's gas from the forwarder's ETH. Read by eth_call at the block: the 2020 calldata from relayer 0xa5b3... passes the signature check and stops at the nonce; the same calldata with one signature byte changed stops at the signer check; from another sender it stops at the relayer check.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: The old root issue (relayers from a replaceable source): relayers are checked as msg.sender, not by signature, so EIP-8151 does not touch them.
- Ruled out: An ERC-1271 path for signers with code: none seen in the decompiled code (no staticcall other than the relayer list and the precompile).
- Ruled out: A fixed gas amount for the recovery: the scanner records no constant gas.

### Questions

- Which destination contracts accept calls from this forwarder, and can their users do the same act by a direct call? The forwarder itself lets any destination through (the trusted-destination filter is off at the block, read from the decompiled code), and the last recoveries are from 2020; whether a direct path exists decides between a signed shortcut and a user's only exit.
- Who are the owners that can upgrade the proxy or change the relayer list (an owners mapping, known only from logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
