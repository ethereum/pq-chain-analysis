---
id: contract-8888eb87-7702-own-key-only
format: 2
title: Batch-call account's funds lock if it moves to real code, not a delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  code: bytecode
  code_url: https://etherscan.io/address/0x8888eb87b631738d48d1e2a5a2d5ae8921888888#code
  copies: 3
  family: '0x1614428c251f619b7cb7352b54cb62b1fefcb0a320524505ac16e10a8210e81d'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  is: delegation
  target: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  says: the account's code is an EIP-7702 delegation to 0xf8d750c2
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  is: 20
  says: the account has sent 20 transactions
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  is: '1096965289296426'
  says: the account holds 0.0011 ETH
  for:
  - evidence-3
  - what
  - whose
- id: sel
  bytecode: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  has: 8063143ca9b01461004257806349acb1cf1461006a578063affed0e0146100a6
  says: 'the dispatcher has only three functions: execute 0x143ca9b0, the digest 0x49acb1cf and the nonce 0xaffed0e0'
  for:
  - action
  - evidence-1
  - what
- id: own
  bytecode: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461018b576040517f8baa579f
  says: execute reverts with 0x8baa579f unless the recovered address equals ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  has: 6001878285856040515f81526020016040526040516103d29493929190610b88565b6020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 1 forwarding all gas
  for:
  - evidence-1
  - what
- id: digest
  bytecode: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  has: 5f5f848484463060405160200161031b959493929190610a27565b
  says: the digest encodes the calls, the nonce, CHAINID and ADDRESS
  for:
  - notes
- id: call
  bytecode: '0xf8d750c2e656d059a7ad1bc69e843d75e2798f78'
  has: 5f6040518083038185875af1
  says: each call of the batch is a CALL with its value
  for:
  - what
- id: gate
  call: '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  data: '0x143ca9b000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: an empty batch at the current nonce 6, sent by another address with a zero signature, reverts with the wrong-signer
    error
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x4ca8b305accb907ca92897bd98c2ac47d1091b644f837b3f310ec97bf23601f3'
  to: '0x8888eb87b631738d48d1e2a5a2d5ae8921888888'
  ok: true
  says: the account sent execute to itself at block 25,923,792 and it succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8888eb87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA with an EIP-7702 delegation to unverified batch logic 0xf8d750c2 that runs batches only on
    a signature recovering the account''s own address (no msg.sender or ERC-1271 path); if the account takes this
    logic as real code, its ETH and tokens lock. PQ-20, INFORMATIONAL (re-rated from LOW), candidate on bytecode.
    Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0xf8d750c2 compares the ecrecover result with ADDRESS (bytecode check, 0x8baa579f revert from another sender); no CALLER bypass in code; cited tx is the account's own execute"
  claims: "6b60b9f2c16c3a7c0f412db92eb54a1c388f8ad0abb260f6056d8a644a6b4331"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic runs a batch only if the signature recovers the account itself; it has no stored key. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "55416aca1f548372a7ac1b733453a6ee25fe5e3e0c9242f1a8f37481b72b0005"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "70f05f88ea7762a8cc38812bd632b470383f4020dd483e510c83796ab8a27167"
related: []
---

## What happens

This account runs unverified batch-call logic through an EIP-7702 delegation, which keeps working. It runs a batch only when the signature recovers the account's own address. As real code its key would recover nothing and it could not send transactions: what it holds locks.

## Evidence

- The [account logic](https://etherscan.io/address/0xf8d750c2e656d059a7ad1bc69e843d75e2798f78#code) runs a batch only if the signature recovers the account itself; it has no stored key.
- A batch sent by another address with a signature that does not recover the account [reverts](https://etherscan.io/address/0x8888eb87b631738d48d1e2a5a2d5ae8921888888).
- The [account](https://etherscan.io/tx/0x4ca8b305accb907ca92897bd98c2ac47d1091b644f837b3f310ec97bf23601f3) delegates to this logic, signed its own batch in this transaction and holds 0.0011 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xf8d750c2 (3,073 bytes, unverified). The logic has three functions: 0x143ca9b0 (execute a batch of (target, value, data) calls with a nonce and a 65-byte signature), 0x49acb1cf (the digest) and 0xaffed0e0 (the nonce in slot 0); empty calldata is accepted. execute requires the nonce to equal slot 0 (error 0x756688fe), hashes the calls, the nonce, CHAINID and ADDRESS with the eth_sign prefix, recovers the signer through a staticcall to precompile 1 that forwards all gas, and reverts with 0x8baa579f unless the recovered address equals ADDRESS. It then increments the nonce and runs each call with its value. So every batch needs the account's own ECDSA key. Under EIP-8151 a delegation still recovers; as real code ecrecover returns nothing for it and EIP-3607 stops its transactions, so the ETH and tokens it holds would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the dispatcher has only the three selectors (sel), and the only comparison of the recovered address is with ADDRESS (own); the only storage is the nonce in slot 0.
- Ruled out: a direct path without a signature: execute has no msg.sender branch; a call from another address with a non-matching signature reverts with 0x8baa579f (gate). The account's own transaction also goes through the signature check (tx).
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards GAS (ecrec).
- Ruled out: replay across accounts or chains: the digest includes CHAINID and ADDRESS (digest), and only the account's own key matches.
- Ruled out: a rated issue: no replay is listed for this code and nothing fails under EIP-8151 with nobody migrating.
- Ruled out: other copies: the study counts 6 addresses with this code; this card covers this address alone, and the dossier lists no copies by address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 6 -> 3, every account on the delegate at block 26,438,999 (#3670).
