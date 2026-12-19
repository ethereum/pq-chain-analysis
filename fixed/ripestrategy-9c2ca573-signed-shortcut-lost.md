---
id: ripestrategy-9c2ca573-signed-shortcut-lost
format: 2
title: LESS holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose only permit; a direct approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c2ca573009f181eac634c4d6e44a0977c24f335'
  name: RipeStrategy
  project: tokenworks
  code: verified
  code_url: https://etherscan.io/address/0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8#code
  proxy_of: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x019817ad02a31b990433542097be29d97613e8cb'
value:
  usd: 539
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x9c2ca573009f181eac634c4d6e44a0977c24f335'
  fn: name()(string)
  is: LESS
  says: the proxy is initialized as the LESS token
  for:
  - what
- id: supply
  call: '0x9c2ca573009f181eac634c4d6e44a0977c24f335'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply is minted at this address
  for:
  - notes
- id: team
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: src/strategies/custom/RipeStrategy.sol
  line: 9
  has: /// @author TokenWorks (https://token.works/)
  says: the verified source names TokenWorks as its author
  for:
  - project
- id: owner-live
  nonce: '0x019817ad02a31b990433542097be29d97613e8cb'
  min: 1700
  says: the owner, who can upgrade the implementation, is an account that sends transactions
  for:
  - notes
- id: eth-to-twap
  call: '0x9c2ca573009f181eac634c4d6e44a0977c24f335'
  fn: ethToTwap()(uint256)
  is: '298815821442344216'
  says: the whole 0.2988 ETH held is earmarked for buy-and-burn
  for:
  - whose
- id: fees-to-twap
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: src/strategies/RecursiveStrategy.sol
  line: 119
  has: ethToTwap += currentFees;
  says: trading fees from the hook move into the buy-and-burn pool
  for:
  - whose
- id: burn-dead
  source: '0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8'
  file: src/strategies/BaseStrategy.sol
  line: 386
  has: DEAD_ADDRESS,
  says: the pool's ETH buys LESS sent to the dead address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9c2ca573, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says ''whose funds not established'' on a confirmed card; the 0.30 ETH held is
    the protocol''s buy-and-burn fee pool (all in ethToTwap, spent only to buy and burn LESS), so whose should be
    operator. (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LESS token proxy (RipeStrategy, implementation 0x7212eda1): permit is ECDSA-only with no ERC-1271;
    approve stays direct and a 7702 delegation keeps permit working. PQ-19, INFORMATIONAL (re-rated from LOW). Team
    from the source''s @author line (TokenWorks). Refuter''s objection resolved: the 0.30 ETH held is the protocol''s
    buy-and-burn pool of hook trading fees, so whose is operator, backed by the refuter''s eth-to-twap, fees-to-twap
    and burn-dead checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers with ecrecover and reverts unless it equals owner (ERC20.sol:448-456), no ERC-1271; approve (line 186) needs no signature and the strategy overrides neither"
  claims: "bf4a20cbe3792e715932536242fae9ccdb9bb05c2986aee7a05f5ad8d5e02917"
related: []
---

## What happens

LESS is a token whose holders can approve a spender with an ECDSA-signed permit or by calling approve themselves. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x7212eda151e8ee9f78a63e3c617e115bf66c5ff8#code) recovers the signer with ecrecover and reverts unless it equals the holder; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy at 0x9c2c…f335 runs RipeStrategy (implementation 0x7212…5ff8), a Solady ERC20. permit (ERC20.sol lines 389-468) builds the EIP-2612 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); when the precompile returns nothing, the comparison is against the digest and fails. There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code gets no address back, so its permit reverts. approve (line 186) sets the caller's allowance with no signature, so the same act stays open by a direct call. The proxy is initialized and in use: name() returns LESS and totalSupply() is 1e27 at the block. The owner, an account with 1,715 transactions and no code, can upgrade the implementation (_authorizeUpgrade, BaseStrategy lines 207-216).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the token's ERC20 code has no isValidSignature call.
- Ruled out: an unused implementation: this proxy is initialized (name() LESS, totalSupply() 1e27 at the block) and is the address users call.
- Ruled out: a breakage with nobody migrating: permit forwards all gas to the precompile, so the higher recovery price does not make it fail.
- Ruled out: the Permit2 allowance fixed at infinity (ERC20.sol line 667) is no signature check of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
