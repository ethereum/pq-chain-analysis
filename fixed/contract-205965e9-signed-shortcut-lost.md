---
id: contract-205965e9-signed-shortcut-lost
format: 2
title: 'Uniswap V2 pair lookalike: holders whose accounts take real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve still works, so nothing
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  code: bytecode
  code_url: https://etherscan.io/address/0x205965e9025a8d3042ed29c53c8a241bde687250#code
  copies: 11
  family: 91aa02261c6c693f2d337ba018ce775b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve with a direct call, not a permit signature, before moving the account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  is: contract
  bytes: 13771
  says: the address runs 13,771 bytes of its own code, not a proxy
  for:
  - evidence-1
- id: name
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the pair calls itself Uniswap V2
  for:
  - what
- id: tok0
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: token0()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: tok1
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: token1()(address)
  args: []
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: res
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '22868279'
  - '1'
  - '1742026187'
  says: reserves are 22,868,279 wei of WETH and 1 unit of USDT
  for:
  - what
- id: supply
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: only the 1,000 minimum liquidity shares exist
  for:
  - what
- id: approve
  selector: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: approve(address,uint256)
  says: approve is a direct call that needs no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x205965e9025a8d3042ed29c53c8a241bde687250'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC'
  - '0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC'
  - '5'
  - '4000000000'
  - '27'
  - '0x936d1f294750137143330493d91ac2e33f3a7b7574bb5e7002e363785c4886ae'
  - '0x61a98ae8b6240ba9c41f586f22ff54a7e4aaacc1d4ac1e56a8df8a0558da378c'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a signature by another address does not pass for this owner
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-205965e9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified, modified Uniswap V2 WETH/USDT pair with dust reserves: permit accepts an ECDSA signature
    only from the named owner (a wrong owner reverts INVALID_SIGNATURE, a throwaway-key permit passes in eth_call),
    direct approve stays open. PQ-19 INFORMATIONAL, was LOW; stays a candidate (bytecode evidence, the delegatecall
    helper not read). Refuter agreed; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit with a wrong owner reverts INVALID_SIGNATURE and approve (0x095ea7b3) is present at the block: a PQ-19 signed shortcut beside a direct call; the card makes no holdings claim beyond dust reserves."
  claims: "6161d154352516bd335a8d48d7650ce17a150d47f3544f8e64d03efcd3eec8c9"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a fresh key's own signature and reverts INVALID_SIGNATURE for another owner by eth_call; approve present; WETH/USDT balances equal the dust reserves"
  claims: "6161d154352516bd335a8d48d7650ce17a150d47f3544f8e64d03efcd3eec8c9"
related: []
---

## What happens

An unverified, modified Uniswap V2 pair of WETH and USDT, with almost no liquidity. Its permit accepts an ECDSA signature only from the named owner. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve stays a direct call.

## Evidence

- [The pair's code](https://etherscan.io/address/0x205965e9025a8d3042ed29c53c8a241bde687250#code) exposes permit and approve; a permit with the wrong owner reverts with INVALID_SIGNATURE.

## Reviewer notes

### Mechanism

Unverified bytecode of a modified Uniswap V2 pair. permit(owner,spender,value,deadline,v,r,s) is in the dispatcher (0xd505accf); one ecrecover-shaped STATICCALL with all gas; a signature from a throwaway key for owner X passes by eth_call at the block, the same signature with another owner reverts UniswapV2: INVALID_SIGNATURE. approve(0x095ea7b3) exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: permit has no code-size branch or isValidSignature selector (no 0x1626ba7e in the code).
- Ruled out: Fixed gas: the recovery call forwards all gas.
- Ruled out: The code has an owner-gated delegatecall helper; not examined here, not part of this issue.
- Ruled out: Not in use: no calls in 90 days in the dossier, reserves are dust.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
