---
id: contract-28d9cced-signed-shortcut-lost
format: 2
title: Feed owners whose accounts take real code lose signed price updates
status: candidate
severity: INFORMATIONAL
justification: A feed owner loses signed updates only by moving its account to real code, and direct pushes still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  code: decompiled
  code_url: code/0x67c1ba2b462c439fb884a3ff6996b65c23c75db7762c5f886236205f18129444.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 150355
impact: liveness
action: Tell feed owners moving their accounts to real code to push prices by direct call or through pushers they
  allow.
evidence_level: bytecode
checks:
- id: signed-hash
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 602081019146835230604083015288606083015260808201528960a082015260a0815261312f60c082612687565b5190207f
  says: the signed update hashes the chain id, this address and its arguments under the signed-message prefix (0x3102-0x3133)
  for:
  - evidence-1
  - what
- id: signed-check
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 5b906138e6565b6001600160a01b0316810361019e57
  says: the recovered address must equal the address named in the call, else the call reverts (offsets 0x3164-0x3179)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 60015afa15
  says: the recovery calls the precompile at 0x01 with all remaining gas
  for:
  - what
- id: direct-push
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 335f908152600860205260409020546001600160a01b03811690811561018f57
  says: a direct push looks up the sender in the slot-8 mapping and reverts only when it is unset (offsets 0x16-0x35)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ns-register
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 3360601b335f52600860205260405f2060018060a01b0333166bffffffffffffffffffffffff60a01b825416179055
  says: registering feeds maps the caller to itself in the slot-8 mapping, so an owner can push directly
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit
  for:
  - evidence-1
  - what
- id: price-fn
  selector: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  fn: price(bytes32)
  says: the contract exposes a price read per feed
  for:
  - what
- id: ns-self
  call: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  fn: namespaceRemapping(address)(address)
  args:
  - '0xe3ffa73f3a3b56e693c2ed775464cb3fbe78307b'
  is: '0xe3ffa73f3a3b56e693c2ed775464cb3fbe78307b'
  says: the feed owner is mapped to itself, so it can push directly with no signature
  for:
  - evidence-3
  - justification
  - what
- id: ns-feeds
  storage: '0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39'
  slot: '0x8aa34e83d7b866bbb7ce3e8bc5f3ed4c84f295a34584a04b8039a54684ad8e4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the feed owner has one feed here (low byte of its slot-7 entry), so the signed update can run for it
  for:
  - evidence-3
- id: ns-code
  code: '0xe3ffa73f3a3b56e693c2ed775464cb3fbe78307b'
  is: empty
  says: the feed owner has no real code at the block, so its signatures still recover
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28d9cced, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating (LOW) to signed-shortcut-lost, INFORMATIONAL PQ-19 (candidate):
    Feed owners whose accounts take real code lose signed price updates. Feed owners can push the same prices by
    a plain call. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show owner-only ECDSA recovery with no ERC-1271 and a direct push via the slot-8 mapping; a self-mapped feed owner with no code keeps the signed path live"
  claims: "bf28b7bc9188c479aaa56b1e4dbdb8cd9aba0d10d0f99c026e6931dc0255330a"
related: []
---

## What happens

This unverified price contract stores prices that a feed owner or its pushers send by direct call, or that anyone relays with the owner's ECDSA signature. An owner whose account takes real code loses the signed path, not the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39#code) accepts a signed update only when ECDSA recovers the feed owner named in the call; it has no ERC-1271 check.
- [Direct pushes](https://etherscan.io/address/0x28d9ccedf1b7ac9b3f090f4f0292837de87c1d39#code) need no signature: the sender must be a feed owner or a pusher mapped to one.
- [One feed owner](https://etherscan.io/address/0xe3ffa73f3a3b56e693c2ed775464cb3fbe78307b) has a feed here, is mapped to itself and has no real code, so its signed update is open.

## Reviewer notes

### Mechanism

Fallback (calldata of 4-byte expiry plus 32-byte price words, offsets 0x0f-0x170): the sender's slot-8 entry (namespaceRemapping) must be set, else revert 0xa0273970; each word's feed index is bounded by the owner's slot-7 feed count and its timestamp must be newer; the word is stored at owner<<96|index. Registering feeds (0x186071b8, 0x2861-0x28fb) sets namespaceRemapping(owner)=owner, so an owner pushes directly. 0x78ce3ae1(address owner, uint256, uint248, bytes sig) enters 0x3069: deadline, owner nonzero, the same index and freshness checks, then hashes chainid, this, the arguments with the eth-signed prefix, recovers with an ECDSA routine that rejects wrong lengths and high s (precompile with all gas, 0x3a0c) and requires the result to equal the owner argument (0x316a-0x3179) before the same store. Under EIP-8151 a recovery of an owner with real code returns nothing and the call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 as filed: pushes are authorised by the sender's mapping, not by a stored signing key; both recoveries compare with an address named in the call (0x0a58-0x0a84, 0x316a-0x3179).
- Ruled out: Pusher entry: allowPushers (0xba3f48e4) recovers the pusher's consent; 0xeff77369 does the same act for a pusher with code by asking it through 0xd117ca5f(owner) with all gas (0x0403-0x0430), so a migrated pusher can still join if its code answers that call.
- Ruled out: PQ-14: the precompile call forwards GAS, no fixed amount (0x3a0c).
- Ruled out: ERC-1271: neither 1626ba7e, 0b135d3f nor 20c13b0b occurs in the code.
- Ruled out: Not an unused implementation: a feed owner has a feed registered at this address itself (its slot-7 entry is 1 at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
