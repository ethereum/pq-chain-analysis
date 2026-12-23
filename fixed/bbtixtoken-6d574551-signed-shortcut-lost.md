---
id: bbtixtoken-6d574551-signed-shortcut-lost
format: 2
title: BBTIX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d574551029398651614f70995510c790d98ad2f'
  name: BBTIXToken
  code: verified
  code_url: https://etherscan.io/address/0x6d574551029398651614f70995510c790d98ad2f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x6d574551029398651614f70995510c790d98ad2f'
  is: contract
  says: the address holds contract code at the block
  bytes: 3360
  for:
  - notes
- id: permit-fn
  selector: '0x6d574551029398651614f70995510c790d98ad2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6d574551029398651614f70995510c790d98ad2f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6d574551029398651614f70995510c790d98ad2f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d574551029398651614f70995510c790d98ad2f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token
  source: '0x6d574551029398651614f70995510c790d98ad2f'
  file: BBTI.sol
  line: 19
  has: contract BBTIXToken is ERC20 {
  says: the contract is Solady's ERC20 with only metadata overridden
  for:
  - notes
- id: permit-body
  source: '0x6d574551029398651614f70995510c790d98ad2f'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x6d574551029398651614f70995510c790d98ad2f'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x6d574551029398651614f70995510c790d98ad2f'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-body
  source: '0x6d574551029398651614f70995510c790d98ad2f'
  file: https://github.com/Vectorized/solady/blob/main/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: symbol
  call: '0x6d574551029398651614f70995510c790d98ad2f'
  fn: symbol()(string)
  is: BBTIX
  says: the token's symbol is BBTIX
  for:
  - what
- id: supply
  call: '0x6d574551029398651614f70995510c790d98ad2f'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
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
- who: r-6d574551, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. BBTIX (verified Solady ERC20): supply held. Refuter agreed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:448,454) needs ecrecover to equal owner, no 1271 path in code; approve (ERC20.sol:186) stays as the direct act; no other card for this address"
  claims: "00b04151e68bc8c3c8ad0b0b53b3045bb27d863ad7f790579243109edbbaaaab"
related: []
---

## What happens

The BBTIX token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6d574551029398651614f70995510c790d98ad2f#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6d574551029398651614f70995510c790d98ad2f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

BBTIXToken (BBTI.sol, lines 19-55) inherits Solady's ERC20 and overrides only name, symbol and decimals; the constructor mints the whole supply once. permit (ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner argument (line 454); only then does it bump the nonce and set the allowance. When the precompile returns nothing, the code compares the owner with the digest left at memory 0, which fails, so the call reverts. approve (line 186) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits revert; a delegated account still recovers. The precompile gets gas(), not a fixed amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the verified source is a plain token with no delegatecall or upgrade function (BBTI.sol, lines 19-55), and the code at the block is 3,360 bytes of contract code.
- Ruled out: an ERC-1271 path for holders with code: permit has no such branch (ERC20.sol, lines 389-469) and neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448).
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.
- Ruled out: Permit2: _givePermit2InfiniteAllowance returns true (ERC20.sol, lines 667-668), so allowance(owner, Permit2) is the maximum (lines 171-172); signed Permit2 transfers are checked by Permit2, not by this contract, and are not judged here.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000,000,000,000,000,000,000,000 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
