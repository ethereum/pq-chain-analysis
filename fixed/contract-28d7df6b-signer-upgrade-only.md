---
id: contract-28d7df6b-signer-upgrade-only
format: 2
title: Smart account locks if its owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  code: bytecode
  code_url: https://etherscan.io/address/0x28d7df6b5ba362d23bc44250ffb87e335d05299f#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before the owner key's account takes real code, upgrade this account to code that can replace its owner,
  or move its funds out.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff908116911614
  says: the recovered address is compared with the owner stored in slot 1 (shifted past the two Initializable bytes)
  for:
  - evidence-1
  - justification
  - what
- id: owner
  storage: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  slot: 1
  is: '0x00000000000000000000f36aab2bd7466f8cf276faf10fdbeb924b7d438a0001'
  says: the account is initialized and its owner is 0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a
  for:
  - action
  - what
  - whose
- id: owner-eoa
  code: '0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a'
  is: empty
  says: the owner is an account without code at the block
  for:
  - whose
- id: impl
  storage: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  says: the proxy runs the implementation 0xc19640f7
  for:
  - evidence-2
- id: exec-owner
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  fn: execute(address,uint256,bytes)()
  args:
  - '0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a'
  - 0
  - 0x
  from: '0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a'
  reverts_with: '0x7ea4b59f'
  says: the owner cannot call execute directly; only the EntryPoint can
  for:
  - evidence-1
  - what
- id: upgrade-owner
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  fn: upgradeTo(address)()
  args:
  - '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a'
  reverts_with: '0xedccfee7'
  says: upgradeTo refuses a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-ep
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  data: '0xb61d27f600000000000000000000000028d7df6b5ba362d23bc44250ffb87e335d05299f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000c19640f7f8c8df37df43894a38cf87c3dc97f0ec00000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: 'execute from the EntryPoint, calling the account''s own upgradeTo, succeeds: an upgrade runs through a
    validated user operation'
  for:
  - action
  - evidence-2
  - justification
- id: init
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  fn: initialize(address)()
  args:
  - '0xf36aab2bd7466f8cf276faf10fdbeb924b7d438a'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize, which writes the owner, cannot run again
  for:
  - justification
- id: no-setter-1
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - justification
- id: no-setter-2
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: setOwner(address)
  absent: true
  says: the implementation has no setOwner
  for:
  - justification
- id: no-1271
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  is: 103149022068403
  says: the account holds 0.000103 ETH
  for:
  - what
  - whose
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  is: 41044321056266
  says: the account has 0.000041 ETH deposited at the EntryPoint
  for:
  - what
- id: used
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  fn: getNonce()(uint256)
  is: 2
  says: 'the account''s EntryPoint nonce is 2: it has run user operations'
  for:
  - notes
- id: validate-sel
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0x28d7df6b5ba362d23bc44250ffb87e335d05299f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-28d7df6b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): accepts operations only on an ECDSA signature
    of the stored owner 0xf36aab2b; owner written only by initialize (cannot rerun), other setters self-call only;
    owner cannot move the ETH or EntryPoint deposit directly and has no split-pay allowance. Old HIGH replaced by
    INFORMATIONAL, funds-locked. Candidate. PQ-17. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): accepts operations only on an ECDSA signature of the stored owner 0xf36aab2b; owner written only by initialize (cannot rerun), other sett..."
  claims: "59efefca2118b6835a94b284beb98351e1247b708f738017b84e1e077c249655"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "b0410b51ed15aa428498ee4144106e43a58c96975999a521cc4c34906b0ddbd9"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute and executeBatch take only the EntryPoint, withdrawals and upgrades only the account itself, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "f905b7ea972de5296c6d103ee674199ba904b7c307cc864c3f8aef7b62123faa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This ERC-4337 smart account accepts a user operation only when ECDSA recovers its stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The [account's code](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) compares the recovered address with the stored owner, and refuses a direct call from the owner.
- The [account](https://etherscan.io/address/0x28d7df6b5ba362d23bc44250ffb87e335d05299f) upgrades only through a call to itself, which needs a user operation its owner signs.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation (unverified, read from bytecode and a decompiler) is a UUPS ERC-4337 account bound to EntryPoint 0x5ff137d4. validateUserOp hashes the operation, recovers the signer with the ecrecover precompile (forwarding all gas, offset 0x2a48) and compares it with the owner held in storage slot 1 above the two Initializable bytes (offset 0x2339); a mismatch returns 1, a failed validation. execute and executeBatch accept only the EntryPoint (ACCOUNT__NOTENTRYPOINT); upgradeTo, withdrawDepositTo and the settings functions accept only the account itself (ACCOUNT__NOTOWNER), so every change goes through a user operation the owner signs. The owner is written only by initialize, which cannot run again. No transferOwnership, setOwner or changeOwner selector exists. Under EIP-8151, once the owner's account has real code the recovery returns nothing and no operation validates, so the owner cannot upgrade, withdraw the deposit or move ETH. The owner can prevent this by signing, before migrating, an operation that upgrades the account to code that can replace the owner or asks it through ERC-1271, or that moves the funds out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the selector 0x1626ba7e does not appear in the implementation's bytecode.
- Ruled out: a setter that replaces the owner: no transferOwnership, setOwner or changeOwner selector, and initialize reverts as already initialized.
- Ruled out: a direct path for the owner: execute from the owner reverts with ACCOUNT__NOTENTRYPOINT and upgradeTo from the owner reverts with ACCOUNT__NOTOWNER.
- Ruled out: an unused address: the account is initialized with an owner and its EntryPoint nonce is 2, so it has run user operations.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL at offset 0x2a47).
- Ruled out: pullSplitPay lets an address the owner approved earlier pull an approved amount (decompiler reading); it is not an exit for the owner and is not cited on the card.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
