---
id: contract-fc1e3d82-rotate-signer-before-migrating
format: 2
title: NFT sale contract owner must move ownership before taking real code
status: candidate
severity: INFORMATIONAL
justification: Listings stop if the owner key moves to real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a#code
  proxy_of: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand the proxy admin role to another address, then transfer ownership to a new signing key, before the owner
  takes real code.
evidence_level: bytecode
checks:
- id: recover-721
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  data: '0xb8f306b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature ''v'' value'
  says: the ERC-721 listing function recovers a signature with ECDSA
  for:
  - evidence-1
  - what
- id: recover-1155
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  data: '0x02236ca500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature ''v'' value'
  says: the ERC-1155 listing function recovers a signature with ECDSA
  for:
  - what
- id: owner-cmp
  bytecode: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  has: 5b90506001600160a01b038116158015906124ec57506124d7610ad2565b6001600160a01b0316816001600160a01b031614
  says: the recovered address must be nonzero and equal to the value of the owner getter at 0x0ad2
  for:
  - evidence-1
  - justification
  - what
- id: owner-getter
  bytecode: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  has: 5b6000546201000090046001600160a01b0316
  says: the routine at 0x0ad2 reads the owner from slot 0, shifted by two bytes
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  has: 70496e76616c6964205369676e6174757265
  says: the code reverts with 'Invalid Signature' when the check fails
  for:
  - evidence-1
- id: owner
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  fn: owner()(address)
  is: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
  says: the owner at the block is 0x7c18
  for:
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007c18f7f6f3120eca5ab1cac4e032738635e833cc'
  says: the proxy's EIP-1967 admin is the same address as the owner
  for:
  - evidence-2
- id: admin-blocked
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  fn: transferOwnership(address)()
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
  reverts_with: admin cannot fallback to proxy target
  says: the owner, being the proxy admin, cannot call transferOwnership through the proxy as things stand
  for:
  - action
- id: changeadmin
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  data: '0x8f2839700000000000000000000000001111111111111111111111111111111111111111'
  from: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
  is: 0x
  says: the admin can hand the admin role to another address
  for:
  - action
- id: xfer-override
  call: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  fn: transferOwnership(address)()
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x7c18f7f6f3120eca5ab1cac4e032738635e833cc'
  override:
    '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a':
      stateDiff:
        '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: []
  says: once the admin role is elsewhere, the owner's transferOwnership call succeeds
  for:
  - action
  - justification
- id: xfer-store
  bytecode: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  has: 0160a01b03909216620100000262010000600160b01b0319909216919091179055
  says: transferOwnership writes the new owner into slot 0
  for:
  - action
  - justification
- id: counter
  storage: '0xfc1e3d828349b9f8640f308da34d3ba08ebe9d7a'
  slot: 6
  is: 0
  says: the sale counter is zero at the block
  for:
  - what
- id: counter-inc
  bytecode: '0x19637a4a45305b619c6133bbdddd9107449f5bc7'
  has: '600660008154809291906001019190505550600654'
  says: each listing increments the sale counter in slot 6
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
- who: r-fc1e3d82, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees, reading the unverified implementation''s bytecode: listings pass only on an ECDSA
    signature by owner(); the owner, also the proxy admin, can hand off admin with changeAdmin then transferOwnership;
    INFORMATIONAL notice. Correction: dropped the author''s open question on callers and unpriced holdings, since
    the card claims neither'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both listing functions recover an ECDSA signature that must equal owner() (bytecode checks, calls reaching the v check); the owner is a codeless key and can hand off ownership after changeAdmin."
  claims: "f8b5073306499bd7f5dfd5f81c6e97a5b1097f70f1dbfd5546932fed3b15bcb9"
related: []
---

## What happens

This NFT sale contract lists a sale only with a signature that recovers to its owner's address. If the owner account moves to real code, new listings stop until ownership moves to another key; an EIP-7702 delegation keeps working. No sale has been listed under this code: its sale counter is zero.

## Evidence

- [Its code](https://etherscan.io/address/0x19637a4a45305b619c6133bbdddd9107449f5bc7#code) rejects a listing as "Invalid Signature" unless the recovered address is the owner.
- [The owner](https://etherscan.io/address/0x7c18f7f6f3120eca5ab1cac4e032738635e833cc) is an account without code that is also the proxy's admin.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, implementation 0x19637a4a, unverified) exposes two listing functions, 0xb8f306b0 (ERC-721) and 0x02236ca5 (ERC-1155); both recover a signature with ECDSA (OpenZeppelin-style, s and v checked) and revert 'Invalid Signature' unless the recovered address is nonzero, equals owner() (slot 0, bits 16-175) and the signed hash is not yet marked used (mapping at slot 4). The precompile is called with all remaining gas. transferOwnership (owner only) rewrites slot 0 and emits OwnershipTransferred. The owner 0x7c18 is also the proxy admin, and a transparent proxy refuses the admin's calls to the implementation, so the owner must first changeAdmin (which it can call) or upgrade, then call transferOwnership. The sale counter (slot 6) is incremented on each listing and reads zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the check compares the recovered address with owner() only, and the code holds no isValidSignature selector.
- Ruled out: a listing without a signature: the other entry points act on existing sales (buy, cancel, 0x97a09c95, 0x8444ba73 revert 'Sale is not the existed') or are owner settings.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: the implementation 0x19637a4a itself: its own row was settled as removed (never initialized, not in use).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
