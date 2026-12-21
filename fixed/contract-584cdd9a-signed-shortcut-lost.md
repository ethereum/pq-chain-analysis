---
id: contract-584cdd9a-signed-shortcut-lost
format: 2
title: ECLP-WETH-USDC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  code: bytecode
  code_url: https://etherscan.io/address/0x584cdd9aa2a6adca94cb561c03948569551b0f0d#code
  copies: 7
  family: ea5570817ea616d59f7a71acde5a3c83
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3130
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: name()(string)
  is: Gyroscope ECLP WETH/USDC
  says: the token's name is Gyroscope ECLP WETH/USDC
  for:
  - what
- id: permit-fn
  selector: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: BAL#504
  says: permit with a signature that does not recover to the holder reverts with Balancer's INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: the supply is 1,000,000 base units
  for:
  - what
- id: zero-bal
  call: '0x584cdd9aa2a6adca94cb561c03948569551b0f0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: the whole supply is the minimum locked at address zero
  for:
  - what
- id: pool-tokens
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPoolTokens(bytes32)(address[],uint256[],uint256)
  args:
  - '0x584cdd9aa2a6adca94cb561c03948569551b0f0d0002000000000000000007c7'
  is:
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - - 1
    - 430459769
  - 26090336
  says: the vault holds 1 base unit of USDC and 430,459,769 wei of WETH for this pool
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-584cdd9a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Gyroscope ECLP WETH/USDC pool token on Balancer V2: permit works only through ecrecover
    (BAL#504 on a wrong signer, no ERC-1271 selector); approve stays open and the pool can no longer be paused.
    A PQ-19 migration notice, INFORMATIONAL (was LOW); a candidate on bytecode evidence. The refuter agreed; no
    corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and approve selectors present, no 1626ba7e/20c13b0b in code, bad signature reverts BAL#504, supply 1,000,000 at address zero and vault dust all re-read ok at the block"
  claims: "13400ac04a7c35acb0b621a63c5ca993d4e46938762ffdc19d4b4adb41c88866"
related: []
---

## What happens

The Gyroscope ECLP WETH/USDC pool token lets a holder approve a spender with a signed permit or a direct approve call. Today only the locked minimum supply exists and the pool keeps dust. A holder whose account takes real code could not use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x584cdd9aa2a6adca94cb561c03948569551b0f0d#code) has permit, refuses a wrong signature as invalid, and has no ERC-1271 selector to ask a holder's account.
- The [code](https://etherscan.io/address/0x584cdd9aa2a6adca94cb561c03948569551b0f0d#code) has a direct approve, which sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code of a Balancer V2 two-token Gyroscope ECLP pool (vault 0xBA12...2C8, pool id ending 07c7). Its permit selector is present; a call with a made-up signature reverts BAL#504, Balancer's INVALID_SIGNATURE, which in Balancer's ERC20Permit follows an ecrecover whose result must equal the owner. The scanner counts one ecrecover in the code. Neither ERC-1271 selector is in the code, so a holder's account is never asked. approve and the nonces getter are present. Under EIP-8151 the recovery returns nothing for an account with real code, so permit refuses it; a delegated account still recovers. At the block, totalSupply is 1,000,000 base units, all held by address zero (Balancer's locked minimum), and the vault holds 1 base unit of USDC and 430,459,769 wei of WETH for the pool: nobody holds a share today, but the pool is not paused and anyone can join.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a pause closing the pool: getPausedState returns false; the pause window ended at timestamp 1789560239 (2026-09-16), so it cannot be paused again.
- Ruled out: a join cap: capParams returns capEnabled false.
- Ruled out: a rated finding: no replay of this code is listed, and nothing here fixes a gas amount or rechecks a signature someone else holds.

### Questions

- The code is not verified: does Gyroscope publish the source of this pool version, so that the permit lines can be cited?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
