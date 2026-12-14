---
id: contract-18041dfa-signed-shortcut-lost
format: 2
title: FWAPools Recycler Shares holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  code: bytecode
  code_url: https://etherscan.io/address/0x18041dfa61031024179fb448ba91fbd2cbe07c33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x762cff13e68946d58525f43c720f78ea4eb9c668'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - action
  - what
- id: ec-call
  bytecode: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  has: 60808960015afa
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  has: 60015afa90853d5103610993
  says: the address the precompile returns must equal the owner named in the call, else permit jumps to its revert
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-err
  bytecode: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  has: 5b63ddafbaef
  says: the mismatch branch reverts with InvalidPermit()
  for:
  - evidence-1
- id: permit-ok
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001bea13229520d8a621d2ca7c4b347355bd061016129539d8db4a35f81b51e780bd5b38d8be4a3c972758808cf28abc185e9f9197271c0e6d4742bb6a84c992ef5e'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
- id: permit-wrong-owner
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001bea13229520d8a621d2ca7c4b347355bd061016129539d8db4a35f81b51e780bd5b38d8be4a3c972758808cf28abc185e9f9197271c0e6d4742bb6a84c992ef5e'
  reverts_with: '0xddafbaef'
  says: the same signature under another owner reverts with InvalidPermit()
  for:
  - evidence-2
- id: approve-direct
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the permit owner approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: domain
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4630dfec71cc64ca572c1b19fc80972262b09a7309602906bd8afbcc86dd1a7a'
  says: the domain separator the accepted signature was built over
  for:
  - evidence-2
- id: nonce
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the owner's nonce is 0, the one the accepted permit used
  for:
  - evidence-2
- id: name
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: name()(string)
  is: FWAPools Recycler Shares
  says: the token calls itself FWAPools Recycler Shares
  for:
  - what
- id: supply
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: totalSupply()(uint256)
  is: '45454545454545455'
  says: shares are in circulation at the block
  for:
  - notes
- id: owner
  call: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  fn: owner()(address)
  is: '0x762cff13e68946d58525f43c720f78ea4eb9c668'
  says: owner() is the admin the tool read
  for:
  - notes
- id: code
  code: '0x18041dfa61031024179fb448ba91fbd2cbe07c33'
  is: contract
  bytes: 18755
  says: the address runs 18,755 bytes of its own code
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/11316ffb7a4b76fad18510b4947f4a6cf22162cd/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18041dfa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified share token read from bytecode (candidate); shares
    exist at the block. Refuter agreed.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts InvalidPermit unless ecrecover returns the owner (bytecode and calls), approve direct; shares exist at the block"
  claims: "dbb8638d7edf62221e9b3a231843bda2cc4c7b8da3e276eea051541746b36052"
related: []
---

## What happens

FWAPools Recycler Shares lets a holder approve a spender either by a permit signed with ECDSA or by calling approve directly. A holder whose account takes real code loses the signed permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x18041dfa61031024179fb448ba91fbd2cbe07c33#code) recovers the signer with the ecrecover precompile and reverts unless it is the owner named in the call.
- At the block, a [permit](https://etherscan.io/address/0x18041dfa61031024179fb448ba91fbd2cbe07c33#code) signed by the named owner is accepted, and the same signature under another owner reverts.
- The owner approves the same spender by a direct call to [approve](https://etherscan.io/address/0x18041dfa61031024179fb448ba91fbd2cbe07c33#code), with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. The dispatcher sends permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (0xd505accf) to 0x07ac. The body (0x07ce-0x0992) has the Solady ERC20 permit shape: it reverts Permit2AllowanceIsFixedAtInfinity (0x3f68539a) for spender Permit2 with a finite value, reverts PermitExpired (0x1a15a3cc) when the deadline is past, builds the EIP-712 domain from the typehash 0x8b73c3c6..., keccak('FWAPools Recycler Shares') = 0x351447a3..., keccak('1'), chainid and address(this), hashes the EIP-2612 Permit typehash 0x6e71edae... with the owner's nonce, and calls precompile 0x01 with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x094b). It then compares mload(returndatasize()) with the owner argument (DUP6 RETURNDATASIZE MLOAD SUB, 0x094c-0x0950) and reverts InvalidPermit (0xddafbaef) on a mismatch; on a match it increments the nonce, writes the allowance and logs Approval. Under EIP-8151 a recovery of an owner with real code returns nothing, returndatasize is 0, mload(0) is not the owner, and permit reverts. There is no ERC-1271 path. approve(address,uint256) (0x095ea7b3) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature(bytes32,bytes) 0x1626ba7e nor isValidSignature(bytes,bytes) 0x20c13b0b is in the code.
- Ruled out: a second recovery: the precompile call pattern PUSH1 0x01 GAS STATICCALL occurs once in the runtime code (at 0x094b, inside permit).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS opcode), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the code is 18,755 bytes of its own logic with no delegatecall (scan.codes delegatecalls = 0), and the tool read upgradeable = no.
- Ruled out: Permit2: the code gives Permit2 (0x000000000022d473030f116ddee9f6b43ac78ba3) a fixed infinite allowance; Permit2 signatures are checked in Permit2, not in this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
