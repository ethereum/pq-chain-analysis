---
id: contract-ee0b13c5-rotate-signer-before-migrating
format: 2
title: Multisig wallet locks if its owners' accounts take real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owner keys move to real code; the owners can replace themselves first by a signed setOwners.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xee0b13c5f25db9d38a8a64937744bf74736c96eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 8006
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Replace any owner key that will take real code through a signed setOwners before it does, keeping two owners able to sign.
evidence_level: bytecode
checks:
- id: threshold
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  fn: threshold()(uint256)
  is: "2"
  says: two owner signatures are required
  for: [what, evidence-2]
- id: owners
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  fn: owners()(address[])
  is: ["0x812b6e69bb119dadfbd51e205ef80fb04757349b", "0x90249b71c9e30d4825079c1ed7ee5c0dc479c869", "0xab19e1b1b055371433fad87bd0efc0fd97335590", "0xcce0d0939f0412a5050401092a9bac704b9a20b5", "0xe99180023e4b84c948bd6bf26f18ac9f6824723d"]
  says: the wallet has five owners
  for: [what, evidence-2]
- id: owner-1-code
  code: "0x812b6e69bb119dadfbd51e205ef80fb04757349b"
  is: empty
  says: owner 1 is a plain key
  for: [justification]
- id: owner-2-code
  code: "0x90249b71c9e30d4825079c1ed7ee5c0dc479c869"
  is: empty
  says: owner 2 is a plain key
  for: [justification]
- id: owner-3-code
  code: "0xab19e1b1b055371433fad87bd0efc0fd97335590"
  is: empty
  says: owner 3 is a plain key
  for: [justification]
- id: owner-4-code
  code: "0xcce0d0939f0412a5050401092a9bac704b9a20b5"
  is: empty
  says: owner 4 is a plain key
  for: [justification]
- id: owner-5-code
  code: "0xe99180023e4b84c948bd6bf26f18ac9f6824723d"
  is: empty
  says: owner 5 is a plain key
  for: [justification]
- id: foreign-sigs
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  data: "0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179879be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x48607662"
  says: execute with signatures that recover no owner is refused
  for: [what, evidence-1]
- id: recover-layout
  bytecode: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  has: 845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa
  says: the code lays out a digest, v (masked to a byte), r and s in memory and STATICCALLs on them, the ecrecover precompile's input
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so an owner's account is never asked
  for: [what, justification]
- id: set-owners-gate
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  data: "0xf3182e85000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x007c3a9b"
  says: setOwners is refused to an outside caller
  for: [evidence-3]
- id: set-owners-self
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  data: "0xf3182e85000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef"
  from: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  is: "0x"
  says: and accepted from the wallet itself, that is, through a signed execute
  for: [evidence-3, justification, action]
- id: nonce
  call: "0xee0b13c5f25db9d38a8a64937744bf74736c96eb"
  fn: nonce()(uint256)
  is: "30"
  says: the wallet has executed 30 signed transactions
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five plain-key owners, threshold 2; foreign signatures revert and the code lays out an ecrecover call with no 1626ba7e; setOwners is accepted only from the wallet."
  claims: "273b0da8adac6e3cb9824d0f4537abf4d809e1ecb1ab9516f66167d753ade095"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This 2-of-5 multisig wallet moves funds only through execute, with two owners' ECDSA signatures and no ERC-1271.
Owners whose accounts take real code can no longer sign; once fewer than two can, the funds lock. The owners can
first replace themselves through a signed setOwners.

## Evidence

- [execute](https://etherscan.io/address/0xee0b13c5f25db9d38a8a64937744bf74736c96eb#code) recovers each signature with the ecrecover precompile and refuses
  signatures that recover no owner.
- [The wallet](https://etherscan.io/address/0xee0b13c5f25db9d38a8a64937744bf74736c96eb#readContract) has five owners, all plain keys, needs two of them, and
  has run 30 signed transactions.
- [setOwners](https://etherscan.io/address/0xee0b13c5f25db9d38a8a64937744bf74736c96eb#code) is accepted only from the wallet itself.

## Reviewer notes

### Mechanism

The code is unverified; its selectors match a SimpleMultiSig with an extra setOwners(uint256,address[]). A call to
execute with two foreign signatures STATICCALLs the ecrecover precompile (seen in a debug_traceCall at the block) and
reverts 0x48607662 on a recovered address that is not an owner. setOwners reverts for any caller but the wallet, so
the owners change only by a signed execute that calls the wallet itself. Under EIP-8151 an owner whose account has
real code is not recovered; with threshold 2, the wallet locks when four of the five owners can no longer sign.

### Checks

- Header facts at block 26,590,000; row 1991 of the post-snapshot rows (#465, task #604), family `0xf96692e8`.
- The wallet holds about $8,006 in tokens and no ETH. One owner has nonce 8, the other four nonce 0.
- Not checked: whether execute forwards its gas-limit argument as the call's gas; the finding does not depend on it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e); its one open question did not bear on the finding and is now a limit of scope under Checks.
