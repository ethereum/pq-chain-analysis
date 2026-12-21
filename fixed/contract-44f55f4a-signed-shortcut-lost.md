---
id: contract-44f55f4a-signed-shortcut-lost
format: 2
title: Safepay pool permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: holders can still call approve, and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  code: bytecode
  code_url: https://etherscan.io/address/0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14#code
  copies: 5
  family: 3b13116624fe8de2301eff3aded978b6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account has real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  fn: name()(string)
  is: Safepay
  says: the pool's share token is named Safepay
  for:
  - what
- id: token
  call: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's underlying token is USDT
  for:
  - what
- id: registered
  call: '0x533f19e1382a9458b7b0d74413ecbdd52a04e623'
  fn: pool(address)(address)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  says: the factory names this address as its USDT pool
  for:
  - what
- id: permit-sel
  selector: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
- id: invalid-sig
  bytecode: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  has: 534650593a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason SFPY: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: supply
  call: '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool shares exist at the block
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14'
  is: '0'
  says: the pool holds no USDT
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
- who: r-44f55f4a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Safepay USDT pool (unverified, bytecode): SFPY permit accepts only a non-zero recovered signer equal
    to the owner, no ERC-1271; open (a future-deadline permit reverts only at ''SFPY: INVALID_SIGNATURE''); approve
    works directly. The factory''s registered USDT pool; no shares or USDT at the block. Candidate. PQ-19, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safepay USDT pool (unverified, bytecode): SFPY permit accepts only a non-zero recovered signer equal to the owner, no ERC-1271; open (a future-deadline permit reverts only at 'SFPY: INVALID_SIGNATU..."
  claims: "59213168888d8ac6b391cdfc5e4f8e33c3d4e3906f8087d2ee79cf31e798d3d1"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safepay USDT pool: permit recovers with ecrecover and rejects a wrong signer with SFPY: INVALID_SIGNATURE, while approve is direct; no shares or USDT exist."
  claims: "59213168888d8ac6b391cdfc5e4f8e33c3d4e3906f8087d2ee79cf31e798d3d1"
related: []
---

## What happens

This Safepay pool for USDT issues SFPY shares, and a holder can approve a spender by ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. No shares exist and the pool holds no USDT.

## Evidence

- The [pool's code](https://etherscan.io/address/0x44f55f4a91abc208ff9d3a9b429bcc86d2000a14#code) recovers the permit signer with ecrecover and reverts with SFPY: INVALID_SIGNATURE unless it is the owner.

## Reviewer notes

### Mechanism

Unverified bytecode (8,453 bytes). permit (0xd505accf) builds the EIP-712 digest with the Permit typehash 0x6e71edae..., calls the ecrecover precompile (PUSH1 0x01 ... GAS STATICCALL at offset 0xf1e-0xf34, all gas forwarded) and reverts with 'SFPY: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly. The only guards on permit are the deadline ('SFPY: EXPIRED') and the owner's nonce; there is no pause or flag. The factory 0x533f19e1... returns this address from pool(USDT), so it is the registered USDT pool. totalSupply is 0 and the USDT balance is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the final selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount to the precompile: the ecrecover STATICCALL is preceded by GAS, so all gas is forwarded.
- Ruled out: a proxy or upgrade path: no DELEGATECALL and no upgrade selector (scaffold); the factory owner 0xa3b7630db09f90738d9340820f5e0747f498564b cannot change this pool's code.
- Ruled out: an unused address: factory pool(USDT) returns this address, so it is the pool in use for USDT, though no shares exist at the block.
- Ruled out: copies: the factory's pools() returns 5; the other pools are CREATE2 addresses that need logs to list, so they were not enumerated.
- Ruled out: a project slug: the code is unverified; a public GitHub repository (SfpyHub/sfpy-core) holds matching permit code, but no verified source line names the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
