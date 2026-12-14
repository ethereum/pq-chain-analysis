---
id: contract-181500ac-signed-shortcut-lost
format: 2
title: HiFi LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  code: bytecode
  code_url: https://etherscan.io/address/0x181500ac5e12b9c849ddf6c16bad21830edd743b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: match
  bytecode: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  has: 855afa1580156116d0573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117065750886001600160a01b0316816001600160a01b0316145b
  says: permit calls the recovery precompile with all gas and requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'HiFiswap: INVALID_SIGNATURE'
  says: a permit whose signature does not recover to the holder reverts
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve by the holder succeeds without a signature
  for:
  - action
  - justification
  - what
- id: symbol
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: symbol()(string)
  is: HiFi
  says: the token's symbol is HiFi
  for:
  - what
- id: token0
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the pool's first token is DAI
  for:
  - what
  - whose
- id: token1
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
  - whose
- id: supply
  call: '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  fn: totalSupply()(uint256)
  is: '124958985351051436'
  says: 'the pool token has a supply held by liquidity providers: it is in use here'
  for:
  - what
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  is: '5296800370366436468'
  says: the pool holds DAI, its liquidity providers' reserves
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x181500ac5e12b9c849ddf6c16bad21830edd743b'
  is: '2991597819625865'
  says: the pool holds WETH, its liquidity providers' reserves
  for:
  - whose
- id: permit-tx
  tx: '0xcf23f65b9f2cefa9973c79e23bc6123ad69f11d75db826c3e89fe070666a5017'
  to: '0x1C647daff14C9a8035a7716A6Ae0E84914608e97'
  ok: true
  says: a removeLiquidityETHWithPermit call for DAI, signed by its sender, succeeded
  for:
  - evidence-2
- id: router-factory
  call: '0x1c647daff14c9a8035a7716a6ae0e84914608e97'
  fn: factory()(address)
  is: '0x1ffbE925F22fCA796aDF2a63313b8b70b5b1a7f4'
  says: the router uses this pool's factory
  for:
  - evidence-2
- id: pair
  call: '0x1ffbe925f22fca796adf2a63313b8b70b5b1a7f4'
  fn: getPair(address,address)(address)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x181500ac5E12B9C849ddf6c16Bad21830Edd743B'
  says: the factory's DAI/WETH pool is this address, so the router's DAI permit went to it
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-181500ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style HiFiSwap DAI/WETH pair holding about $11 of LPs'' reserves; read
    from bytecode, so the card stays a candidate. permit forwards all gas to the recovery and requires a non-zero
    result equal to the owner (HiFiswap: INVALID_SIGNATURE); no ERC-1271 path; approve stays open. A signed shortcut
    only: PQ-19, re-rated LOW to INFORMATIONAL. Fix: holders moving to real code approve directly. Author and refuter
    agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner with no ERC-1271 (match, no-1271 checks); approve works directly; tx input is removeLiquidityETHWithPermit with an Approval from this pair"
  claims: "5df7ae2eb0ae8535a577650251b9d4c1769e58418c65a46ab046ef305be229a4"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered==owner with all gas (match, bad-sig) and no ERC-1271 selector, approve works unsigned, the router permit tx and factory pairing re-read ok"
  claims: "5df7ae2eb0ae8535a577650251b9d4c1769e58418c65a46ab046ef305be229a4"
related: []
---

## What happens

This HiFi pool token for DAI and WETH lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x181500ac5e12b9c849ddf6c16bad21830edd743b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [A router call](https://etherscan.io/tx/0xcf23f65b9f2cefa9973c79e23bc6123ad69f11d75db826c3e89fe070666a5017) removed liquidity from this pool with a holder's signed permit.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair clone (token name HiFiSwap, symbol HiFi, DAI/WETH). permit (selector d505accf) checks the deadline, builds the EIP-712 digest with the standard permit typehash and the holder's nonce, calls the recovery precompile with all remaining gas (GAS STATICCALL), then requires the result to be non-zero and equal to the owner argument, else reverts 'HiFiswap: INVALID_SIGNATURE'; on a match it sets the allowance. approve (095ea7b3) sets the caller's own allowance without a signature. Neither ERC-1271 selector is in the code, so a holder whose account has real code gets no recovered address under EIP-8151 and its permits revert; a 7702-delegated account still recovers. Gas is forwarded in full, so no fixed gas amount breaks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the call uses GAS STATICCALL, forwarding all remaining gas.
- Ruled out: an unused address: totalSupply is 124,958,985,351,051,436 and the factory's getPair(DAI, WETH) returns this address; the reserves were last updated 2026-11-16.
- Ruled out: a proxy or another implementation: the tool reads no proxy, and the bytecode itself holds the permit logic.
- Ruled out: a replay showing a break under EIP-8151 alone: the dossier lists none, and recovery happens only for the holder's own signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
