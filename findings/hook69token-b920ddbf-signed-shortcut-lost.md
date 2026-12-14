---
id: hook69token-b920ddbf-signed-shortcut-lost
format: 2
title: HOOK holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  name: Hook69Token
  code: verified
  code_url: https://etherscan.io/address/0xb920ddbf03652943a835b0228dccaf4f020454b0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  file: ../../node_modules/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  file: ../../node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  file: ../../node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  file: ../../node_modules/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the token has a supply of 10,000 HOOK
  for:
  - what
  - whose
- id: symbol
  call: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: symbol()(string)
  is: HOOK
  says: the token's symbol is HOOK
  for:
  - what
- id: pool
  call: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: pool()(address)
  is: '0x000000000004444c5dc75cB358380D2e3dE08A90'
  says: the token has started trading in its pool
  for:
  - notes
- id: owner
  call: '0xb920ddbf03652943a835b0228dccaf4f020454b0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b920ddbf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hook69Token (verified): inherits Solady permit, which calls ecrecover with all gas and requires
    the holder (ERC20.sol lines 448-454); no ERC-1271 selector in any form; approve (line 186) stays direct and
    is not overridden. Ownership renounced, no proxy. Migration notice under PQ-19, INFORMATIONAL (re-rated from
    the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit (ERC20.sol:448,454) requires ecrecover to equal owner; approve (186) direct; Hook69Token overrides neither; no 1626ba7e/0b135d3f/20c13b0b in code."
  claims: "eb1074e40dc55a5aa2831485ece5639abcb81c9ce3fd71abf7fab6d602b85230"
related: []
---

## What happens

The HOOK token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb920ddbf03652943a835b0228dccaf4f020454b0#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xb920ddbf03652943a835b0228dccaf4f020454b0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Hook69Token inherits Solady's ERC20 and does not override permit or approve. permit (solady ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); then it sets the allowance. approve (line 186) sets the caller's own allowance with no signature. Nothing calls the holder's account: no ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e, its shifted form 0b135d3f, nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery is given gas() (line 448), so the higher price does not break it by itself.
- Ruled out: another signed function: the token's own sources (Hook69Token, Hook69ArtLedger) call no recovery; only the inherited permit does.
- Ruled out: an unused address: totalSupply is 10,000 HOOK and pool() is set, so the token is started and in use.
- Ruled out: Permit2: Solady fixes Permit2's allowance at infinity here (not overridden); that path is Permit2's own signature check, not this contract's.
- Ruled out: owner() reads the zero address at the block (ownership renounced); no owner function touches permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
