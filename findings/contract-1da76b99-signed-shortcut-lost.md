---
id: contract-1da76b99-signed-shortcut-lost
format: 2
title: Safe wallet's owner loses signed operations if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and the owner can still approve on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  code: bytecode
  code_url: https://etherscan.io/address/0x1da76b990e383a0404eadbb98a2d66d754406eea#code
  proxy_of: '0x4d85361270c6a1863afee331f981dd5bda59a934'
  copies: 21
  family: 90e7caeedda995b41d29f7166a9d6760
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, plan to approve Safe transactions on chain, or keep an EIP-7702
  delegation.
evidence_level: bytecode
checks:
- id: proxycode
  code: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  is: contract
  bytes: 123
  says: the address is a 123-byte contract
  for:
  - proxy_of
- id: delegate
  bytecode: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  has: 600080546001600160a01b0316
  says: the proxy loads its target from storage slot 0
  for:
  - proxy_of
- id: slot0
  storage: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  slot: '0x0'
  is: '0x0000000000000000000000004d85361270c6a1863afee331f981dd5bda59a934'
  says: slot 0 holds the implementation 0x4d85…a934
  for:
  - proxy_of
  - name
- id: version
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  fn: VERSION()(string)
  is: 1.4.1
  says: the wallet reports Safe version 1.4.1
  for:
  - what
- id: owner
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  fn: isOwner(address)(bool)
  args:
  - '0x4666671dacb80061df62d93e96ed7ebc106c2f67'
  is: true
  says: 0x4666…2f67 is an owner
  for:
  - what
  - whose
- id: threshold
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature is enough
  for:
  - what
  - whose
- id: ownercode
  code: '0x4666671dacb80061df62d93e96ed7ebc106c2f67'
  is: empty
  says: the owner is a plain key with no code
  for:
  - what
- id: ecdsa
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  data: '0x12fb68e01111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: GS026
  says: checkNSignatures recovers an ECDSA signature and rejects it when the address is not an owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  from: '0x4666671dacb80061df62d93e96ed7ebc106c2f67'
  data: '0x12fb68e01111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000004666671dacb80061df62d93e96ed7ebc106c2f6700000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: an approval of type v=1 sent by the owner itself passes, with no ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x12fb68e01111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000004666671dacb80061df62d93e96ed7ebc106c2f6700000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: GS025
  says: the same approval sent by anyone else is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x4d85361270c6a1863afee331f981dd5bda59a934'
  fn: approveHash(bytes32)
  says: the implementation has approveHash, the owner's on-chain approval
  for:
  - action
  - what
- id: module
  call: '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xabd0ba757eb4f53d36ecf5acf1ecde8670af82d6'
  is: true
  says: the module 0xabd0…82d6 is enabled
  for:
  - evidence-2
  - what
- id: entrypoint
  call: '0xabd0ba757eb4f53d36ecf5acf1ecde8670af82d6'
  fn: SUPPORTED_ENTRYPOINT()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: that module serves the ERC-4337 EntryPoint v0.7
  for:
  - evidence-2
  - what
- id: optx
  tx: '0x5592e44589cf370155b8d096f6a8975c6aed65973a5e8d0f90d3fd70329465a2'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a successful EntryPoint transaction that deployed this wallet
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1da76b990e383a0404eadbb98a2d66d754406eea'
  is: 86876763508715
  says: the wallet holds 0.0000869 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1da76b99, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. 0x1da76b99 is a single-owner Safe proxy (threshold 1, owner with no code) over an unverified implementation
    0x4d85..a934 that reports 1.4.1 but differs from the canonical singleton; proxy_of is set from storage slot
    0 with checks. If the owner''s account takes real code it loses signed and ERC-4337 operations, but execTransaction
    with v=1 and approveHash still work when the owner sends them (others are refused GS025, GS030), so nothing
    is locked. The implementation also keeps an ERC-1271 (v=0) path. Whether the bytecode matches Safe 1.4.1 in
    full and what the second module can do stay open questions, so it stays a candidate. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: one plain-key owner, threshold 1; checkNSignatures rejects non-owner ECDSA (GS026), accepts owner's own v=1 approval, refuses others (GS025); 4337 module on EntryPoint v0.7."
  claims: "84e798361dfd8890336ce0a64e9a52525489bfd282132774c446308c7aec2b06"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the custom slot-0 proxy's ECDSA-only owner path (GS026 live), the owner's v=1 on-chain approval that survives, and the blank name backed by the slot read are all checked"
  claims: "d9c44c8e72db20dd5d782494da90bb82578e52eadd07cde8589efe66eb8f4722"
related: []
---

## What happens

This Safe 1.4.1 wallet has one owner, a plain key, and accepts that owner's ECDSA signatures, also for ERC-4337 operations. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still approve by calling the wallet itself.

## Evidence

- The wallet's [code](https://etherscan.io/address/0x4d85361270c6a1863afee331f981dd5bda59a934#code) is unverified; it rejects a signature that does not recover to the owner and accepts the owner's own on-chain approval.
- The wallet's ERC-4337 operations go through the EntryPoint, as in [this transaction](https://etherscan.io/tx/0x5592e44589cf370155b8d096f6a8975c6aed65973a5e8d0f90d3fd70329465a2).

## Reviewer notes

### Mechanism

The address is a 123-byte proxy that loads its implementation from storage slot 0 and delegate-calls it. The implementation (unverified, 13,241 bytes) reports VERSION 1.4.1 and has the Safe 1.4.1 selectors (execTransaction, checkNSignatures, approveHash, swapOwner). Called through the proxy, checkNSignatures reverts GS026 for an ECDSA signature that does not recover to an owner, accepts a v=1 approval when the caller is the owner, and reverts GS025 when anyone else sends it. One owner, threshold 1. The Safe4337 module is enabled and names the canonical EntryPoint v0.7, which is how the owner's signed operations arrive.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: a lock: the owner's direct approval (v=1 from the owner) passes checkNSignatures at the block, so an owner with real code that can make calls still acts.
- Ruled out: the old root (a stored key to rotate): the owner keeps a direct path, so the loss is the signed shortcut, not the wallet.
- Ruled out: a failure with nobody migrating: the dossier lists no replay for this code and no call in the last 90 days.
- Ruled out: the 20 other proxies of this implementation: each has its own owners and is outside this card.

### Questions

- The implementation is unverified: does it match Safe 1.4.1 source in full (the bytecode differs from the canonical singleton 0x41675c09)?
- What does the second enabled module, 0xdcc0d3e071117c075e3a07d6979c04b2b45bfbd0, do: can it move funds without the owner's signature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
