---
id: contract-f54b7461-signed-shortcut-lost
format: 2
title: Mock USDT permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  code: bytecode
  code_url: https://etherscan.io/address/0xf54b7461161b5b0e6a2fd4ef7168269d817e335e#code
  proxy_of: '0x7663061890ca0dfdbd317c08e6ec4c9dadeff6f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56e043b266ef626ab741c23d37276f76373407c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving a holder's account to
  real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  fn: name()(string)
  is: Mock USDT
  says: the token's name at the block is Mock USDT
  for:
  - what
- id: permit-ok
  call: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xdf0c20b4cc94444077a771b2057625eed9eab37e'
  - '0x000000000000000000000000000000000000dead'
  - 1000000
  - 4102444800
  - 28
  - '0xd4ce9541ffbbb5e441661ebbfa3a0910a8370ea422b8a8b7e2b736a613f8943b'
  - '0x62cbf14ebf6b9c93da972ec9395fe1afd8f4df273a0ad11cf3dc8530b4e3ebc6'
  is: []
  says: a permit signed with ECDSA by the owner, a key with no code, is accepted at the block
  for:
  - action
  - what
- id: permit-bytes-ok
  call: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  data: '0x9fd5a6cf000000000000000000000000df0c20b4cc94444077a771b2057625eed9eab37e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060d4ce9541ffbbb5e441661ebbfa3a0910a8370ea422b8a8b7e2b736a613f8943b62cbf14ebf6b9c93da972ec9395fe1afd8f4df273a0ad11cf3dc8530b4e3ebc6000000000000000000000000000000000000000000000000000000000000001c'
  is: ''
  says: the second permit, with the signature as bytes (r, s, v), accepts the same ECDSA signature
  for:
  - what
- id: recover-owner
  call: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  - 1000000
  - 4102444800
  - 28
  - '0xd4ce9541ffbbb5e441661ebbfa3a0910a8370ea422b8a8b7e2b736a613f8943b'
  - '0x62cbf14ebf6b9c93da972ec9395fe1afd8f4df273a0ad11cf3dc8530b4e3ebc6'
  reverts_with: '0x4b800e46000000000000000000000000e1dde11f7ac2118b1a73a189930cf4f6073059d2000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit whose recovered signer is not the owner reverts with ERC2612InvalidSigner(recovered, owner)
  for:
  - evidence-1
  - justification
  - what
- id: permit-bytes-route
  bytecode: '0x7663061890ca0dfdbd317c08e6ec4c9dadeff6f6'
  has: 5b5f5f5f838060200190518101906106999190611487565b9250925092506106ae8888888885888861070656
  says: permit with bytes decodes the signature and jumps to the same permit routine at 0x0706
  for:
  - what
- id: one-staticcall
  bytecode: '0x7663061890ca0dfdbd317c08e6ec4c9dadeff6f6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - what
- id: no-1271
  selector: '0x7663061890ca0dfdbd317c08e6ec4c9dadeff6f6'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xf54b7461161b5b0e6a2fd4ef7168269d817e335e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 5
  from: '0xdf0c20b4cc94444077a771b2057625eed9eab37e'
  is: true
  says: a holder can approve a spender with a direct call and no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-f54b7461, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Mock USDT proxy (supply 1e12) running the unverified implementation 0x76630618: both permit
    forms accept only an ECDSA signer equal to the owner (no ERC-1271), shown by test calls; approve stays open.
    PQ-19 INFORMATIONAL, a candidate (bytecode evidence). Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with another key reverts ERC2612InvalidSigner(recovered, owner) for both forms; no ERC-1271 selector; approve sets the allowance directly"
  claims: "fc603bcf9bce39ff00c5db8bc1c9775095e98c3cb5c6dcfb6e4e494567057b74"
related: []
---

## What happens

This token, Mock USDT, lets a holder approve a spender by a signed permit, in two forms, or by a direct call. Both permits recover the signer with ECDSA and require it to be the owner; no ERC-1271 path exists. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- A [permit](https://etherscan.io/address/0x7663061890ca0dfdbd317c08e6ec4c9dadeff6f6#code) signed by a key other than the owner reverts with the recovered address and the owner: the check is ECDSA only.
- The [token](https://etherscan.io/address/0xf54b7461161b5b0e6a2fd4ef7168269d817e335e) also has approve, which needs no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified code at 0x76630618; its ProxyAdmin 0x56e0…07c1 is owned by the EOA 0xeb86…926f (nonce 75, no code), which can upgrade it. The code is OpenZeppelin-style ERC20Permit. permit(owner,spender,value,deadline,v,r,s) checks the deadline (ERC2612ExpiredSignature), builds the EIP-712 digest with the standard Permit typehash and the owner's nonce, rejects high s, calls the ecrecover precompile with all gas (the only STATICCALL in the code), and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals owner; then it sets the allowance. permit(owner,spender,value,deadline,bytes) abi-decodes the bytes as (r, s, v) and jumps to the same function. No ERC-1271 selector is in the code. approve(spender,value) sets the caller's allowance with no signature. mint(uint256) is gated by a constant: msg.sender must be 0xeb86…926f, else it reverts with 0xf8d2906c. No pause flag or role sits on the permit path; the deadline, nonce and signer checks pass at the block for a fresh signature (eth_call).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector and the bytes 1626ba7e are absent, and the only STATICCALL is the one to the precompile.
- Ruled out: a pause or role on the permit path: a freshly signed permit from a never-used key succeeds at the block in both forms.
- Ruled out: an implementation used alone: the proxy is initialized (initialize() reverts with InvalidInitialization) and its EIP-1967 slot names 0x76630618.
- Ruled out: a rated issue: the recovery gets all gas, not a fixed amount, and nobody else holds a permit that the contract checks later.

### Questions

- Who holds the supply of 1,000,000 tokens (totalSupply 1e12 at 6 decimals) and whether anyone uses permit here needs Transfer and Approval logs or transaction history, which this review could not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
