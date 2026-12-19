---
id: contract-6f45189a-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose its signed permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; permit stops working for them.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  has: 602060006080600060015afa
  says: permit staticcalls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  has: '15600051908115179084141517'
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  has: 60243560043560601b60601c33
  says: approve writes the allowance of the caller from its arguments, with no signature
  for:
  - action
  - justification
  - what
- id: deadline
  bytecode: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  has: 6064358042116103e8
  says: permit's first guard is the deadline against the block time
  for:
  - what
- id: no-owner
  selector: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - what
- id: no-pause
  selector: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: holder-balance
  call: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73b631c81b2c620789a8d97db1e2ed738230f700'
  is: '1411450111928093804539748'
  says: a holder account holds about 1.41 million of the tokens
  for:
  - whose
- id: holder-code
  code: '0x73b631c81b2c620789a8d97db1e2ed738230f700'
  is: delegation
  says: that holder is a user account with an EIP-7702 delegation, not a contract
  for:
  - whose
- id: self-balance
  call: '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25'
  is: '0'
  says: the token holds none of itself; the balances belong to holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f45189a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: permit is ECDSA-only, direct approve open; the refuter agrees with
    no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "df3c21b0475e772c44390a0f1c47431448c6b008646a477a98bb3ab7d948daa2"
related: []
---

## What happens

Holders approve a spender by an ECDSA-only permit signature or by calling approve directly. Permit is open: no owner, no pause, only a deadline. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x6f45189adc5ce2e6e2ee0e5f0ac126fef40a3f25#code) recovers the permit signer and requires it to equal the owner; it never asks the owner's account.

## Reviewer notes

### Mechanism

Unverified 1,494-byte hand-written ERC-20 (name() 'bytecode20', symbol() 'gas', fixed supply 1e25, no mint); code hash matches the dossier. permit (0xd505accf, at 0x230) reverts if block.timestamp > deadline (0x235), builds the EIP-712 digest with the owner's nonce (slot owner<<96|0x0d), and staticcalls the precompile 0x01 forwarding all gas (0x386-0x391). It then requires success, a non-zero result and result == owner (0x392-0x39e), else reverts 0x8baa579f; on success it bumps the nonce and writes the allowance. approve (0x095ea7b3, at 0x1e1) writes the allowance for CALLER with no signature. The dispatcher holds only ERC-20 and permit functions: no owner, pause, upgrade or mint. Under EIP-8151 the precompile returns nothing for an owner with real code; memory 0 then still holds the digest, which does not equal the owner, so permit reverts. The direct approve path is untouched.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code, and the only external call in permit is the staticcall to the precompile.
- Ruled out: A fixed gas amount: the precompile call forwards GAS (5a fa), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: Proxy or admin: no owner() selector and no delegatecall path in the dispatcher; the tool reads it as not upgradeable.
- Ruled out: Holdings: the token holds none of itself (balanceOf(self) is 0); the tool reads no ETH or priced tokens.

### Questions

- Whether permit was ever used here is not established: the code exists since block 19,359,590 and the three parties of the last transfer (block 26,181,813) have nonce 0; a full scan of Approval logs was not done.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
