---
id: contract-b9a7f252-signed-shortcut-lost
format: 2
title: Impulseven swap pair permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; the direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9a7f2527e554377c496aededcc3a489dd981cbb'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9a7f2527e554377c496aededcc3a489dd981cbb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Approve through a direct approve call, not a signed permit, before moving the account to real code.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0xb9a7f2527e554377c496aededcc3a489dd981cbb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ImpulsevenSwapV2: INVALID_SIGNATURE'
  says: a permit with an unexpired deadline and a bad signature is refused as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xb9a7f2527e554377c496aededcc3a489dd981cbb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  is: 'true'
  says: a holder can set an allowance by a direct approve call with no signature
  for:
  - action
  - justification
  - what
- id: pair-token0
  call: '0xb9a7f2527e554377c496aededcc3a489dd981cbb'
  fn: token0()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's first token is WETH
  for:
  - what
  - whose
- id: pair-token1
  call: '0xb9a7f2527e554377c496aededcc3a489dd981cbb'
  fn: token1()(address)
  args: []
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pair's second token is USDT
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9a7f252, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Impulseven swap pair permit stops for holders whose accounts take real code. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-sig shows permit reverts INVALID_SIGNATURE on a bad signature and approve succeeds directly; PQ-19 fits, with no guard on the permit path."
  claims: "195fd1131740ec4a9f9fc36641df151885739c7ed1319cdc49c50cbac55f545c"
related: []
---

## What happens

This liquidity pair lets a holder of its pool token approve a spender with a signed permit. The permit rejects a signature that does not match the owner. A holder whose account takes real code can no longer sign it; approve by direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [Pair code](https://etherscan.io/address/0xb9a7f2527e554377c496aededcc3a489dd981cbb#code) is unverified; a permit call with a bad signature reverts INVALID_SIGNATURE.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair (selectors permit d505accf, approve 095ea7b3, mint, burn, swap). A permit call with an unexpired deadline and a junk signature reverts with INVALID_SIGNATURE, an expired one with EXPIRED, so the signature is checked against the owner named in the call. The same allowance is set by approve with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: not judged from source (none verified); scanner found one recovery site with no constant gas.
- Ruled out: an ERC-1271 path: the invalid-signature revert shows no contract-signer branch was tried (not read from source).
- Ruled out: holdings: the pair holds WETH and USDT as pool reserves, which belong to liquidity providers; no funds path through the permit was examined beyond the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
