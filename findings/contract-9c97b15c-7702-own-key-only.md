---
id: contract-9c97b15c-7702-own-key-only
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
  address: '0x9c97b15c361e390a46a6a920538508dc3a37c5e9'
  label: 'deployed by Polytope Labs: Deployer 2'
  code: verified
  code_url: https://etherscan.io/address/0xaad062555800a97af062795189e32a3cbd045612#code
  copies: 5
  family: '0x2c7053c475068fa8bd650e620e3ce2cbf34bf72923ea7cf7e7e2d81f0ad5ad5b'
value:
  usd: 44
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Move the funds out, or to logic with another key, before replacing this delegation with real code.
evidence_level: source
checks:
- id: deleg
  code: '0x9c97b15c361e390a46a6a920538508dc3a37c5e9'
  is: delegation
  target: '0xaad062555800a97af062795189e32a3cbd045612'
  says: the account delegates by EIP-7702 to SolverAccount
  for:
  - justification
  - what
- id: own
  source: '0xaad062555800a97af062795189e32a3cbd045612'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 196
  - 198
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xaad062555800a97af062795189e32a3cbd045612'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 204
  - 206
  has: 'return _rawSignatureValidation(hash, signature) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: ERC-1271 answers with the same own-key check
  for:
  - what
- id: doc
  source: '0xaad062555800a97af062795189e32a3cbd045612'
  file: src/apps/intentsv2/SolverAccount.sol
  lines:
  - 33
  - 35
  has: a solver's EOA delegates to through EIP-7702
  says: the account is a solver's own EOA
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c97b15c361e390a46a6a920538508dc3a37c5e9'
  is: '21251470039575522'
  says: the account holds about 0.021 ETH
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
- who: r-9c97b15c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to Polytope Labs'' SolverAccount (verified): user operations, intent
    selection and ERC-1271 count only when ECDSA recovers the account''s own address; only the EntryPoint or the
    account executes, no other key. Re-rated from LOW to INFORMATIONAL PQ-20: if it takes this logic as real code,
    its about 0.021 ETH is locked. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to SolverAccount, own-key-only _rawSignatureValidation and ERC-1271 path, and 0.021 ETH balance all re-checked on the node; PQ-20 migration notice at INFORMATIONAL with funds-locked impact and operator-owned funds follows the rules."
  claims: "ba187fdfd8e473674e7444b8cb08f71972d2646c36333c4ebbfa37524c9669f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "c9d0eb802d3f9f7ed58795883b793c1a650bcd451282b2c446a18aa00016ed46"
related: []
---

## What happens

This solver's account delegates by EIP-7702 to logic that accepts an operation or an ERC-1271 signature only when ECDSA recovers the account's own address. If the account moves to real code, those signatures stop counting and its ETH is locked; the delegation keeps working.

## Evidence

- [_rawSignatureValidation](https://etherscan.io/address/0xaad062555800a97af062795189e32a3cbd045612#code) accepts a signature only when ECDSA recovers the account itself.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to SolverAccount. validateUserOp (lines 130-166) accepts a 65-byte signature through Account's _validateUserOp, or a 162-byte one whose solver part goes to _rawSignatureValidation; isValidSignature (lines 204-206) uses the same check. _rawSignatureValidation (lines 196-198) requires ECDSA.recover(hash, signature) == address(this). execute is open to the account itself and EntryPoint v0.9 only. With real code at the account, EIP-8151 makes the recovery of its own address fail, so no user operation validates and isValidSignature refuses; EIP-3607 stops its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: an ERC-1271 fallback: isValidSignature itself recovers with ECDSA against the account (lines 204-206), it asks no other code.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover, which calls the precompile with all remaining gas.
- Ruled out: a stored or replaceable signer: the only accepted key is address(this); there is no setter.
- Ruled out: five other addresses run the same delegate; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 6 -> 5, every account on the delegate at block 26,438,999 (#3670).
