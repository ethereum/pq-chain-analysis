---
id: contract-b78509ea-rotate-signer-before-migrating
format: 2
title: Vault transfers stop if a policy approver's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an approver's account moves to real code; a new policy can replace that approver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb78509ea22143e0753054478d67e2d765903da82'
  code: bytecode
  code_url: https://etherscan.io/address/0xb78509ea22143e0753054478d67e2d765903da82#code
  proxy_of: '0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e'
  copies: 188
  family: e01ef43fcf9e8f77bd25bdd592a354aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Activate a new policy without an approver and deactivate the old one before that approver's account moves
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e'
  has: 60015afa
  says: the vault's code calls the ECDSA recovery precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the vault's code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: exec
  selector: '0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e'
  fn: executeTransfer(string,string,uint256,address,address,string,(address,bytes)[])
  says: the vault's code has executeTransfer(string,string,uint256,address,address,string,(address,bytes)[])
  for:
  - what
- id: getpolicy-call
  bytecode: '0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e'
  has: 632ac0d5cd
  says: the vault's code pushes the getPolicy(bytes32,string) selector, used to call its registry
  for:
  - what
- id: state
  call: '0xb78509ea22143e0753054478d67e2d765903da82'
  fn: state()(address)
  is: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  says: the registry this vault reads its policies from
  for:
  - what
- id: clientid
  call: '0xb78509ea22143e0753054478d67e2d765903da82'
  fn: clientId()(bytes32)
  is: '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  says: the client this vault belongs to
  for:
  - what
- id: policy
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getPolicy(bytes32,string)((bool,string,string,address[],uint256,(address,string),(uint256,address,address[]),bool))
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - c456dce6-8cdb-4476-b6f1-3170006d5351
  is:
  - true
  - Test policy — $2.50
  - Operational_Expense
  - - '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
    - '0x505ad7680afaa877fddc3f1c5da2cb1bc17ab8ed'
    - '0x50af067fae1a55849a5a3009d8a0407a1177f842'
    - '0x88aed34a474f908397c180ac8ed258cdceb607c2'
    - '0xa8af7aafee04e0ad4206a3c14f002088fcceaea7'
    - '0xb770918229229f0a3247dce9dc221f0ecb1ac3cc'
  - 6
  - - '0x0000000000000000000000000000000000000000'
    - ''
  - - 2500000
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - []
  - false
  says: this client's policy is active, has six approvers, needs six signatures and allows at most 2.5 USDC per
    transfer
  for:
  - evidence-2
  - what
- id: a1
  code: '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
  is: empty
  says: approver 1 has no code
  for:
  - notes
- id: a2
  code: '0x505ad7680afaa877fddc3f1c5da2cb1bc17ab8ed'
  is: empty
  says: approver 2 has no code
  for:
  - notes
- id: a3
  code: '0x50af067fae1a55849a5a3009d8a0407a1177f842'
  is: empty
  says: approver 3 has no code
  for:
  - notes
- id: a4
  code: '0x88aed34a474f908397c180ac8ed258cdceb607c2'
  is: empty
  says: approver 4 has no code
  for:
  - notes
- id: a5
  code: '0xa8af7aafee04e0ad4206a3c14f002088fcceaea7'
  is: empty
  says: approver 5 has no code
  for:
  - notes
- id: a6
  code: '0xb770918229229f0a3247dce9dc221f0ecb1ac3cc'
  is: empty
  says: approver 6 has no code
  for:
  - notes
- id: admin
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getUser(bytes32,string)((address,string,bool,bool))
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - d76f6f19-943b-421f-ae91-a01fe9329d75
  is:
  - '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
  - admin
  - true
  - true
  says: approver 1 is an active admin of this client
  for:
  - notes
- id: admins
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getActiveAdmins(bytes32)(uint256)
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  is: 1
  says: this client has one active admin
  for:
  - notes
- id: activate
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  lines:
  - 380
  - 412
  has: if (msg.sender != helperContracts["policies"]) revert UnauthorizedCaller();
  says: activatePolicy stores a new policy with its signers, called only by the policies contract
  for:
  - action
  - evidence-3
  - justification
- id: no-edit
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  line: 397
  has: if (bytes(policies[clientId][policyId].title).length != 0) revert InvalidPolicy();
  says: an existing policy cannot be overwritten, so replacing an approver needs a new policy
  for:
  - action
  - evidence-3
- id: deactivate
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  lines:
  - 415
  - 429
  has: policy.active = false;
  says: deactivatePolicy turns a policy off, called only by the policies contract
  for:
  - action
  - evidence-3
- id: helper
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: helperContracts(string)(address)
  args:
  - policies
  is: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  says: the policies contract the registry accepts at the block
  for:
  - action
  - evidence-3
- id: helper-then
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: helperContracts(string)(address)
  args:
  - policies
  is: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  at: 26015454
  says: the same policies contract was in place at block 26,015,454
  for:
  - justification
- id: helper-used
  logs: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  topic: '0x3171b7634016056029e19bd87c9d7272fabf7e7bcb6f38d8f05b09a95aac1a75'
  from: 26015454
  to: 26015454
  min: 1
  says: a policy was activated in block 26,015,454, when only that policies contract could do it
  for:
  - justification
- id: helper-sigs
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: requiredPolicyActivationSignatures(bytes32,uint256)(uint256)
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - 6
  is: 1
  says: the policies contract asks one signature to activate a six-signer policy for this client
  for:
  - notes
- id: helper-ecrec
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 60015afa
  says: the policies contract also recovers signatures with the ECDSA precompile
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb78509ea22143e0753054478d67e2d765903da82'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb78509ea22143e0753054478d67e2d765903da82'
  is: 0
  says: the vault holds no USDC, its policy's token
  for:
  - what
- id: xfer-tx
  tx: '0xf9367dc37111f3e5d865090d710fa1f276f187052c427db10ab694a388a56689'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the transfer's transaction, sent through the ERC-4337 entry point, succeeded
  for:
  - evidence-2
- id: xfer-log
  logs: '0xb78509ea22143e0753054478d67e2d765903da82'
  topic: '0x3eca1b6db7b8c2e18cbd1b66ecdf3b853c2ee3313d1c11913775f6062e69a5c1'
  topics:
  - '0x35ca18c37544c5d32d4641ddb78768f57a8bb2bc920c6127cd677593bd485e1f'
  from: 25927446
  to: 25927446
  count: 1
  has: 2625a0
  says: the vault logged one transfer of 2,500,000 units (2.5 USDC) under policy c456dce6-... in that block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b78509ea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Cofund vault (an EIP-1167 clone of 0x7d4b4ded, unverified): it pays out only when the active
    policy''s six named signers approve by ECDSA (all gas, no ERC-1271); no function edits a policy''s signers,
    but the live policies contract can activate a replacement policy and deactivate the old one first. A migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL; it holds nothing. The refuter agreed. Question kept
    on the card: who signs the policies contract''s activation. Copy in use 0xd443c8dbcdf837653a626eaf7cb77c81b5708fdc
    (same clone code, 338.08 USDC) is listed on the task. A candidate.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault bytecode recovers each signature via precompile 1 and matches it against getPolicy's six signers (threshold 6), with no 1271; registry lines 380-429 allow only new policies and deactivation."
  claims: "0078081a33e472ee5f168a9726e6d6ef02eae658a9ad20feaf67e4ffe51cce9f"
related: []
---

## What happens

This vault moves tokens when the approvers of an active policy sign with ECDSA; its policy needs all six of them. An approver whose account moves to real code stops counting, and transfers under that policy stop; an EIP-7702 delegation keeps working. It holds nothing at the block.

## Evidence

- [The vault's code](https://etherscan.io/address/0x7d4b4dedf6a05ce465a9430248c8a6c7e3ab2a7e#code) recovers each approver's signature with ECDSA and has no ERC-1271 path.
- [A 2.5 USDC transfer](https://etherscan.io/tx/0xf9367dc37111f3e5d865090d710fa1f276f187052c427db10ab694a388a56689) went out of this vault under its six-approver policy.
- [The registry](https://eth.blockscout.com/address/0x55fb7c83429160bf82fd4f2357d277f30c23c82f?tab=contract) cannot edit a policy's approvers, but takes new policies and deactivations from its policies contract.

## Reviewer notes

### Mechanism

The clone stores a registry (state()) and clientId; executeTransfer (0x5d36d2d6) reads its policy from the registry's getPolicy(clientId, policyId), requires it active with enough signatures, then recovers each signature with the ECDSA precompile (all gas) and requires the recovered addresses, ascending, to be the policy's signers. executeTransaction (0x191ebf14) checks signatures the same way. Lead: a vault template with this logic and EIP-712 domain cofund-signer/1.0.0 sits in Cofund's verified sponsor-guard bundle; this deployed code was judged from bytecode. The registry (verified) stores a policy's signers on activatePolicy and accepts activatePolicy and deactivatePolicy only from helperContracts["policies"] (now 0xd3f542cc, unverified), which activated other clients' policies at blocks 26,015,454 and 26,018,658. This client's policy c456dce6-... is active: six signers, threshold 6, cap 2.5 USDC; all six have no code, and one of them is the client's only active admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 188 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: selector 0x1626ba7e is absent; the only recovery is the precompile call.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: a direct call that moves tokens without the signers' signatures: both entry points check the policy's signatures whoever calls.
- Ruled out: an unused implementation: this clone is initialized (clientId and state set) and sent a transfer in block 25,927,446.
- Ruled out: a signature another party holds and acts on later: signatures are consumed at once in the transfer they authorize.
- Ruled out: the family's replay (tx 0x604520..., block 26,400,708) runs on clone 0xd443c8db, not this address: not cited.
- Ruled out: other copies in use: 0xd443c8dbcdf837653a626eaf7cb77c81b5708fdc runs this code, holds 338.08 USDC and was called at block 26,400,708; a row of its own.

### Questions

- Whose signature does the policies contract 0xd3f542cc (unverified) check before activating a policy? It asks one ECDSA signature per activation, and this client's only active admin is one of the six approvers; if it is that admin's own signature, only that admin can replace the policy before migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
