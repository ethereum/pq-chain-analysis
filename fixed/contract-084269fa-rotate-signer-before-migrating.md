---
id: contract-084269fa-rotate-signer-before-migrating
format: 2
title: Hashflow pool quote signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the factory can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  code: bytecode
  code_url: https://etherscan.io/address/0x084269fa6439c3c259fa45b87a682a477ccb6868#code
  copies: 2
  family: 03c66ac1c569f7be5cf8ce8e1ef202be
  upgradeable: 'no'
value:
  usd: 672
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new quote signer through the factory's updateSigner before moving the current signer's account
  to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: 'the pool reverts with ''HashflowPool: Invalid signer'' when the recovered address is not the stored signer'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  fn: getSigner()(address)
  args: []
  is: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  says: the stored quote signer
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: setter
  selector: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  fn: updateSigner(address)
  says: the pool has a function that replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: factory
  storage: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  slot: '0xd'
  is: '0x00000000000000000000000099b314cbce1c8c24a7cc63445bbcb41bd4a15bec'
  says: the pool's factory, the caller its updateSigner requires; the pool flag byte above it is zero (private)
  for:
  - evidence-2
- id: factorysel
  selector: '0x99b314cbce1c8c24a7cc63445bbcb41bd4a15bec'
  fn: updateSigner(address)
  says: the factory has an updateSigner function
  for:
  - action
  - evidence-2
  - justification
- id: pools
  call: '0x99b314cbce1c8c24a7cc63445bbcb41bd4a15bec'
  data: '0x5c39f4670000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000084269fa6439c3c259fa45b87a682a477ccb6868'
  says: the factory lists this pool under the operations account 0x2150dd46
  for:
  - action
  - evidence-2
- id: router
  call: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  data: '0xc332771b0000000000000000000000009d4fc735e1a596420d24a266b7b5402fe4ec153c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a router (0x9d4fc735) is authorized to trade with the pool at the block
  for:
  - what
- id: private
  call: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  data: '0x5cae4a88'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool is private (its public flag is off)
  for:
  - what
  - whose
- id: withdraw
  bytecode: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  has: 48617368666c6f77506f6f6c3a2054686973206f7065726174696f6e2063616e6e6f7420626520706572666f726d6564206f6e2061207075626c696320706f6f6c
  says: withdrawals run only on a private pool, by the operations account
  for:
  - whose
- id: name
  call: '0x084269fa6439c3c259fa45b87a682a477ccb6868'
  fn: getPoolName()(string)
  args: []
  is: HashPrime0
  says: the pool's name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-084269fa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the pool is dormant (no transaction in 90 days, last quote recovered at block 12,501,376
    in 2021); the notice must state the dormancy, e.g. ''The pool has not traded since 2021, but its router is still
    authorized.'''
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Private Hashflow pool HashPrime0 (unverified, read from bytecode and a decompile): a trade needs
    a quote signed by the stored signer 0xbc9c…0fb4, no ERC-1271; the factory''s updateSigner replaces it for the
    pool''s operations account. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on unverified code. The refuter''s
    objection (say the pool has not traded since 2021) is not taken: no check on the card''s block backs that without
    a wide log read, and its router is still authorized.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks re-run at the block (signer revert string, stored EOA signer, factory-only updateSigner, factory lists the pool, router authorized, private pool); PQ-17 INFORMATIONAL with liveness impact and a factory rotation action follow the migration-notice rules."
  claims: "fac23a2d16e530d01ebdcca9df78a2117e8ba081cf44c994d68886fe94212ae0"
related: []
---

## What happens

This private Hashflow pool trades on quotes that an authorized router passes in, each signed with ECDSA by one stored signer key. If that signer's account takes real code, its quotes stop verifying and the pool stops trading; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0x084269fa6439c3c259fa45b87a682a477ccb6868#code) rejects a quote whose recovered address is not the stored signer.
- The [factory](https://etherscan.io/address/0x99b314cbce1c8c24a7cc63445bbcb41bd4a15bec#code) is the only caller the pool's updateSigner accepts, and it lists this pool under the pool's operations account.

## Reviewer notes

### Mechanism

Decompiled: the two quote-trade functions (selectors 0x8b1c299a, 0x6161551a) require msg.sender to be an authorized router, recover the quote signature with ECDSA (OpenZeppelin checks), and require the recovered address to equal the signer in slot 11 (getSigner), else revert 'HashflowPool: Invalid signer'. updateSigner(address) on the pool requires msg.sender to be the factory (slot 13), else 'Deployer must be factory address'. The factory has its own updateSigner(address), which per the decompile emits signerUpdated(msg.sender, signer) and forwards the call to the pools listed under msg.sender; getPools(operations account) returns this pool. The operations account (slot 12) is an EOA with 986 transactions and withdraws the private pool's reserves directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the trade functions compare only the recovered address with the stored signer (decompile).
- Ruled out: a fixed gas amount for the recovery: the scanner saw none, and the decompile shows a plain precompile call.
- Ruled out: an unset key: the stored signer is a nonzero account with no code and nonce 0, presumed live.
- Ruled out: a removal for being unused: a router is still authorized at the block; the recoveries on record end at block 12,501,376 (2021), with no call in the 90 days to the block (dossier lead).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
