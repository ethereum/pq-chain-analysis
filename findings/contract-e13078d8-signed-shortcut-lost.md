---
id: contract-e13078d8-signed-shortcut-lost
format: 2
title: PuppyShibaInu permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder whose account has real code still approves by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  code: bytecode
  code_url: https://etherscan.io/address/0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0418efd9a7b207592024c206989557978a9e642d'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they approve spenders directly
  then.
evidence_level: bytecode
checks:
- id: name
  call: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  fn: name()(string)
  is: PuppyShibaInu
  says: the token's name on chain
  for:
  - what
- id: typehash
  bytecode: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit type hash
  for:
  - evidence-1
- id: permit-ok
  call: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bfd39d3b538c984d14622de0af0b72a075bcbc9bab81abb85c2119e062033009c34d259742c1c5f4d1723af3c97800b78e1da463d7500263275ba49ce8d4adf1f'
  is: 0x
  says: a permit signed with the ECDSA key of its owner (the test key 1) is accepted
  for:
  - what
- id: invalid-signer
  call: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bfd39d3b538c984d14622de0af0b72a075bcbc9bab81abb85c2119e062033009c34d259742c1c5f4d1723af3c97800b78e1da463d7500263275ba49ce8d4adf1f'
  reverts_with: '0x4b800e4600000000000000000000000035c294a820b59f62b19f7b1331d5d13c314d7b380000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner(recovered, owner) when it is
    not the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  call: '0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder sets an allowance by calling approve directly, with no signature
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
- who: r-e13078d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PuppyShibaInu (PSHIB) token: permit checks the signer with ECDSA against the named
    owner, no ERC-1271 path; approve works directly. INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so
    a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts with ERC2612InvalidSigner for a wrong signer, a valid permit and direct approve succeed at the block, and no ERC-1271 selector is in the code"
  claims: "39e11743b32bd73adacadfb0e86146e9bbd8d890bc6aecfe79acdfa77779b5ed"
related: []
---

## What happens

The PuppyShibaInu (PSHIB) token lets a holder approve a spender with an ECDSA permit signature or by calling approve directly. A holder whose account takes real code loses the permit path and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [unverified code](https://etherscan.io/address/0xe13078d83af38d3ba1a9e38a48eaddaa3fb202a8#code) holds the permit type hash, recovers the signer with ECDSA and has no ERC-1271 check.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest from the permit type hash and the domain separator, recovers the signer with ECDSA (the code has one call to the recovery precompile, forwarding all gas) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner named in the call. A permit signed by the owner's key succeeds in a read-only call at the block. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve (0x095ea7b3) still sets the allowance from the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: another signed function: the only EIP-712 type hashes in the code are the permit and domain ones, the code has no eth_sign message prefix, and it has a single call to the recovery precompile.
- Ruled out: a gas amount fixed in the code: the recovery call forwards all remaining gas.
- Ruled out: a used signer set or stored key: the recovered address is compared with the owner argument of the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
