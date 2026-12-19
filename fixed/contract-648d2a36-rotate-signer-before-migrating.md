---
id: contract-648d2a36-rotate-signer-before-migrating
format: 2
title: Token oracle key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the oracle account moves to real code; the owner, the same account, can then set a new
  oracle key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  code: bytecode
  code_url: https://etherscan.io/address/0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new oracle key with setOracle before moving the current oracle account to real code.
evidence_level: bytecode
checks:
- id: oracle-cmp-1
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 6001549091506001600160a01b03166104c882876116f7565b6001600160a01b03161461050f57
  says: the first signed function loads slot 1 (the oracle), recovers the signer and continues only if they are
    equal
  for:
  - evidence-1
  - justification
  - what
- id: oracle-cmp-2
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 6001549091506001600160a01b031661157d82856116f7565b6001600160a01b0316146115c457
  says: the second signed function does the same comparison with slot 1
  for:
  - evidence-1
  - what
- id: bad-oracle-sig
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 426164206f7261636c6520736967
  says: the revert text 'Bad oracle sig' when the recovered address is not the oracle
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the helper calls precompile 1 (ecrecover) with all remaining gas
  for:
  - justification
  - what
- id: set-oracle-owner
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 5b5f546001600160a01b03163314610fd157
  says: setOracle requires the caller to be the address in slot 0, the owner
  for:
  - action
  - justification
- id: set-oracle-write
  bytecode: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  has: 5b600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setOracle writes the new address into slot 1, the oracle
  for:
  - action
  - justification
- id: set-oracle-sel
  selector: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  fn: setOracle(address)
  says: setOracle is in the dispatcher
  for:
  - action
- id: oracle
  storage: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  slot: '0x1'
  is: '0x000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450'
  says: the stored oracle key
  for:
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  slot: '0x0'
  is: '0x000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450'
  says: the owner, who can call setOracle, is the same account
  for:
  - action
  - evidence-2
  - justification
- id: oracle-code
  code: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: empty
  says: the oracle account has no code at the block
  for:
  - evidence-2
  - what
- id: oracle-nonce
  nonce: '0xe47c3e290303feff8893b6cc49538c6757286450'
  min: 387
  says: the oracle and owner account is live
  for:
  - evidence-2
- id: name
  call: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  fn: name()(string)
  is: Fork Backed USDT
  says: the token's name on chain
  for:
  - what
- id: mint-tx
  tx: '0xe158d5e54e35295750e155c2c49acdfbd4c2073729d8b4ec0548d451568a3014'
  to: '0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc'
  ok: true
  says: a mint call to the contract succeeded shortly before the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-648d2a36, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Fork Backed USDT: two signed functions accept a message only when ECDSA recovers the
    stored oracle (slot 1), with no ERC-1271 path; the owner, the same live account, can set a new oracle with setOracle
    by direct call. Messages expire and are consumed on use. A key-rotation notice: re-rated from the study''s LOW
    to INFORMATIONAL (PQ-17). Refuter agreed. Candidate on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d51e489bb3370282b652f2c216277f99bc0dd0c9018466d8789f8dd8f7f228a7"
related: []
---

## What happens

The Fork Backed USDT token accepts two kinds of signed message only with an ECDSA signature from the oracle key kept in storage. If that account moves to real code, its signatures stop matching and both functions revert; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x648d2a3613e4cd7d0b89cae17d17a6eb5bb33efc#code) compares the recovered address with the stored oracle and reverts with "Bad oracle sig".
- The oracle and the owner are the same [account](https://etherscan.io/address/0xe47c3e290303feff8893b6cc49538c6757286450), which has no code and has sent at least 387 transactions.

## Reviewer notes

### Mechanism

Unverified bytecode. Two external functions (selectors 0x05b72858 and 0xe860fbed) hash a message with the Ethereum Signed Message prefix, pass a 65-byte signature to a helper at 0x16f7 that calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x179b), then compare the result with SLOAD(1), the oracle (at 0x4b0 and 0x1565), reverting with 'Bad oracle sig' when they differ. The first also requires a timestamp within 7,200 seconds ('Expired'). setOracle (0x7adbf973, body at 0xf8c) requires CALLER == SLOAD(0), the owner, and writes the new address into slot 1. At the block slots 0 and 1 both hold 0xe47c3e29...6450, an account with no code and nonce 387. The owner check uses msg.sender, so the owner can still call setOracle after moving to real code; only signatures from the old oracle key stop working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the oracle: the bytecode has a single STATICCALL, the one to the precompile, and the only comparison of its result is with slot 1.
- Ruled out: a fixed gas amount: the recovery call forwards GAS, not a constant.
- Ruled out: an unset or contract key: slot 1 holds an account with no code and a nonce of 387.
- Ruled out: a dead path: the contract was called 7 times in the 90 days before the block; a mint call in block 26,148,188 succeeded (tx 0xe158d5e5…).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
