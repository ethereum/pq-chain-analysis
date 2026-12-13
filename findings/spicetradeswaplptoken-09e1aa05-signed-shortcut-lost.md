---
id: spicetradeswaplptoken-09e1aa05-signed-shortcut-lost
format: 2
title: Spice Trade pair LPs whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when an LP moves its account to real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09e1aa056712de237468239314723bbcae548e20'
  name: SpiceTradeSwapLPToken
  code: bytecode
  code_url: https://etherscan.io/address/0x09e1aa056712de237468239314723bbcae548e20#code
  copies: 3
  family: 0f30b400ce72ac7189da51bf3188d9df
  upgradeable: 'no'
value:
  usd: 96
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell LPs that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: name
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: name()(string)
  is: Spice Trade Swap LP Token
  says: the pair's name, read at the block
  for:
  - name
  - what
- id: supply
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: totalSupply()(uint256)
  is: 1000000000499999
  says: the LP token has supply, so the pair is in use
  for:
  - what
  - whose
- id: token1
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: token1()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the paired token is USDC
  for:
  - notes
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e1aa056712de237468239314723bbcae548e20'
  is: 95873594
  says: the pair holds 95.87 USDC (95,873,594 raw units), the LPs' deposit
  for:
  - whose
- id: permit-fn
  selector: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x09e1aa056712de237468239314723bbcae548e20'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x09e1aa056712de237468239314723bbcae548e20'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: permit-ec-gas
  bytecode: '0x09e1aa056712de237468239314723bbcae548e20'
  has: 81900390910190855afa
  says: permit recovers with a staticcall to the precompile given all remaining gas
  for:
  - evidence-1
  - what
- id: permit-match
  bytecode: '0x09e1aa056712de237468239314723bbcae548e20'
  has: 6001600160a01b0381161580159061171d5750886001600160a01b0316816001600160a01b0316145b61176e
  says: permit requires the recovered address to be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0x09e1aa056712de237468239314723bbcae548e20'
  has: 5b6000610bb3338484611d0f56
  says: approve sets the caller's own allowance through the shared setter
  for:
  - evidence-3
- id: permit-ok
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  data: '0xd505accf000000000000000000000000a592c29d6207391ef695984b51bc785c716cff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000001b7b7021e00858a1094eaa0d8756e33f9166cd37af80f79395b212297e5b8518926951f8ae58350c528c299afcb606b6ee156e17c7d5b616d3a6ad2e5bbb39aa24'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a correct signature for a keyless owner passes from an unrelated sender
  for:
  - notes
- id: permit-bad
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  data: '0xd505accf000000000000000000000000a592c29d6207391ef695984b51bc785c716cff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000001cf25bf765ca72095bd3dd45cb63ba6a8b8c891edb040c4825f28f24bc34bfac247ebfa37646d10cb86186b5ef14b491daa6b0e762bf7712ab27564fb053d14141'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same call signed by another key reverts: the recovered address must be the owner'
  for:
  - evidence-1
- id: approve-direct
  call: '0x09e1aa056712de237468239314723bbcae548e20'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve from an unrelated caller succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09e1aa05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A SpiceTrade-style swap pair token with a signed permit beside direct approve: the permit recovers
    with the precompile and compares the recovered address with the owner named in the call, with no ERC-1271 path
    and no fixed gas, so an LP whose account takes real code loses only the gasless approval; the direct approve
    passes CALLER to the shared setter and keeps working, so nothing is locked (INFORMATIONAL, impact liveness —
    the row''s LOW was the wrong rubric). Both agents executed the paths at the block: a valid-key permit succeeds
    from an unrelated sender, a wrong key reverts UniswapV2: INVALID_SIGNATURE. Row data checked out: 95,873,594
    raw units of USDC (95.87, about 96 dollars, users'' funds), supply 1,000,000,004,999,999, 13 calls in 90 days
    per the study''s table (unre-runnable without traces, no card claim rests on it). The code is unverified, so
    code claims rest on bytecode checks with the executed simulations as the second check. Two other addresses run
    this same code (the study''s family table, not re-run here) — under the copies rule they get nothing; listed
    for the lead. The refuter agreed after disassembling all 8,787 bytes and re-running the executed checks; no
    objections.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-run at the block pass: the executed permit passes for a keyless owner from an unrelated sender, a wrong key reverts INVALID_SIGNATURE, both ERC-1271 selectors are absent, and a direct approve from an unrelated caller succeeds."
  claims: "7ff65eda9786c88d33b92ebdc3456a844bd234d26172b7b240d425a6fc31d84f"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: with the usdc-bal amount corrected to 95.87 USDC (95,873,594 raw units), every check re-ran ok at the block: the executed permit passes for a keyless owner and reverts for a wrong key, both ERC-1271 selectors are absent in literal and shifted form, and the direct approve succeeds."
  claims: "5550650fa01656cd085fde317101e9f6cf8c8e7a48722b9713c247f1c5e3d905"
related: []
---

## What happens

The pair lets an LP approve a spender of its LP tokens with an ECDSA signature or with a direct approve call. An LP whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nothing is locked: the direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x09e1aa056712de237468239314723bbcae548e20#code) recovers with the precompile and reverts unless the result is the owner named in the call; a wrong key reverts.
- [The code](https://etherscan.io/address/0x09e1aa056712de237468239314723bbcae548e20#code) holds no ERC-1271 selector, so it never asks an account with code to vouch for its holder.
- [approve](https://etherscan.io/address/0x09e1aa056712de237468239314723bbcae548e20#code) sets the allowance of the caller and takes no signature; called from an unrelated address it succeeds.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, code at 0x1582) checks the deadline against block time, builds the EIP-712 digest from the stored DOMAIN_SEPARATOR and the standard PERMIT_TYPEHASH, reads nonces[owner], and recovers with a STATICCALL to the ecrecover precompile that passes all remaining gas. It requires the recovered address to be non-zero and equal to the owner named in the call, else it reverts UniswapV2: INVALID_SIGNATURE; then it sets the allowance, emits Approval and increments the nonce. approve passes the caller to the same allowance setter. No code path asks the holder's account: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the precompile is the only signature recovery in it. Under EIP-8151 ecrecover answers nothing for an account with real code, so permit refuses every such LP; a delegated account (indicator code, not real code) still recovers. Executed at the pinned block: a correct signature for a keyless owner passes from an unrelated sender, the same call signed by another key reverts with INVALID_SIGNATURE, and approve from an unrelated caller returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and its only precompile call is ecrecover.
- Ruled out: a stored-signer or caller comparison: a permit signed by a fresh key for a keyless owner succeeds from another sender, and the same owner named in a call signed by a different key reverts, so the recovered address is compared with the owner named in the call.
- Ruled out: a second signed path left out of this card: the runtime code recovers a signature once, in permit.
- Ruled out: a fixed gas limit on the recovery: the staticcall passes all remaining gas, so a gas-budget change cannot break permit by itself.
- Ruled out: an unused copy: the token has supply, the pair holds USDC, and 13 transactions in 90 days end at the study's last block; two more addresses run the same code, this one is the row's address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: a second reading corrected the usdc-bal amount: the pair holds 95.87 USDC (95,873,594 raw units at 6
  decimals), not 95,873,594 USDC.
