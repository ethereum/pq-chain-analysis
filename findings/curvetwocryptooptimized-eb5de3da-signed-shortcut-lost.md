---
id: curvetwocryptooptimized-eb5de3da-signed-shortcut-lost
format: 2
title: USDCMAPU holders whose accounts take real code lose permit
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
  address: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xeb5de3da3f9605652cd4ea9496d1d8480957c7da#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - notes
- id: permit-body
  source: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP token supply at this address is 0 at the block
  for:
  - notes
- id: symbol
  call: '0xeb5de3da3f9605652cd4ea9496d1d8480957c7da'
  fn: symbol()(string)
  is: USDCMAPU
  says: the token's symbol is USDCMAPU
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-eb5de3da-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: Curve two-crypto pool USDCMAPU (USDC/MAPI), deployed by the Curve factory''s deploy_pool
    on 2025-07-08 for use at its own address: permit (vy 1366) recovers the holder with ecrecover (1406) and approve
    (1352) sets the caller''s allowance, so a holder whose account takes real code loses only permit. No ERC-1271
    selector. LP supply and recorded balances are 0 and it holds no USDC: no liquidity yet. The first draft left
    that as an open question and the refuter was unsure about use; the reader resolved it: a factory pool is used
    at its own address, not an implementation, and an idle address is filed like any other, so the question was
    dropped and a fresh refuter agreed. INFORMATIONAL PQ-19 notice, not LOW.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder with ecrecover at CurveTwocryptoOptimized.vy 1406, approve at 1352 is the direct twin, no ERC-1271 selector; a factory-deployed pool used at its own address"
  claims: "23004c8191f3844c33cbee52bc8957e01cc65033d00608926773c625b003097d"
related: []
---

## What happens

The USDCMAPU token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeb5de3da3f9605652cd4ea9496d1d8480957c7da#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xeb5de3da3f9605652cd4ea9496d1d8480957c7da#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) builds its digest and recovers the signer on line 1406; the recovered address must equal the holder (line 1406) before the allowance is set. approve (CurveTwocryptoOptimized.vy, line 1352) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit.
- Ruled out: an unused copy: this address is a pool the Curve two-crypto factory deployed for use at its own address (deploy_pool, 2025-07-08); it holds no liquidity yet (totalSupply 0), and an idle address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
