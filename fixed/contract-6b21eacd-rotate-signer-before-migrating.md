---
id: contract-6b21eacd-rotate-signer-before-migrating
format: 2
title: Spaceseven marketplace listing signers must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Listings stop if the signing admin's account takes real code; any admin can add another admin key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b21eacd03ceed6b7914794bb2e483905586861d#code
  copies: 2
  family: 17a86c7821debc1cef1bbd4cdacba00f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Keep an admin key without real code to sign listings: add one with addAdmin__ before the signing admin''s
  account moves to real code.'
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: eth-prefix
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - what
- id: is-admin-call
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 6313796e5f
  says: the code calls isAdmin__(address) on another contract
  for:
  - evidence-1
  - justification
  - what
- id: sig-error
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 546865207369676e6174757265206973206e6f7420636f7272656374
  says: the code reverts with 'The signature is not correct'
  for:
  - evidence-1
  - what
- id: registry-slot
  storage: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  slot: '0x2'
  is: '0x000000000000000000000000cb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  says: the admin registry the marketplace asks is 0xcb75f255
  for:
  - evidence-1
  - justification
  - what
- id: add-admin
  fn: addAdmin__(address)
  says: the registry has addAdmin__
  selector: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  for:
  - action
  - evidence-2
  - justification
- id: del-admin
  fn: delAdmin__(address)
  says: the registry has delAdmin__
  selector: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  for:
  - evidence-2
- id: admin-guard
  bytecode: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  has: 54686973206f7065726174696f6e206f6e6c7920666f722061646d696e
  says: the registry's changes are reserved to admins ('This operation only for admin')
  for:
  - action
  - evidence-2
  - justification
- id: admin-0a6f
  call: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  fn: isAdmin__(address)(bool)
  args:
  - '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 'true'
  says: 0x0a6f715296 is an admin at the block
  for:
  - action
  - evidence-2
- id: admin-0a6f-code
  code: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: empty
  says: that admin's account has no code at the block
  for:
  - action
  - evidence-2
- id: inventory-name
  call: '0x8cc7a2f844037044f4820f3f9440b80622e8aaa8'
  fn: name()(string)
  args: []
  is: Spaceseven
  says: the collection the marketplace lists is named Spaceseven
  for:
  - what
- id: inventory-slot
  storage: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  slot: '0x3'
  is: '0x0000000000000000000000008cc7a2f844037044f4820f3f9440b80622e8aaa8'
  says: the marketplace's collection is 0x8cc7a2f8
  for:
  - what
- id: trader-registered
  storage: '0x8cc7a2f844037044f4820f3f9440b80622e8aaa8'
  slot: '0x660826db6af17bbdd7f42d93df43e42ec994f851a1e7573400864158248a9d31'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the collection lists this marketplace as a trader (mapping at slot 0)
  for:
  - what
- id: supply-zero
  call: '0x8cc7a2f844037044f4820f3f9440b80622e8aaa8'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the collection has no tokens at the block
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  is: '0'
  says: the marketplace holds no ETH
  for:
  - what
- id: no-1271
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6b21eacd03ceed6b7914794bb2e483905586861d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- who: r-6b21eacd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x6b21eacd is an unverified Spaceseven NFT marketplace whose sale__
    and createAndSale__ accept a listing only when ecrecover over the prefixed listing hash returns an admin of
    registry 0xcb75f255; there is no ERC-1271 path and recovery forwards all gas, so EIP-8151 breaks nothing by
    itself: a migration notice (PQ-17, INFORMATIONAL, liveness). Any admin can add another key with addAdmin__ by
    a direct call; admin 0x0a6f7152 has no code and 127 transactions. The old Aztec-committee template did not fit
    this code and was replaced. The card stays a candidate on its open question (which admins the registry lists
    and which sign listings). The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover with the eth prefix, an isAdmin__ call to the slot-2 registry and the revert; the registry's admin-only addAdmin__ lets keys rotate; 0x0a6f is a codeless admin"
  claims: "2fc89352979481060c22eda32b8a106cd81c88da6e6d5d0faf1bcc528d4c4d31"
related: []
---

## What happens

This Spaceseven marketplace accepts a sale listing when its ECDSA signature recovers to an admin of its admin registry. If that admin's account takes real code, its listings are refused; an EIP-7702 delegation keeps working. The collection has no tokens and the marketplace holds no ETH.

## Evidence

- [The listing check](https://etherscan.io/address/0x6b21eacd03ceed6b7914794bb2e483905586861d#code) recovers the signer with ecrecover, asks the registry's isAdmin__ and reverts otherwise.
- [The admin registry](https://etherscan.io/address/0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9#code) lets an admin add or remove admins; one admin, 0x0a6f7152…, has no code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. sale__ (0xd378a7ee) and createAndSale__ (0xab21a95a) hash four listing words, add the Ethereum Signed Message prefix, require a 65-byte signature, call ecrecover (precompile 0x01, all gas forwarded) and pass the recovered address to isAdmin__ (0x13796e5f) of the registry stored in slot 2 (0xcb75f255...). If it returns false they revert with 'The signature is not correct'; otherwise they record the listing and call sale__ on the Spaceseven collection (slot 3, 0x8cc7a2f8...), where this address is a registered trader (mapping at slot 0). The registry's addAdmin__ and delAdmin__ require msg.sender to be an admin (a direct call, no signature), so an admin can add a new signing key at any time. 0x0a6f715296... is an admin with no code and nonce 127.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS, so EIP-8151 alone breaks nothing.
- Ruled out: a listing path without the signature: create__, pause__ and close__ do not list a token for sale; the two listing functions both check the admin signature.
- Ruled out: a retired address: it is still a registered trader of the collection at the block, though the collection has no tokens and the marketplace holds no ETH.

### Questions

- Which admin accounts besides 0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df does the registry 0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9 list (its AdminAdded and AdminDeleted logs), and which of them sign listings?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
