---
id: boredstrategy-1e690b64-signed-shortcut-lost
format: 2
title: BoredStrategy token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0x1e690b64b4c3a6ec1cc78999412b83dbe5620518#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell BoredStrategy holders whose accounts will take real code to set allowances with approve; permit stops
  working for them.
evidence_level: source
checks:
- id: permit
  source: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  file: BoredStrategy.sol
  lines:
  - 3049
  - 3062
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless ecrecover returns the owner named in the call, then stores that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  file: BoredStrategy.sol
  line: 3049
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  file: BoredStrategy.sol
  lines:
  - 2795
  - 2811
  has: mstore(0x00, caller())
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist
  for:
  - evidence-3
  - what
  - whose
- id: self-balance
  call: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  is: '1000000000000000000000000000'
  says: the contract itself holds the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  fn: owner()(address)
  is: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  says: the owner is this account
  for:
  - what
- id: owner-delegated
  nonce: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: 380
  says: the owner has sent 380 transactions, so it is live
  for:
  - what
- id: load
  source: '0x1e690b64b4c3a6ec1cc78999412b83dbe5620518'
  file: BoredStrategy.sol
  lines:
  - 3685
  - 3689
  has: function loadLiquidity(address _hook) external payable onlyOwner {
  says: the owner alone loads the pool liquidity from the contract's tokens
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
- who: r-1e690b64, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BoredStrategy. permit takes only the holder''s ECDSA signature; approve sets the same allowance.
    PQ-19, INFORMATIONAL. The contract still holds its whole supply and its owner is live, so the token is not started
    yet rather than out of use. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered signer to be the holder, no ERC-1271 for holders; approve sets the same allowance; supply held by the contract, owner live."
  claims: "2e416085f697a1433d3213b6bae8c3fa6ac99b46ff655ef6d4fa706515558a35"
related: []
---

## What happens

BoredStrategy sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. The contract still holds its whole supply; its owner can load liquidity.

## Evidence

- [permit](https://etherscan.io/address/0x1e690b64b4c3a6ec1cc78999412b83dbe5620518#code) sets the allowance only when ecrecover returns the holder named in the call.
- [approve](https://etherscan.io/address/0x1e690b64b4c3a6ec1cc78999412b83dbe5620518#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x1e690b64b4c3a6ec1cc78999412b83dbe5620518#readContract) holds its whole supply of 1,000,000,000 tokens itself.

## Reviewer notes

### Mechanism

BoredStrategy inherits Solady's ERC20 and does not override permit or approve. permit (lines 2990-3068) checks the deadline, hashes the EIP-712 permit with the holder's nonce, calls the ecrecover precompile with all remaining gas (line 3049) and reverts with InvalidPermit unless the returned address equals the owner argument (line 3055), then sets that owner's allowance. approve (lines 2795-2815) sets the caller's own allowance with no signature. The constructor mints the whole supply to the contract itself (line 3664); tokens leave it when the owner calls loadLiquidity (line 3685) to seed a Uniswap v4 pool, or through owner-only rescue functions. At block 26,438,999 totalSupply and the contract's own balance are both 1,000,000,000 tokens, so no other account holds any; loadingLiquidity is false and saleNonce is 0. The owner is an account with an EIP-7702 delegation and nonce 380, so it is live and can still load liquidity; hookAddress is set to a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders: the contract's isValidSignature is its own answer for Seaport listings it makes (it ignores the signature and reads stored order policies); permit never asks a holder through ERC-1271.
- Ruled out: a second signed path: the ECDSA library in the source is never called; the only recovery is permit's ecrecover.
- Ruled out: a failure with nobody migrating: permit calls ecrecover with all remaining gas, no fixed gas amount.
- Ruled out: unused implementation: not a proxy; the constructor minted the supply to this address and its owner is live, though no tokens have left it yet.
- Ruled out: path closed for good: no; the owner is live (nonce 380) and loadLiquidity is owner-only, so holders can appear.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
