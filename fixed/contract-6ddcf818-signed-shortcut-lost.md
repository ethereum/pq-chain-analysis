---
id: contract-6ddcf818-signed-shortcut-lost
format: 2
title: RARESwap-LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ddcf818d4d47a450b483678bfed01c37abb904a#code
  copies: 3
  family: 9e692a93d9710875936bb26565375254
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the standard EIP-2612 permit digest
  for:
  - what
- id: recover
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 5afa1580156115fd573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116335750886001600160a01b0316816001600160a01b0316145b61168457
  says: permit calls ecrecover with all the gas and continues only if the result is non-zero and equals the owner
    argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 52415245537761703a20494e56414c49445f5349474e4154555245
  says: 'a failed match reverts with RARESwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 5b60006106ff33848461200556
  says: approve passes the caller as owner to the internal _approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: name()(string)
  is: RARESwap-LP
  says: the liquidity token is named RARESwap-LP
  for:
  - what
- id: factory
  call: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: factory()(address)
  is: '0x9DEEB73E971127B2634D7633182004380774451f'
  says: the pair was initialized by its factory
  for:
  - notes
- id: supply
  call: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: totalSupply()(uint256)
  is: '39281999171160573'
  says: the liquidity token supply at the block
  for:
  - notes
- id: zero
  call: '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only the 1,000 minimum liquidity sits at address zero
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ddcf818d4d47a450b483678bfed01c37abb904a'
  is: '1957781631141170'
  says: the pair holds 0.00196 WETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for a recovered account with real code, and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ddcf818, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RARESwap-LP pair (unverified): permit accepts only an ECDSA signature recovering the owner, no
    ERC-1271; approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode; reserves last
    updated July 2025. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit requires ecrecover == owner (no 1271) and approve calls _approve(CALLER,...) at 0x06f2; name, factory, token0 FND, token1 WETH, supply and holdings match on the node"
  claims: "f13b0f3869b598d1f5393e4e00feeb2a8171542f96fb908b31069ca40687ac93"
related: []
---

## What happens

This RARESwap-LP pair token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- In the [code](https://etherscan.io/address/0x6ddcf818d4d47a450b483678bfed01c37abb904a#code), permit reverts unless ecrecover returns the named owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode at block 26,438,999. permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from the standard Uniswap V2 permit typehash, the domain separator and the owner's nonce, and calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x15eb). It then requires a non-zero result equal to the owner argument (0x160b-0x1637), else reverts with 'RARESwap: INVALID_SIGNATURE', and on success calls the internal _approve (0x2005), which writes allowance[owner][spender] and emits Approval. approve (0x06f2) calls the same _approve with CALLER as owner, so a holder with real code keeps the direct path. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. The pair is initialized: factory 0x9DEE…451f, token0 0x7711…01Fa (FND), token1 WETH, it holds 0.00196 WETH, and its liquidity token supply is 39,281,999,171,160,573 base units of which 1,000 sit at address zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the code.
- Ruled out: another recovery: the scanner counts one ecrecover call in the code, the one in permit; the other static calls go to the factory, the router and the tokens.
- Ruled out: a router restriction on permit or approve: the 'only router accessible' checks sit in other functions; permit's only guard before the digest is its deadline, and approve passes CALLER straight to _approve.
- Ruled out: breaking by itself: ecrecover is called with all remaining gas, not a fixed amount, and the dossier lists no replay.
- Ruled out: an unused address: the pair is initialized by its factory and has a liquidity token supply above the 1,000 locked at address zero.
- Ruled out: the two other addresses that run this code: their state differs and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
