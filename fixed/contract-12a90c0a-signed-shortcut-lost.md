---
id: contract-12a90c0a-signed-shortcut-lost
format: 2
title: PuppyShibaInu permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders lose only signed approvals after moving to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  code: bytecode
  code_url: https://etherscan.io/address/0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0418efd9a7b207592024c206989557978a9e642d'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their account takes real code; permit then
  fails.
evidence_level: bytecode
checks:
- id: token
  call: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  fn: name()(string)
  is: PuppyShibaInu
  says: the token's name on chain is PuppyShibaInu
  for:
  - what
- id: typehash
  bytecode: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: selpermit
  selector: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  says: the code dispatches permit
  for:
  - evidence-1
- id: recover
  bytecode: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  has: 6001888888886040515f8152602001604052604051612f219493929190614106565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c24e5e0830569d5e5f8d5c4afd387f7a3c1510195c6d91b4d92cbc41acc7cd2fb61e0aa14dc9049710b7a82c0cf02aaa4e4cb00dbfe22d3fb7568ba05870da2d7'
  is: 0x
  says: a permit signed with ECDSA by the holder it names sets an allowance at the block
  for:
  - justification
  - what
- id: permitbad
  call: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c24e5e0830569d5e5f8d5c4afd387f7a3c1510195c6d91b4d92cbc41acc7cd2fb61e0aa14dc9049710b7a82c0cf02aaa4e4cb00dbfe22d3fb7568ba05870da2d7'
  reverts_with: '0x4b800e460000000000000000000000002d51a8f3be1796ee8156790f10675077d853e1ff0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same signature naming another holder reverts with ERC2612InvalidSigner: the recovered address must
    equal the named holder'
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder can set the same allowance by a direct approve call, without a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12a90c0a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (selector 0xd505accf) hashes the EIP-2612 Permit struct (type hash 0x6e71edae...) with
    the domain separator, recovers the signer by a STATICCALL to precompile 0x01 that forwards all remaining gas
    (GAS before STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address
    is not the owner argument; otherwise it sets the allowance. approve (0x095ea7b3) sets the same allowance for
    msg.sender with no signature. The code is unverified; the shape matches OpenZeppelin v5 ERC20Permit. INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: permit recovers via ecrecover and must equal the named holder, with no ERC-1271 path, while direct approve still works; all checks pass on the node and INFORMATIONAL/liveness follow the migration-notice rubric."
  claims: "97fcebc53f73d9fae6faaeefb9be3a752d7513b6114518421c4073846b215931"
related: []
---

## What happens

The PuppyShibaInu token accepts an EIP-2612 permit: an allowance set by the ECDSA signature of the holder named in the call. A holder whose account takes real code can no longer use permit, but can still call approve directly; an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x12a90c0ae0cbccb93ad401ceae859bfa4aaad81e#code) holds the EIP-2612 permit type hash and a call to the ecrecover precompile, with no ERC-1271 check.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) hashes the EIP-2612 Permit struct (type hash 0x6e71edae...) with the domain separator, recovers the signer by a STATICCALL to precompile 0x01 that forwards all remaining gas (GAS before STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner argument; otherwise it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. The code is unverified; the shape matches OpenZeppelin v5 ERC20Permit. A permit signed by a test key for itself passes at the block; the same signature naming another owner reverts with ERC2612InvalidSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS, all remaining gas.
- Ruled out: the address not in use on its own: it is no proxy or implementation; nothing runs its code by proxy, delegate or EIP-7702, and it has no copies.
- Ruled out: a closed path: a permit for a fresh key succeeds in a call at the block, and approve succeeds too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
