---
id: contract-2cefc46a-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  name: "BaseV1Pair"
  code: verified
  code_url: https://etherscan.io/address/0x2cefc46a56d1ae8435c8437909f79613eb39d2d0#code
  copies: 2
  family: fe3636332cdfd903badef41224904192
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  fn: name()(string)
  is: VolatileV1 AMM - USDC/MINTS
  says: the token is the liquidity token of a USDC/MINTS pool
  for:
  - what
- id: permit-reverts
  call: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BaseV1: INVALID_SIGNATURE'
  says: permit checks a signature and refuses one that does not recover the named owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  has: 6001600160a01b03811615801590611df55750886001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  call: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 units
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0x2cefc46a56d1ae8435c8437909f79613eb39d2d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply, so no user holds the token
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cefc46a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The USDC/MINTS pool token''s
    permit accepts only an ECDSA signature from the named owner (junk signatures revert with BaseV1: INVALID_SIGNATURE),
    with no ERC-1271 path; approve works directly. Its whole supply of 1,000 sits at the zero address, so nobody
    holds it at the block. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ecrecover and requires the owner (compare, permit-reverts), no 1626ba7e; approve works by direct call; supply 1,000 all at the zero address."
  claims: "94890716d3a1b67344bcd5641d3695121497faec53c7e64c44f801cdb2fad709"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's all-gas recovery bound to the owner argument with its INVALID_SIGNATURE revert, the absent ERC-1271 selector, the direct approve and the zero holdings are all checked"
  claims: "6c14e99a24f70e301de806906c464bd5bd9ce8b5e7b8c16540b00a9572b69afd"
related: []
---

## What happens

This USDC/MINTS pool token takes an approval by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Nobody holds it today: its whole supply of 1,000 units sits at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x2cefc46a56d1ae8435c8437909f79613eb39d2d0#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call; there is no ERC-1271 call.
- [approve](https://etherscan.io/address/0x2cefc46a56d1ae8435c8437909f79613eb39d2d0#code) is a direct call from the holder and takes no signature.
- [totalSupply](https://etherscan.io/address/0x2cefc46a56d1ae8435c8437909f79613eb39d2d0#readContract) is 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

The code was read from bytecode. permit(owner,spender,value,deadline,v,r,s) builds an EIP-712 digest (0x1901 prefix), calls the ecrecover precompile (address 1) with all remaining gas (GAS then STATICCALL at 0x1dad), and requires the result to be non-zero and equal to owner (EQ at 0x1df4), else reverts with 'BaseV1: INVALID_SIGNATURE'; a permit call with a junk signature reverts with that text at the block. On success it writes allowance[owner][spender]. approve(spender,value) sets the caller's allowance with no signature. The pool's totalSupply is 1,000 and the zero address holds all of it (the minimum liquidity locked at the first mint), so no holder exists at the block; mint(address) is callable and reverts 'ILM' only because nothing was deposited, so a new liquidity provider would become a holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: the other address with this family's code (0x6bcbef39c8a0ce72ee4a6f4b3a1d8eb1ce127a26) has a different code hash and its own holders and value; it is not this card.
- Ruled out: a proxy or upgrade path: the scaffold reads the address as not upgradeable and not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
