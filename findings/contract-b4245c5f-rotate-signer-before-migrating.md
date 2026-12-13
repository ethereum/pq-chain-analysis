---
id: contract-b4245c5f-rotate-signer-before-migrating
format: 2
title: Multi-owner wallet's executes stop when enough owners move to code
status: confirmed
severity: INFORMATIONAL
justification: Executes need two owner signatures; the other owners can swap a migrated owner out.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owners swap out any owner whose account will take real code, before that migration.
evidence_level: bytecode
checks:
- id: owners
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: getOwners()(address[])
  is:
  - "0xe70c0a1f37ce6ed4421a6f2b87ee47d5f11f11c0"
  - "0x293a101c65a367263141e0f354f1c6fcd190cef3"
  - "0xe04ee68a5f902eeaec32c93d001e26d8ca6a3d23"
  says: three owners are configured, each a plain key at the block
  for: [what, evidence-1]
- id: threshold
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: standardThreshold()(uint256)
  is: 2
  says: executes need two owner signatures
  for: [what, justification]
- id: ownercount
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: ownerCount()(uint256)
  is: 3
  says: the owner set has three of five possible owners
  for: [notes]
- id: ecrecover
  bytecode: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  has: 60015afa
  says: the code calls the ecrecover precompile to check owner signatures
  for: [what, evidence-1]
- id: erc1271
  bytecode: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  has: 1626ba7e
  says: the wallet also answers ERC-1271 for its own assets
  for: [notes]
- id: swap
  selector: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: SWAP_OWNER_TYPEHASH()
  says: the code has a signed owner-swap, so the remaining owners can replace a migrated one
  for: [action, justification, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L21
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: owner1-code
  code: "0xe70c0a1f37ce6ed4421a6f2b87ee47d5f11f11c0"
  is: empty
  says: the first owner is a plain key
  for: [notes]
- id: owner2-code
  code: "0x293a101c65a367263141e0f354f1c6fcd190cef3"
  is: empty
  says: the second owner is a plain key
  for: [notes]
- id: owner3-code
  code: "0xe04ee68a5f902eeaec32c93d001e26d8ca6a3d23"
  is: empty
  says: the third owner is a plain key
  for: [notes]
- id: high
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: highThreshold()(uint256)
  is: 2
  says: the higher threshold is also two, so every signed call needs two owners
  for: [what, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute counts ecrecover'd owners to threshold 2 (both thresholds read 2); three plain-key owners; no CALLER path, so no direct twin"
  claims: "892ae92c5f319c9359388f836c489aa3cec720ff93124557993a69d412fed7d9"
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute counts ecrecover'd owners to threshold 2 (both thresholds read 2); three plain-key owners; no CALLER path, so no direct twin"
  claims: "4a58f6aa0b28ef4831815e491791a33bb4219641afa5ef22ae1fb301247336cf"
related: []
---

## What happens

This unverified multi-owner wallet runs calls and answers ERC-1271 only when two of its three owners sign; both thresholds are 2. A migrated owner's key stops counting; the other two can swap it out, but two migrations without a swap leave the wallet unable to act.

## Evidence

- `getOwners()` returns three plain-key owners and [`standardThreshold()`](https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e#code)
  reads 2 at the block; the code checks owner signatures with ecrecover.
- The code carries a signed owner-swap (SWAP_OWNER_TYPEHASH), so the remaining owners can replace a migrated one. ([the account](https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e))

## Reviewer notes

### Mechanism

The dispatch decodes to `execute(address,uint256,bytes,uint256,bytes[])`, `isValidSignature`, `isOwner`, `getOwners`, `ownerCount`, `standardThreshold`, `highThreshold`, `MAX_OWNERS`/`MIN_OWNERS` (5/3), `SWAP_OWNER_TYPEHASH`, `ADD_OWNER_TYPEHASH`, `EXECUTE_TYPEHASH`, `nonce()` and the receiver hooks. execute recovers each signature with ecrecover and counts matching owners up to the threshold. The runtime has no CALLER opcode outside its metadata, so no owner can act by a direct call: there is no direct twin, and owner changes are signed too. Both thresholds read 2, so which calls need the higher one does not change the outcome. The wallet holds nothing at the block.

### Checks

- eth_getCode at block 26,590,000: 5,571 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- getOwners() at block 26,590,000: 0xe70c0a1f…, 0x293a101c…, 0xe04ee68a…, each a plain key (no code); ownerCount() 3;
  standardThreshold() 2; highThreshold() 2; nonce() 0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).
