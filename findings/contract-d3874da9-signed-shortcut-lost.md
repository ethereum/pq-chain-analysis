---
id: contract-d3874da9-signed-shortcut-lost
format: 2
title: Elastic Euro holders lose signed permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve by direct call still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  name: "Euro"
  code: verified
  code_url: https://etherscan.io/address/0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19#code
  copies: 4
  family: 107670bf969c4b7828ea5e32e3453b70
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve by direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  fn: name()(string)
  is: Elastic Euro
  says: the token calls itself Elastic Euro
  for:
  - what
- id: supply
  call: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  fn: totalSupply()(uint256)
  is: '3853836579093378845000'
  says: about 3,854 eEUR are held by holders at the block
  for:
  - whose
- id: permit
  selector: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - evidence-1
  - what
- id: approve
  selector: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  fn: approve(address,uint256)
  says: the code has approve(address,uint256), a direct call
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  has: 6000600182868686604051600081526020016040526040516106819493929190611491565b6020604051602081039080840390855afa1580156106a3573d6000803e3d6000fd
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  has: 896001600160a01b0316826001600160a01b0316146a5065726d69747461626c6560a81b70496e76616c6964207369676e617475726560781b610ce256
  says: 'the recovered address must equal the owner, else it reverts with Permittable: Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no1271s
  bytecode: '0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19'
  has: 0b135d3f
  absent: true
  says: the code has no shifted form of the ERC-1271 magic value either
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3874da9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Elastic Euro (eEUR, unverified): permit recovers the signer with ECDSA (all gas forwarded) and compares
    it only with the owner, with no ERC-1271 path; a holder whose account takes real code loses permit but can still
    approve directly. PQ-19, INFORMATIONAL, a candidate on bytecode evidence. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with the owner (Permittable: Invalid signature), no ERC-1271 bytes; a direct approve from any address returned true at the block"
  claims: "86b0b92372c9f55eefd3f367b49342ebf5b83aa9131673ceed06ee52c1fc6cf6"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's all-gas owner-bound recovery with its invalid-signature text, both absent ERC-1271 forms and the direct approve are checked at the block"
  claims: "51cbdf2aecf7b03d0c16938f756c263ce0515546cc51838a3f1e47debbec9d59"
related: []
---

## What happens

The Elastic Euro token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. It can still call approve itself.

## Evidence

- [The bytecode](https://etherscan.io/address/0xd3874da9a159c1cf2ccf2bce0bf11c6115549c19#code) has permit, which recovers the signer and reverts with "Invalid signature" unless it is the owner.

## Reviewer notes

### Mechanism

The code was read from bytecode. The dispatcher has permit (0xd505accf). Its body calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas (GAS), then requires the recovered address to equal the owner argument (revert "Permittable: Invalid signature"), and to be non-zero ("Permittable: Zero address"), then checks the deadline. There is no ERC-1271 selector in the code, so a holder whose account has real code has no signed path. approve (0x095ea7b3), increaseAllowance and decreaseAllowance remain as direct calls. The second STATICCALL opcode in the disassembly sits in the compiler metadata, not in code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas, so the higher price under EIP-8151 breaks nothing by itself.
- Ruled out: a signature held by another party and checked later: permit acts at once on a holder's own allowance; nothing is checked later.
- Ruled out: activity: the dossier's leads disagree (33 transactions in 90 days in the row, none in its own read); the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
