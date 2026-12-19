---
id: bbtitoken-0d3e6b97-signed-shortcut-lost
format: 2
title: BBTI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  name: BBTIToken
  code: verified
  code_url: https://etherscan.io/address/0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb10b19c188d5b83038d74d9832681746f6528344'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  is: contract
  says: the token is deployed at this address
  for:
  - what
- id: supply
  call: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  fn: totalSupply()(uint256)
  is: 23000000000000000023000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: paused
  call: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  fn: isPaused()(bool)
  is: false
  says: transfers are not paused at the block, so allowances can be spent
  for:
  - notes
- id: no-1271
  bytecode: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: symbol
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: BBTI.sol
  line: 59
  has: return "BBTI";
  says: the token's symbol is BBTI
  for:
  - what
- id: no-override
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: BBTI.sol
  line: 114
  has: function transferFrom(address from, address to, uint256 amount) public virtual override returns (bool) {
  says: BBTIToken overrides transfer and transferFrom with its pause and blacklist checks; permit and approve keep
    Solady's code
  for:
  - notes
- id: permit-body
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0d3e6b97, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BBTIToken (Solady ERC20, supply about 23,000 tokens): permit recovers with ecrecover and must
    equal the holder, approve the direct twin; pause and blacklist gate only transfers, and the token is not paused
    at the block. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers with ecrecover and must equal the holder (448-454), approve direct; no ERC-1271 selector; supply read"
  claims: "018d046fd2d3d266bcca5cd9dde2f4f04c468661808fa9e5f3d9f725f824ea09"
related: []
---

## What happens

The BBTI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5#code) recovers the signer with ecrecover and reverts unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0d3e6b974ba393a29296f872917b8cd70c5dd5c5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Solady ERC20.sol, lines 389-469, not overridden in BBTI.sol) checks the deadline (415), reads the holder's nonce (424-427), recovers the signer with all gas forwarded (448) and reverts unless it equals the holder named in the call (454), then bumps the nonce and stores the allowance (459-463). approve (186-209) sets the caller's own allowance. BBTIToken overrides only transfer and transferFrom with its pause and blacklist checks (106-121); permit and approve have no pause, phase or cap, so the signed path is live at the block; isPaused is false there, so allowances can also be spent. Under EIP-8151 the precompile returns nothing for a holder with real code, mload(0) holds the digest and permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all gas (line 448).
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature code in the source, and neither selector is in the bytecode.
- Ruled out: another signed function: permit is the only recovery in BBTI.sol and its two Solady imports.
- Ruled out: an unused address: the token has code and a supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
