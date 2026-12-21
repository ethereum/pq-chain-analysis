---
id: contract-0433b70f-rotate-signer-before-migrating
format: 2
title: Escrow factory approvers must rotate keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Counts until an approver account takes real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  name: "UniswapV4EscrowFactoryV4"
  code: verified
  code_url: https://etherscan.io/address/0x0433b70f85409a1451a30c3e2c2a8255a6849216#code
  copies: 1
  upgradeable: 'no'
  admin: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  has: 60019060a0016020604051602081039080840390855afa
  says: a signature is recovered with a STATICCALL to the ecrecover precompile (0x01) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  has: 6315e042d360e31b815260040160405180910390fd5b6001600160a01b03811660009081526001602052604090205460ff166128195760405163d417b47760e01b
  says: after the ascending-order check, the recovered address must be flagged in the approver map, else the call
    reverts
  for:
  - evidence-1
  - justification
  - what
- id: createsel
  selector: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  fn: createEscrow(bytes32,address,address,address,address,uint256,bytes[])
  says: the contract has a function that creates escrows
  for:
  - what
- id: no1271a
  bytecode: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no1271b
  bytecode: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: apps
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  fn: approvers()(address[])
  is:
  - '0x23a752FdB2a6d96490bD0D378b1633bE29122DF8'
  - '0x2c641Fc82b734fadA6a7Fb6A1dD21D1fB190714e'
  - '0x73FdeFD463a9020D789DD13577dbCCe442e88d0d'
  - '0x7aB0c85770c8901015E36749B6cF0D375A6F2fcA'
  says: four approvers are listed
  for:
  - evidence-2
  - what
- id: thr
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  fn: approvalsRequired()(uint256)
  is: 3
  says: three approvals are required
  for:
  - evidence-2
  - what
- id: owner
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  fn: owner()(address)
  is: '0x781551402FBa10Bb3dF20A3391DA5AA43d5E65D7'
  says: the owner is 0x7815..5e65d7
  for:
  - justification
- id: rm-ok
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  data: '0x6cf4c88f00000000000000000000000023a752fdb2a6d96490bd0d378b1633be29122df8'
  from: '0x781551402FBa10Bb3dF20A3391DA5AA43d5E65D7'
  is: ''
  says: the owner's removeApprover call succeeds at the block
  for:
  - justification
- id: rm-no
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  data: '0x6cf4c88f00000000000000000000000023a752fdb2a6d96490bd0d378b1633be29122df8'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: another address's removeApprover call reverts with the owner-only error
  for:
  - justification
- id: sch-ok
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  data: '0x64ee8e860000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000002c641fc82b734fada6a7fb6a1dd21d1fb190714e00000000000000000000000073fdefd463a9020d789dd13577dbcce442e88d0d0000000000000000000000007ab0c85770c8901015e36749b6cf0d375a6f2fca'
  from: '0x781551402FBa10Bb3dF20A3391DA5AA43d5E65D7'
  is: ''
  says: the owner's scheduleApprovers call succeeds at the block
  for:
  - notes
- id: sch-no
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  data: '0x64ee8e860000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000002c641fc82b734fada6a7fb6a1dd21d1fb190714e00000000000000000000000073fdefd463a9020d789dd13577dbcce442e88d0d0000000000000000000000007ab0c85770c8901015e36749b6cf0d375a6f2fca'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: another address's scheduleApprovers call reverts with the owner-only error
  for:
  - notes
- id: delay
  call: '0x0433b70f85409a1451a30c3e2c2a8255a6849216'
  fn: GOVERNANCE_DELAY()(uint256)
  is: 172800
  says: a scheduled approver set waits two days
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0433b70f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: removeApprover only removes (no addApprover exists), so replacing a key means scheduleApprovers
    with the 2-day delay; removal alone leaves a 3-of-3 set; what happens: the same approvals also gate sweep, swap
    and forward on every escrow clone (refunds are not gated); the card mentions only creation (the card was edited
    after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Escrow factory approvers must rotate keys before their accounts take real code. The factory creates
    escrows once 3 of its 4 approvers sign, each signature recovered with ECDSA. An approver whose account takes
    real code stops counting; an EIP-7702 delegation keeps working. If two approvers move to real code, no approval
    reaches three. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as
    the reader''s notes, none a failing part: action: removeApprover only removes (no addApprover exists), so replacing
    a key means scheduleApprovers with the 2-day delay; removal alone leaves a 3-of-3 set; what happens: the same
    approvals also gate sweep, swap and forward on every escrow clone (refunds are not gated); the card mentions
    only creation. Reader (overnight rule): action emptied (the refuter found it not backed).'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 approver recovery with no ERC-1271 and a working owner rotation (removeApprover, scheduleApprovers, GOVERNANCE_DELAY) are checked at the block"
  claims: "935f57bf978efec138dde49ee9e61779bce6fb8bc5600d8aa82309bd456afe97"
related: []
---

## What happens

The factory creates escrows once 3 of its 4 approvers sign, each signature recovered with ECDSA. An approver whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two approvers move to real code, no approval reaches three.

## Evidence

- [The contract's code](https://etherscan.io/address/0x0433b70f85409a1451a30c3e2c2a8255a6849216#code) recovers each signature with ECDSA and accepts only listed approvers.
- [The contract](https://etherscan.io/address/0x0433b70f85409a1451a30c3e2c2a8255a6849216#code) lists 4 approvers and requires 3 approvals.

## Reviewer notes

### Mechanism

The code was read from bytecode (heimdall disassembly and decompile). requireApprovals (843cdcd3) and createEscrow (5edea8e4) reach one loop: each signature is recovered with the ecrecover precompile (STATICCALL to 0x01, all gas forwarded; zero result reverts), must be in strictly ascending address order, and the recovered address must be flagged in the approver map (isApprover); fewer than the threshold (slot 2, now 3) reverts. There is no ERC-1271 call: the selectors 1626ba7e and 20c13b0b are absent. The owner (Ownable2Step, a live EOA) replaces approvers: removeApprover at once, or scheduleApprovers then executeApprovers after GOVERNANCE_DELAY (172,800 s); raiseThreshold only raises.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector (1626ba7e, 20c13b0b) in the code; the approvers are EOAs at the block.
- Ruled out: Fixed gas: the recovery forwards all gas (GAS before STATICCALL), so no PQ-14.
- Ruled out: Breaks by itself: nobody has to migrate for anything to fail; the contract holds no ETH or tokens.
- Ruled out: Direct path: no function lets an approver act without a signature.
- Ruled out: Bootstrap: createEscrow is limited to the operator only while the threshold is 0; the operator was set to 0x...dEaD in the one call of the last 90 days (tx 0x9b14f030a5146ceb5dadbca175773713699463d6d897ea074ce349c9bd10d16f), and the threshold is 3.
- Ruled out: Copies: none (family of one address).

### Questions

- Who holds the four approver keys, and which team runs this factory? Not shown by the chain or source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
