---
id: contract-1287059e-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  code: bytecode
  code_url: https://etherscan.io/address/0x1287059ed16d61a6b8097490cb76a269257f1309#code
  copies: 7
  family: 91775d067192424c7cf38b080e1f8060
  upgradeable: 'no'
  admin: '0x0000007707a8be37357598bb351f39a25eba7028'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: approve(address,uint256)
  says: the code has a direct approve beside permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-recover
  bytecode: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  has: 60a0016020604051602081039080840390855afa158015611bde573d5f803e3d5ffd
  says: permit's staticcall to the recovery precompile with all remaining gas, after packing digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  has: 24a72b20a624a22fa9a4a3a722a9
  says: the INVALID_SIGNER revert that follows the comparison with the owner argument
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - evidence-2
  - what
- id: owner-set
  call: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: owner()(address)
  is: '0x0000007707a8be37357598bb351f39a25eba7028'
  says: an owner is set at this address
  for:
  - notes
- id: setpeer-fn
  selector: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: setPeer(uint32,bytes32)
  says: the code has LayerZero's setPeer
  for:
  - notes
- id: lzreceive-fn
  selector: '0x1287059ed16d61a6b8097490cb76a269257f1309'
  fn: lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)
  says: the code has LayerZero's lzReceive
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1287059e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token code (bytecode), set up at its own address with a live owner: permit ECDSA-only
    beside approve, dormant at supply 0. PQ-19 migration notice, INFORMATIONAL (was LOW), a candidate. Six EIP-1167
    clones run this code; none gets a row here. Refuter unsure on the earlier removal; redrafted as a card; a fresh
    refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit ecrecover with INVALID_SIGNER revert, no 1271 selector, approve present; supply 0 read; how supply arises kept as a question"
  claims: "0af4c9c021f3dac30b0a9e854cc7e5f442ff33659b4217a7126ddca9d9539282"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit never asks the holder's account, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Its supply is 0 at the block, so permit has nothing to approve now.

## Evidence

- The [code](https://etherscan.io/address/0x1287059ed16d61a6b8097490cb76a269257f1309#code) recovers the permit signer with ecrecover, reverts INVALID_SIGNER on a mismatch, and has no ERC-1271 call.
- The [code](https://etherscan.io/address/0x1287059ed16d61a6b8097490cb76a269257f1309#code) has a direct approve, and its total supply is 0 at the block.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. permit builds the EIP-712 digest with the 0x1901 prefix, recovers the signer with the ecrecover precompile, requires a non-zero signer equal to the owner argument and otherwise reverts INVALID_SIGNER. The ERC-1271 selector is absent in both its plain and shifted forms. approve sets the caller's own allowance. The code also has the LayerZero OApp functions setPeer and lzReceive, and an owner is set at this address; supply 0 means nobody holds a balance at the block. Six EIP-1167 clones run this code with their own state.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path in permit: neither 0x1626ba7e nor 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards the gas left (GAS opcode before STATICCALL).

### Questions

- How tokens could come to exist at this address: the code has setPeer and lzReceive, but no check shows what lzReceive does with a message.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
