---
id: contract-6d74748b-signed-shortcut-lost
format: 2
title: LTR token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d74748b7089409cd7c52dcb2cbcc3b204360296#code
  copies: 13
  family: da99d235569eb00d233b7fc7d8363656
  upgradeable: 'no'
value:
  usd: 38
  basis: held
activity:
  txs_90d: 147
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: onchain
checks:
- id: no-1271
  bytecode: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: approve-ok
  call: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: an account sets its own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  says: a permit signed with the plain key of that owner is accepted
  data: '0xd505accf000000000000000000000000d1be7ca2cb063868fb9b8ad0321350877ee8e106000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0c94720913f3c050cc720c5825aa343bbb59ba0d74ec7a0ed37cfac7a22c6d34371bcde4b1f3857333cc2a068ab041f9afd1432835c750ff95ec1db9177f416e'
  is: 0x
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x0c94720913f3c050cc720c5825aa343bbb59ba0d74ec7a0ed37cfac7a22c6d34'
  - '0x371bcde4b1f3857333cc2a068ab041f9afd1432835c750ff95ec1db9177f416e'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature for another owner is rejected: the recovered address must be the owner'
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  fn: symbol()(string)
  is: LTR
  says: the token's symbol is LTR
  for:
  - what
- id: supply
  call: '0x6d74748b7089409cd7c52dcb2cbcc3b204360296'
  fn: totalSupply()(uint256)
  is: '429785858192'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d74748b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LTR token holders whose accounts take real code lose permit. The LTR token lets a holder approve
    a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code
    can no longer use permit; an EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Uniswap V2 LP permit rejects a non-owner recovery (INVALID_SIGNATURE), accepts the plain key signature; no 1271 selectors; direct approve works; supply live."
  claims: "17b3a3149e883e27ea452f89719adfef7536a13bb13cddad26b8c3a49739fbc5"
related: []
---

## What happens

The LTR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6d74748b7089409cd7c52dcb2cbcc3b204360296#code) accepts an ECDSA signature of a plain account, rejects it for another owner, and the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x6d74748b7089409cd7c52dcb2cbcc3b204360296#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code (unverified, 12,826 bytes) is a Uniswap V2 pair's liquidity token: permit takes (owner, spender, value, deadline, v, r, s), checks the deadline (EXPIRED) and rejects any signature that does not recover to owner (INVALID_SIGNATURE). A permit signed by a fresh key for its own address, with the nonce read at the block, passes in an eth_call; the same signature for another owner reverts. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so an owner with real code is never asked. approve sets the caller's allowance directly. Under EIP-8151 the recovery returns no address for an account with real code, so its signature is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the bytecode.
- Ruled out: an unused copy: totalSupply() is above zero at this address (the dossier's call count for the 90 days before the block is a lead, not cited).
- Ruled out: other signed paths: not checked beyond permit; the code is unverified, so this card rests on eth_call behaviour and selectors.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
