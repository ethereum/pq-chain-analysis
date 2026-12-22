---
id: contract-073dd1d8-signed-shortcut-lost
format: 2
title: aUSD-aMANA pool holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  code: bytecode
  code_url: https://etherscan.io/address/0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293#code
  copies: 24
  family: b0e35ba14b91f9c4a2d8888a5da64fa6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve from your own account instead of a signed permit once your account runs real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: name()(string)
  is: Uniswap V2
  says: the pool token is named Uniswap V2
  for:
  - what
- id: token0
  call: '0x13b9fbd6d642db0c9f54f58b21abca7e8cac48de'
  fn: symbol()(string)
  is: aUSD
  says: token0 of the pool is aUSD
  for:
  - what
- id: token1
  call: '0x6fce4a401b6b80ace52baaefe4421bd188e76f6f'
  fn: symbol()(string)
  is: aMANA
  says: token1 of the pool is aMANA
  for:
  - what
- id: pair-token0
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: token0()(address)
  is: '0x13b9fbd6d642db0c9f54f58b21abca7e8cac48de'
  says: the pool's token0 is the aUSD token
  for:
  - what
- id: pair-token1
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: token1()(address)
  is: '0x6fce4a401b6b80ace52baaefe4421bd188e76f6f'
  says: the pool's token1 is the aMANA token
  for:
  - what
- id: permit
  selector: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the EIP-2612 Permit(owner,spender,value,nonce,deadline) struct
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE that permit gives when the recovered address
    is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: approve(address,uint256)
  says: the code has approve, the direct call for the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserves
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 9475841
  - 1940000000000000000
  - 1595631158
  says: the pool holds reserves for its share holders, last updated at 1595631158 (2020-07-24)
  for:
  - what
  - whose
- id: supply
  call: '0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293'
  fn: totalSupply()(uint256)
  is: 1940000000000000000
  says: pool shares are outstanding
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-073dd1d8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style aUSD-aMANA pool (bytecode): share permit is ecrecover against the
    owner with no ERC-1271; approve is direct. PQ-19 notice, INFORMATIONAL (was LOW); candidate on bytecode; reserves
    unchanged since 2020-07-24. Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit uses the Uniswap V2 typehash and INVALID_SIGNATURE, approve is direct; checks pass, no other card for this address"
  claims: "0fd93b98821565ffd3bf0eb9531d0e7393d5e25a3ec07af41743acc39406dd40"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit selector, Uniswap V2 typehash and INVALID_SIGNATURE text in the code, approve present; reserves 0.0948 aUSD (8 dp) and 1.94 aMANA (18 dp), unpriced"
  claims: "0fd93b98821565ffd3bf0eb9531d0e7393d5e25a3ec07af41743acc39406dd40"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit 0xd505accf beside approve 0x095ea7b3; no 1626ba7e or 20c13b0b anywhere in the 16,099-byte code; a wrong signature reverts UniswapV2: INVALID_SIGNATURE; reserves last set 2020-07-24"
  claims: "0fd93b98821565ffd3bf0eb9531d0e7393d5e25a3ec07af41743acc39406dd40"
related: []
---

## What happens

This Uniswap V2 style aUSD-aMANA pool lets a holder approve a spender of its shares with an ECDSA signature (permit) or by calling approve. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Its reserves last changed in July 2020.

## Evidence

- The [contract code](https://etherscan.io/address/0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293#code) (unverified) has permit with the Uniswap V2 typehash and rejects a mismatch with "UniswapV2: INVALID_SIGNATURE".
- The same [contract code](https://etherscan.io/address/0x073dd1d8e25e630fa7f1c51b69e9bdac3c210293#code) has approve, which a holder calls directly without a signature.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 pair (name "Uniswap V2", symbol UNI-V2, factory 0x59e906f9c25d97295a0b9433ceaea9e5dae61bcf, not Uniswap's own). permit (selector 0xd505accf) builds the EIP-712 digest with the standard Uniswap V2 PERMIT_TYPEHASH, recovers the signer with ecrecover and reverts with "UniswapV2: INVALID_SIGNATURE" unless the recovered address is non-zero and equals the owner named in the call, then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: a fixed gas amount: the only call without an EXTCODESIZE guard (the recovery) passes GAS to STATICCALL, so all remaining gas is forwarded.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address only, as in Uniswap V2.
- Ruled out: funds locked: approve and transfer need no signature, so a holder with code keeps every direct path.
- Ruled out: the 23 other addresses with this code are separate pools and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
