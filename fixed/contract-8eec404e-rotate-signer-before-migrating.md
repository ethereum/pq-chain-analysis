---
id: contract-8eec404e-rotate-signer-before-migrating
format: 2
title: Inclusion list verifiers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Owner can reopen dormant paths by setting registries (0x412b84ad, 0xc0cd3f1f); verifier keys must
  rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eec404ef2d4756c972658629400a39359099ef6'
  code: bytecode
  code_url: https://etherscan.io/address/0x8eec404ef2d4756c972658629400a39359099ef6#code
  proxy_of: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a replacement verifier key before any approved verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: tryrec
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with a STATICCALL that passes all remaining gas
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 603560006117d4838660000151876020015188604001516127ff565b6001600160a01b0316815260208101919091526040016000205460ff16
  says: the recovered address is looked up in the boolean mapping at slot 0x35
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b61129461244a565b6001600160a01b03919091166000908152603560205260409020805460ff1916911515919091179055
  says: after the owner check, the setter writes the boolean for an address into the mapping at slot 0x35
  for:
  - action
  - evidence-3
  - justification
- id: disp
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 6102c2610500366004613299565b61128c56
  says: the entry of selector 0x7ec2e278 decodes its arguments and jumps to that setter
  for:
  - action
  - evidence-3
- id: noerc1271
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: invalid
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x85a5b93900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000001b96988cf8be18663a2c69d37fbd785a6a033ba5f9d079a6e462f614c64c6adcb45b3a59265713e12dbe127404e5b8c8e093641ba7c601865af93a40ff3d12f7ea0000000000000000000000000000000000000000000000000000000000000030abababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000'
  reverts_with: Invalid report
  says: a balance report signed by a key that is not approved is refused as an invalid report
  for:
  - evidence-1
  - what
- id: unapproved
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x96471ee800000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000001b96988cf8be18663a2c69d37fbd785a6a033ba5f9d079a6e462f614c64c6adcb45b3a59265713e12dbe127404e5b8c8e093641ba7c601865af93a40ff3d12f7ea0000000000000000000000000000000000000000000000000000000000000030abababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the report check returns false for a correctly signed report from a key that is not approved
  for:
  - evidence-1
- id: owner
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  fn: owner()(address)
  is: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  min: 55
  says: the owner key has sent transactions and is live
  for:
  - evidence-3
- id: setok
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x7ec2e278000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  is: 0x
  says: the owner can call the verifier setter
  for:
  - action
  - evidence-3
  - justification
- id: setno
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x7ec2e278000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - action
  - evidence-3
- id: pool
  call: '0x7d1e9f343a57bd58436b50ad9935c128a6cf97db'
  fn: nodeOperatorInclusionList()(address)
  is: '0x8eec404ef2d4756c972658629400a39359099ef6'
  says: the lending pool names this address as its node operator inclusion list
  for:
  - evidence-2
  - what
- id: regunset
  storage: '0x8eec404ef2d4756c972658629400a39359099ef6'
  slot: '0x106'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the reporter registry that 0x85a5b939 asks is unset at the block
  for:
  - what
- id: regread
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b61010654604051630654521f60e41b81523360048201819052916001600160a01b03169063654521f090602401602060405180830381865afa158015611417573d6000803e3d6000fd5b505050506040513d601f19601f8201168201806040525081019061143b91906137d1565b61147857
  says: after the report check, 0x85a5b939 asks the slot-0x106 registry whether the caller is an active reporter
    and decodes its answer
  for:
  - what
- id: regdecode
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b6000602082840312156137e357600080fd
  says: that decoder reverts when fewer than 32 bytes come back, as from an unset registry
  for:
  - notes
- id: regsetter
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b610c7f61244a565b61010680546001600160a01b0319166001600160a01b0392909216919091179055
  says: after the owner check, a routine writes an address into slot 0x106
  for:
  - justification
  - what
- id: regsetdisp
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 6102c26103f5366004612ffc565b610c7756
  says: selector 0x412b84ad jumps to that routine
  for:
  - justification
  - what
- id: regsetok
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x412b84ad000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  from: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  is: 0x
  says: the owner can set the reporter registry
  for:
  - justification
  - what
- id: regsetno
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x412b84ad000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - justification
- id: slot108
  storage: '0x8eec404ef2d4756c972658629400a39359099ef6'
  slot: '0x108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract 0x29be199f calls is unset at the block
  for:
  - what
- id: aread
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b60006108cb866124a4565b6101085460405163186d5a9b60e11b81523360048201529192506001600160a01b0316906330dab5369060240160006040518083038186803b15801561091057600080fd
  says: after the report check, 0x29be199f calls the contract in slot 0x108 and reverts if it has no code
  for:
  - what
- id: a108setter
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 565b61231661244a565b61010880546001600160a01b0319166001600160a01b0392909216919091
  says: after the owner check, a routine writes an address into slot 0x108
  for:
  - justification
  - what
- id: a108setdisp
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 6102c2610770366004612ffc565b61230e56
  says: selector 0xc0cd3f1f jumps to that routine
  for:
  - justification
  - what
- id: a108setok
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0xc0cd3f1f000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  from: '0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a'
  is: 0x
  says: the owner can set the slot-0x108 contract
  for:
  - justification
  - what
- id: a108setno
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0xc0cd3f1f000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - justification
- id: areach
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0x29be199f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000001b96988cf8be18663a2c69d37fbd785a6a033ba5f9d079a6e462f614c64c6adcb45b3a59265713e12dbe127404e5b8c8e093641ba7c601865af93a40ff3d12f7ea0000000000000000000000000000000000000000000000000000000000000030abababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000'
  reverts_with: Invalid report
  says: 0x29be199f checks the verifier signature before it calls the slot-0x108 contract
  for:
  - notes
- id: dreach
  call: '0x8eec404ef2d4756c972658629400a39359099ef6'
  data: '0xa716ccec0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030abababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b96988cf8be18663a2c69d37fbd785a6a033ba5f9d079a6e462f614c64c6adcb45b3a59265713e12dbe127404e5b8c8e093641ba7c601865af93a40ff3d12f7ea'
  reverts_with: Invalid report
  says: 0xa716ccec reaches the verifier check at the block with both registries unset
  for:
  - what
- id: dnoreg
  bytecode: '0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727'
  has: 5b506102c26106af366004613635565b6119f656
  says: selector 0xa716ccec decodes its arguments and jumps to its own routine at 0x19f6
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified node operator inclusion list for a lending pool (logic 0x2af2c76f): balance reports count
    only when the recovered signer is a verifier the owner approved (mapping at slot 0x35), with no ERC-1271 path;
    the owner (no code, 55 transactions) can change the list with 0x7ec2e278, without an upgrade. Moved from signer-upgrade-only
    to rotate-signer-before-migrating, INFORMATIONAL (PQ-17), a candidate on bytecode evidence; two of three report
    paths are dormant until the owner sets their registries, and 0xa716ccec reaches the verifier check. The first
    refuter''s dormancy objection was applied by the author (answer kept as refute-before-edit.json). The second
    refuter found every part held and was unsure only of which verifiers are approved (the setter logs nothing),
    which stays a question on the card.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode lookup of approved verifiers, the owner-only setters for verifiers and both registries (owner calls succeed, others refused). PQ-17 INFORMATIONAL fits as a migration notice; the card stays a candidate on bytecode evidence with its question on which verifiers are approved."
  claims: "c17a5f4b73633e972489f0032f72fea58003db3f93c38b2e93befab9ca19be94"
related: []
---

## What happens

This lending pool's node operator inclusion list accepts balance reports signed by verifiers its owner approved. Two of three report paths stay dormant until the owner sets their registries. Reports from a verifier whose account takes real code are refused; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727#code) recovers a report's signer with ecrecover and rejects it as an invalid report unless the owner approved that address.
- [The lending pool](https://etherscan.io/address/0x7d1e9f343a57bd58436b50ad9935c128a6cf97db#readProxyContract) names this address as its node operator inclusion list.
- [The owner](https://etherscan.io/address/0xf84eedc34257018ba77353b9f5b3e11aeaeecc2a), an account without code, can approve or remove a verifier.

## Reviewer notes

### Mechanism

The address is a UUPS proxy for unverified code at 0x2af2c76f. Report functions build an EIP-712 digest of a BLS key and an effective balance, recover the signer with OpenZeppelin ECDSA (precompile 1, all gas) and read mapping slot 0x35 at the recovered address; false reverts with 'Invalid report'. 0x7ec2e278 (owner only, slot 0x68) writes that mapping. 0x85a5b939 and its batch then ask the reporter registry in slot 0x106, zero at the block, and revert decoding the empty answer; the owner sets it with 0x412b84ad. 0x29be199f then calls the contract in slot 0x108, zero, and reverts on its code-size check; the owner sets it with 0xc0cd3f1f. 0xa716ccec reads neither slot: it asks the lending pool for each key's node operator, checks the reports, then calls the pool (0x7c2d990e). The owner is an account without code that has sent 55 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for verifiers with code: the selector 0x1626ba7e does not occur in the code.
- Ruled out: A fixed gas amount: the recovery is a STATICCALL with all remaining gas, so the higher recovery price breaks nothing by itself.
- Ruled out: The row's old claim that only an upgrade can replace the key: the owner setter 0x7ec2e278 replaces it, so the root issue is a key the owner can rotate.
- Ruled out: The implementation 0x2af2c76fc39a66c9fb437ed0b68cb35be43a2727 has its own row; it is not initialized and is not in use alone.
- Ruled out: The refuter's claim that every report reverts: 0xa716ccec does not read slot 0x106 or 0x108, and a call with an unapproved signature at the block reaches the verifier check ('Invalid report').

### Questions

- Which addresses are approved verifiers at block 26,438,999? The setter 0x7ec2e278 emits no event, so only the transactions that called it show them; until then the card cannot say whether any report path is live.
- Does 0xa716ccec complete today? It reaches the verifier check with no registry set, but no approved signature was available to run it past the lending pool's call 0x7c2d990e.
- Is 0x4f9a3623, which lets an active reporter call the pool's 0x3d8bd6ea without a verifier signature, the same act as a signed report? It also asks the unset reporter registry, so it is dormant too; the unverified code did not settle what each pool call does.
- Which team runs this contract? Nothing read on chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
