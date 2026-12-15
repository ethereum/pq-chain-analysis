---
id: santro-e9007dff-rotate-signer-before-migrating
format: 2
title: Allowlist minting stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the allowlist signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  name: Santro
  code: bytecode
  code_url: https://etherscan.io/address/0xe9007dff0d902ac452881da5a9d328bec57f093b#code
  copies: 2
  family: 58cf1a5dd2799c32c8fb8b4238ea534a
  upgradeable: 'no'
  admin: '0x172953c115778cb8f61d5042da632d0c9a67fa2d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new allowlist signer with setAllowlistSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: storage
  storage: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  slot: 10
  is: '0x0000000000000000000000007f62b894fe6a9840c8d2ab6f8103ff37d031bcd9'
  says: the contract keeps the allowlist signer in storage slot 10
  for:
  - what
- id: signer
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: allowlistSigner()(address)
  is: '0x7f62b894fe6a9840c8d2ab6f8103ff37d031bcd9'
  says: allowlistSigner() returns the address held in slot 10
  for:
  - what
- id: mint-ok
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  data: '0x92ed4b100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417af0c6da05294bd4eaa68901b26f420b85639c935ce315d5a9fad890798bb963570632adb81061ca3f543fbca4a2af33d22fbc899ba3a66a47da768e068cd87d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xec2A64ad628aD014dC7eb9c7a4C82566199edAfe'
  override:
    '0xe9007dff0d902ac452881da5a9d328bec57f093b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000000000000000000000000000000000006afd0f23'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x000000000000000000000000000000000000000000000000000000006afd1d97'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Not enough ETH! At least 69000000000000000 wei has to be sent!
  says: with the sale open, the mint takes a 2022 signature by the stored signer and stops at the missing payment
  for:
  - evidence-1
  - justification
  - what
- id: mint-sig
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  data: '0x92ed4b100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417af0c6da05294bd4eaa68901b26f420b85639c935ce315d5a9fad890798bb963570632adb81061ca3f543fbca4a2af33d22fbc899ba3a66a47da768e068cd87d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xec2A64ad628aD014dC7eb9c7a4C82566199edAfe'
  override:
    '0xe9007dff0d902ac452881da5a9d328bec57f093b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000000000000000000000000000000000006afd0f23'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x000000000000000000000000000000000000000000000000000000006afd1d97'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Address is not in allowlist
  says: with the stored signer zeroed, the same mint refuses that signature
  for:
  - evidence-1
  - justification
  - what
- id: set-owner
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: setAllowlistSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x172953c115778cb8f61d5042da632d0c9a67fa2d'
  is: 0x
  says: the owner can call setAllowlistSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-other
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: setAllowlistSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xec2A64ad628aD014dC7eb9c7a4C82566199edAfe'
  reverts_with: 'Ownable: caller is not the owner'
  says: any caller but the owner is refused when setting the signer
  for:
  - action
  - evidence-3
- id: owner
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: owner()(address)
  is: '0x172953c115778cb8f61d5042da632d0c9a67fa2d'
  says: the account that passes the owner check is the one owner() returns
  for:
  - action
  - evidence-3
  - what
- id: closed
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: allowListStarted()(bool)
  is: false
  says: the allowlist sale is not running at this block
  for:
  - what
- id: reopen
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: startAllowListSale(uint256)()
  args:
  - 60
  from: '0x172953c115778cb8f61d5042da632d0c9a67fa2d'
  is: 0x
  says: the owner can start the allowlist sale again
  for:
  - what
- id: sig-true
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: isAllowlisted(address,bytes)(bool)
  args:
  - '0xec2A64ad628aD014dC7eb9c7a4C82566199edAfe'
  - '0x7af0c6da05294bd4eaa68901b26f420b85639c935ce315d5a9fad890798bb963570632adb81061ca3f543fbca4a2af33d22fbc899ba3a66a47da768e068cd87d1c'
  is: true
  says: the signature of a 2022 mint still verifies for that buyer
  for:
  - evidence-2
- id: tx
  tx: '0x2c25cdc16f0f8a4528c6d0fea2a4c2fb2b03ccf9fcc3d4e9ec966cfc44704040'
  to: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  ok: true
  says: a real mint at this contract succeeded with that signature
  for:
  - evidence-2
- id: name
  call: '0xe9007dff0d902ac452881da5a9d328bec57f093b'
  fn: name()(string)
  is: Santro
  says: the contract's own name() answers Santro
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9007dff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1 (and the mint checks behind what-1 and what-2): the card''s own window override (slots
    11-13 = 0x6afd0f23, 0x6afd1d97, 1) no longer opens the sale on this gateway, whose eth_call at block 26438999
    runs with block.timestamp 1,794,952,535 while that window starts at 1,794,969,379, so both of the card''s mint
    checks revert ''Allowlist sale is not active'' and must be re-based on the execution clock (my mint-ok and mint-sig
    do that and give the card''s stated results).'
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The allowlist sale at 0xe9007dff mints only when the buyer''s signature recovers to the signer address
    the contract stores in slot 10: with the sale''s window opened by a storage override the mint takes a 2022 signature
    by the stored signer and stops at the missing payment, and with that signer zeroed the same mint refuses the
    signature. A 2022 mint at this contract succeeded with that signature, and isAllowlisted still answers true
    for it at the block. setAllowlistSigner is owner-only (the owner 0x172953c1 is a live account) and startAllowListSale
    lets the owner reopen the closed sale, so the path is dormant, not gone. A signer whose account takes real code
    is refused: PQ-17 migration notice, INFORMATIONAL; the code is unverified, so the card is a candidate. The refuter''s
    objection does not hold: it ran the mint checks at block 26,438,951 (0x1936a27) instead of the card''s block
    26,438,999 (0x1936d57), whose timestamp falls inside the override''s window; at the card''s block both checks
    give the stated reverts.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. With the sale opened by a storage override the allowlist mint accepts a 2022 signature by the stored signer and refuses it once the signer is zeroed, so the stored signer is what the mint compares; the 2022 transaction succeeded at this contract and its signature still answers true from isAllowlisted at the block; setAllowlistSigner succeeds from the owner 0x172953c1 and is refused with Ownable's error for anyone else. The sale is closed at the block and the owner can restart it, which the card states, so the path is dormant rather than gone and a PQ-17 migration notice at INFORMATIONAL is right. The code is unverified, so candidate status is correct."
  claims: "57bbba14831bf8aa8a091d7c8293b3155d81b7b2bda483a4ce755f0d88a9c18b"
related: []
---

## What happens

The allowlist sale mints only when the buyer's signature recovers to a signer address the contract stores. If that signer's account takes real code, recovery returns nothing and allowlist mints fail until the owner sets a new signer. The sale is closed at this block; the owner can restart it.

## Evidence

- With the sale opened in a simulation, [the allowlist mint](https://etherscan.io/address/0xe9007dff0d902ac452881da5a9d328bec57f093b#code) accepts a 2022 signature by the stored signer and refuses it once that signer is zeroed.
- A [2022 mint](https://etherscan.io/tx/0x2c25cdc16f0f8a4528c6d0fea2a4c2fb2b03ccf9fcc3d4e9ec966cfc44704040) at this contract succeeded with a 65-byte signature that still answers true from isAllowlisted at this block.
- The [owner](https://etherscan.io/address/0x172953c115778cb8f61d5042da632d0c9a67fa2d) can call setAllowlistSigner; any other caller is refused with "Ownable: caller is not the owner".

## Reviewer notes

### Mechanism

The allowlist mint (selector 0x92ed4b10) passes the caller and the signature to an internal check at 0x0d84: it builds a hash from a typehash, keccak('allowlistSale') and the caller, recovers the signer through the ECDSA helper (the code's only STATICCALL, to 0x01 at 0x36b5, given all gas) and compares the result with address(sload(10)). isAllowlisted(address,bytes) (0x50cee227) runs the same check. setAllowlistSigner(address) (0xe474def4) calls the owner check at 0x2391 and writes slot 10. The sale window sits in slots 11 to 13, written by startAllowListSale (0x92f6f745, owner-only). At block 26,438,999 slot 13 is 0, so the sale is closed; totalSupply is 108 against a 5,555 cap.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no fixed gas on the recovery: the ECDSA helper forwards all gas to the precompile (GAS then STATICCALL at 0x36b4), so nothing here is a fixed-gas finding.
- Ruled out: no ERC-1271 path: the recovered address is compared with the stored signer directly, so a signer contract's own signature check is never asked.
- Ruled out: the decompiled reading puts the signer at slot 0, the chain at slot 10: allowlistSigner() and the comparison both read slot 10, and zeroing slot 10 turns the mint's answer from the payment error into 'Address is not in allowlist'.
- Ruled out: the sale is dormant, not closed for good: startAllowListSale is owner-only and the owner is an EOA with 33 transactions at the block, so it can be reopened.
- Ruled out: another address runs this code (the study's family holds two); this card is this address's own, and the other is its own row.
- Ruled out: the study records no replay for this code, so no claim is made about a sender's gas limit; the 2022 mint used its whole 138,450 gas limit, which a replay would have to settle.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
