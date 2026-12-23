---
id: contract-af5c15e7-rotate-signer-before-migrating
format: 2
title: Signed-batch function stops if its owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only breaks if the owner moves its plain account to real code; the owner can hand ownership to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  code: bytecode
  code_url: https://etherscan.io/address/0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c#code
  copies: 1
  admin: '0x8505212140149107dd46418fb6f8ffa189985431'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Hand ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: badsig
  call: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  data: '0x5f99eda700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a valid ECDSA signature from a key that is not the owner is refused by the batch function with Invalid signature
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the ECDSA upper-half s bound of OpenZeppelin's recover
  for:
  - evidence-1
  - what
- id: ownerslot
  bytecode: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  has: 9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
  says: the code holds the OpenZeppelin Ownable owner storage slot, which the recovered address is compared with
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  has: 60015afa
  says: the ECDSA recovery calls address 1 with all gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: no1271
  selector: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the code
  for:
  - what
- id: no1271b
  selector: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is not in the code
  for:
  - notes
- id: owner
  call: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  fn: owner()(address)
  is: '0x8505212140149107dd46418fb6f8ffa189985431'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x8505212140149107dd46418fb6f8ffa189985431'
  is: empty
  says: the owner has no code, so it is a plain account today
  for:
  - evidence-2
  - justification
  - what
- id: transfer-ok
  call: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8505212140149107dd46418fb6f8ffa189985431'
  is: 0x
  says: transferOwnership(address) succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-no
  call: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: another caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  is: 0
  says: the contract holds no ether
  for:
  - what
- id: init-tx
  tx: '0x38ba2177eabedbfd82c0f02a514cfca75dbd99f6fcd1fe50da522507acdf57e4'
  to: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  ok: true
  says: the one call read is initialize(owner) from the owner, which succeeded
  for:
  - evidence-3
  - what
- id: init-flag
  storage: '0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: 'the OpenZeppelin initializer slot is 1: initialized once'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-af5c15e7, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed-batch function stops if its owner key moves to real code. Its batch function takes only an
    ECDSA signature that recovers to the owner; ERC-1271 is not tried. The owner has no code today. Real code there
    stops that path; an EIP-7702 delegation keeps working. The owner can first pass ownership to a new key. It holds
    no ether; the one call read set its owner. Hand ownership to a new key with transferOwnership before the owner''s
    account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its batch function takes only an ECDSA signature that recovers to the owner; ERC-1271 is not tried. The owner has no code today. Real code there stops that path; an EIP-7702 delegation keeps working. The owner can first pass ownership to a new key. It holds no ether; the one call read set its owner.

## Evidence

- The [unverified code](https://etherscan.io/address/0xaf5c15e7a76422fb27a32c7cf67a76a118e84b6c#code) refuses a valid signature from another key with "Invalid signature"; the check reads the owner slot.
- The [owner](https://etherscan.io/address/0x8505212140149107dd46418fb6f8ffa189985431) has no code; it can call transferOwnership, and any other caller is refused.
- The [initialize call](https://etherscan.io/tx/0x38ba2177eabedbfd82c0f02a514cfca75dbd99f6fcd1fe50da522507acdf57e4) set that owner at block 26,410,737.

## Reviewer notes

### Mechanism

Code is unverified; read from the disassembly at block 26,438,999. The batch function (selector 0x5f99eda7, arguments bytes[], uint256, bytes) rebuilds a hash, recovers the signer with OpenZeppelin's ECDSA (one STATICCALL to address 1 with all gas forwarded, the only recovery in the code), and reverts with "Invalid signature" unless the recovered address equals the OpenZeppelin Ownable owner slot. Only then it loops over the batch with DELEGATECALL to itself. A used-flag mapping (slot 4) is set per uint256 argument. Owner changes only through transferOwnership (onlyOwner, Ownable v5). No ERC-1271 selector is in the code, so a signer with real code cannot sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the selectors 0x1626ba7e and 0x20c13b0b are absent, so a signer with real code has no path.
- Ruled out: Fixed gas: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), so no PQ-14.
- Ruled out: The family's replay (tx 0x6b9b...a9ec) goes to another contract, a proxy at 0x00550b6b6a1f8f497e5340812812e5f1cdd05500 whose implementation 0x830a540b29deae7ede569642d4973e623ad0bd27 has different code (15,778 bytes, not 15,829); not cited.
- Ruled out: The owner's direct call: no onlyOwner function is shown to give the same effect as the signed batch, so this is PQ-17, not PQ-19.
- Ruled out: Not an implementation behind a proxy: the ERC-1967 implementation slot is empty and this address was initialized itself.

### Questions

- Does any proxy use this address as its implementation, and is it in use at all? That needs Upgraded logs (not readable here).
- What the owner's signature authorises (whose funds the batch moves) is not read from the code; whose money is at stake is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
