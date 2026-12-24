---
id: contract-13e41cde-7702-own-key-only
format: 2
title: Solver account accepts only its own key, which fails once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works under its EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13e41cde1d55880cbe031c69f206c2e9bc3c94c2'
  code: verified
  code_url: https://etherscan.io/address/0x7cb55539d1144f62422099c3fa3405092022c88c#code
  copies: 2
  family: '0x671e4e4f5e960863e1cd89504ad88d74bfa401da90dc1d9fb43d69002c762375'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Move the funds out, or to logic with another key, before replacing this delegation with real code.
evidence_level: source
checks:
- id: deleg
  code: '0x13e41cde1d55880cbe031c69f206c2e9bc3c94c2'
  is: delegation
  target: '0x7cb55539d1144f62422099c3fa3405092022c88c'
  says: the account delegates by EIP-7702 to SolverAccount
  for:
  - evidence-2
  - justification
  - what
- id: own
  source: '0x7cb55539d1144f62422099c3fa3405092022c88c'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 175
  - 177
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: erc1271
  source: '0x7cb55539d1144f62422099c3fa3405092022c88c'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 187
  - 189
  has: 'return _rawSignatureValidation(hash, signature) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: ERC-1271 answers with the same own-key check
  for:
  - what
- id: exec
  source: '0x7cb55539d1144f62422099c3fa3405092022c88c'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 205
  has: return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);
  says: only the EntryPoint or the account itself can execute calls
  for:
  - action
  - what
- id: doc
  source: '0x7cb55539d1144f62422099c3fa3405092022c88c'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 31
  - 32
  has: Solvers can delegate to this smart
  says: the account is a solver's own EOA delegating by EIP-7702
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13e41cde1d55880cbe031c69f206c2e9bc3c94c2'
  is: '259572935292600'
  says: the account holds about 0.00026 ETH
  for:
  - action
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13e41cde1d55880cbe031c69f206c2e9bc3c94c2'
  is: '10000000'
  says: the account holds 10 USDC
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13e41cde, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to Polytope Labs'' verified SolverAccount. The signature counts only
    if ECDSA recovers the account''s own address (SolverAccount.sol:176), for both user-operation paths and isValidSignature.
    execute runs only from the EntryPoint or the account itself, and there is no other key. Re-rated LOW -> INFORMATIONAL
    PQ-20, funds-locked: with real code its 10 USDC and 0.00026 ETH would lock. whose operator (solvers delegate
    their own accounts), as on the sibling contract-9c97b15c. Two other addresses run the delegate; this card describes
    this one only. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and erc1271 checks: _rawSignatureValidation and isValidSignature (SolverAccount.sol:175-189) require ECDSA to recover address(this); deleg, bal, usdc confirm"
  claims: "719bebe12fc4c5d60ca265fed25ecb7d3d54a4e71ea2ae083d56ed758e62d040"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "daa93b9880fca172f060f83da8eb559c146480b586238abe2e6aecb7bf438643"
related: []
---

## What happens

This solver's account delegates by EIP-7702 to logic that accepts an operation or an ERC-1271 signature only when ECDSA recovers the account's own address. If the account moves to real code, those signatures stop counting and its 10 USDC and some ETH lock; the delegation keeps working.

## Evidence

- [_rawSignatureValidation](https://etherscan.io/address/0x7cb55539d1144f62422099c3fa3405092022c88c#code) accepts a signature only when ECDSA recovers the account itself.
- The [account](https://etherscan.io/address/0x13e41cde1d55880cbe031c69f206c2e9bc3c94c2) delegates to this logic and holds 10 USDC and 0.00026 ETH.

## Reviewer notes

### Mechanism

The account (nonce 16) holds the EIP-7702 indicator to SolverAccount 0x7cb5...c88c. validateUserOp (lines 103-140) accepts a 65-byte signature through Account's _validateUserOp, or a 162-byte one whose solver part goes to _rawSignatureValidation; isValidSignature (lines 187-189) uses the same check. _rawSignatureValidation (lines 175-177) requires ECDSA.recover(hash, signature) == address(this). execute is open only to the EntryPoint (0x4337...f108) and the account itself (lines 198-206). With real code at the account, EIP-8151 makes the recovery of its own address fail, so no user operation validates and isValidSignature refuses; EIP-3607 stops its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 fallback: isValidSignature itself recovers with ECDSA against the account (lines 187-189); it asks no other code.
- Ruled out: a stored or replaceable signer: the only accepted key is address(this); the logic has no setter and no storage key.
- Ruled out: an unsigned exit: execute needs the EntryPoint (after a signed user operation) or the account itself as caller (lines 198-206).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas.
- Ruled out: other copies: two other addresses run this delegate; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
