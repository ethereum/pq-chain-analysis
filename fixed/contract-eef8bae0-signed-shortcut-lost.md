---
id: contract-eef8bae0-signed-shortcut-lost
format: 2
title: DUBY LP holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit fails only for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  code: bytecode
  code_url: https://etherscan.io/address/0xeef8bae0344d24089cdf484ec22b876ba1c5290b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 17
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account runs real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: name()(string)
  is: DUBY LP
  says: the pool token is named DUBY LP
  for:
  - what
- id: pairtoken
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's first token is WETH
  for:
  - what
- id: permitsel
  selector: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - justification
  - what
- id: cmp
  bytecode: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  has: 6001600160a01b038116158015906118ff5750886001600160a01b0316816001600160a01b0316145b
  says: after the recovery, permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  has: 445542593a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with DUBY: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: noerc
  selector: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: domain
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x2d1d8bc97f44e7319002237f52591e7a5ed06ddfd6acd9a4898ccad1f3d12205'
  says: the stored domain separator equals the EIP-712 hash for DUBY LP, version 1, chain 1 and this address, so
    permits can still verify
  for:
  - notes
- id: approve
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3B4E39E7acB3656dd95faD09f316e358B5eDC9a4'
  - '1'
  from: '0x8807d23d6cd4a32e3a7148104471407cf780586b'
  is: 'true'
  says: a holder can set an allowance by a direct approve call without a signature
  for:
  - action
  - justification
  - what
- id: holder
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8807d23d6cd4a32e3a7148104471407cf780586b'
  is: '4890567853705522'
  says: one user account holds the pool's LP tokens
  for:
  - whose
- id: supply
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: totalSupply()(uint256)
  is: '4890567853706522'
  says: that account holds all LP tokens except the 1,000 minimum liquidity
  for:
  - whose
- id: tx
  tx: '0x6a6f38eb575fcd63ac9eae13b3f58f5cc8b6616bb7d05fa7633b4009f5fc9225'
  to: '0x3B4E39E7acB3656dd95faD09f316e358B5eDC9a4'
  ok: true
  says: a holder's removeLiquidityETHWithPermit call through a router succeeded
  for:
  - evidence-2
- id: nonce
  call: '0xeef8bae0344d24089cdf484ec22b876ba1c5290b'
  fn: nonces(address)(uint256)
  args:
  - '0x8807d23d6cd4a32e3a7148104471407cf780586b'
  is: '1'
  says: the pool consumed one permit of that holder
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-eef8bae0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DUBY LP pair (unverified): permit is ECDSA-only, approve direct. PQ-19, INFORMATIONAL from LOW;
    bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit compares nonzero ecrecover with owner, no 1271; a direct approve from the holder succeeds"
  claims: "541fdbabed2f8644ed06d28f9a864ea4e7ba02e9fcf805ecd88e671407c5f596"
related: []
---

## What happens

This DUBY LP pool token, a pair of WETH and another token, lets a holder approve spending with an ECDSA permit signature. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xeef8bae0344d24089cdf484ec22b876ba1c5290b#code) requires the recovered signer to be the owner named in the call, else it reverts with INVALID_SIGNATURE.
- [A holder removed liquidity with a permit](https://etherscan.io/tx/0x6a6f38eb575fcd63ac9eae13b3f58f5cc8b6616bb7d05fa7633b4009f5fc9225) through a router.

## Reviewer notes

### Mechanism

The code is unverified. Its selectors are those of a Uniswap V2 pair (permit, approve, mint, burn, swap). permit builds the EIP-712 digest with the stored DOMAIN_SEPARATOR, which equals the hash for name DUBY LP, version 1, chain 1 and this address, so a signed permit can still succeed. It recovers the signer with ecrecover and continues only when the result is non-zero and equal to the owner argument; otherwise it reverts with DUBY: INVALID_SIGNATURE. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so that owner's permits revert. approve sets the same allowance on a direct call from the holder. One account holds all LP tokens except the 1,000 locked at address zero; the pool holds about 17 USD in WETH and the other token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code contains no isValidSignature selector (0x1626ba7e); its other static calls are the balanceOf reads of the two tokens.
- Ruled out: A fixed gas amount: the recovery is given all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A rechecked signature: a permit is consumed when submitted (the nonce rises), so no other party holds it for a later check.
- Ruled out: Upgrade or admin: the address is not a proxy and has no owner functions; nothing to rotate.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
