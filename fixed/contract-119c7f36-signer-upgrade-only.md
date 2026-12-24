---
id: contract-119c7f36-signer-upgrade-only
format: 2
title: Smart account stops working if its owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  code: bytecode
  code_url: https://etherscan.io/address/0x119c7f361137bf56227f5b73af68f49874033bb1#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before the owner key's account takes real code, use that key to upgrade this account to code with a new
  signer, or move its funds out.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  says: the account is an ERC-1967 proxy that runs implementation 0xc19640f7
  for:
  - what
- id: owner-slot
  storage: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  slot: '0x1'
  is: '0x000000000000000000005c1ee558c6945e8a57e5052b267a99fa0c5247d00001'
  says: slot 1 holds the initialized flag and, above two bytes, the owner 0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0
  for:
  - action
  - admin
  - evidence-1
  - what
  - whose
- id: ecdsa-prefix
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the user operation hash is wrapped in the Ethereum Signed Message prefix before ECDSA recovery
  for:
  - what
- id: owner-compare
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461236b57
  says: the recovered address is compared with the owner read from slot 1 shifted by two bytes; a mismatch returns
    validation failure
  for:
  - admin
  - evidence-1
  - justification
  - what
  - whose
- id: owner-write
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 600180547fffffffffffffffffffff0000000000000000000000000000000000000000ffff166201000073ffffffffffffffffffffffffffffffffffffffff84811682029290921792839055
  says: the store of the owner field of slot 1, which sits in initialize
  for:
  - what
- id: init-done
  call: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  fn: initialize(address)()
  args:
  - '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, so the owner cannot be set that way
  for:
  - what
- id: no-1271
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-bytes
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: ep-guard
  call: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
  - 0
  - 0x
  from: '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
  reverts_with: '0x7ea4b59f'
  says: execute refuses a direct call, even from the owner; it accepts the EntryPoint
  for:
  - evidence-2
  - what
  - whose
- id: self-guard
  call: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  fn: upgradeTo(address)()
  args:
  - '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
  reverts_with: '0xedccfee7'
  says: upgradeTo refuses the owner calling directly (ACCOUNT__NOTOWNER)
  for:
  - action
  - admin
  - evidence-2
  - what
- id: self-upgrade
  call: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  data: '0x3659cfe6000000000000000000000000c19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0x119c7f361137bf56227f5b73af68f49874033bb1'
  is: 0x
  says: upgradeTo succeeds when the account calls itself, as it does in an operation the owner signs
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x119c7f361137bf56227f5b73af68f49874033bb1'
  - 0
  is: 2
  says: two user operations of this account have run
  for:
  - notes
- id: owner-code
  code: '0x5c1ee558c6945e8a57e5052b267a99fa0c5247d0'
  is: empty
  says: the owner is an account without code at the block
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
  call: '0x119c7f361137bf56227f5b73af68f49874033bb1'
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
- who: r-119c7f36, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): accepts operations only when ECDSA recovers
    the owner in slot 1 (no code, signs via EntryPoint, nonce 2); no ERC-1271, no owner setter (initialize reverts);
    only a self-call upgrade the owner signs changes it. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): accepts operations only when ECDSA recovers the owner in slot 1 (no code, signs via EntryPoint, nonce 2); no ERC-1271, no owner setter (i..."
  claims: "2f1c34b6c0ba72c046ca6556a9580f5b52c6002806b67f6287869bb58bc55a78"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "95a80cbc3bd777f89f5054c9a83917388992dd9163371113acd5cf188751d3f9"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature with all gas and compares it with the stored owner; no ERC-1271 selector, execute is EntryPoint-only, settings and upgrades self-only, the owner write sits in the spent initializer, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "6e82822d93707fc0efc4d34dc4fbea6e03eaa4747ee4b9c9ac97f32f70757d61"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This smart account runs EntryPoint operations only when ECDSA recovers its stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The [account code](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) compares the recovered signer with the owner stored at initialization and has no ERC-1271 path.
- The [account](https://etherscan.io/address/0x119c7f361137bf56227f5b73af68f49874033bb1) accepts an upgrade only from itself, so through an operation its owner signs.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names 0xc19640f7 (unverified, an ERC-4337 v0.6 account with savings, split-pay and group features). validateUserOp (0x3a871cdd) accepts calls from EntryPoint 0x5ff137d4 only, hashes the userOpHash with the Ethereum Signed Message prefix (offset 0x22bd), recovers it with ECDSA through the ecrecover precompile with all gas (0x2a48), and compares the result with the owner held in storage slot 1 above two bytes of Initializable flags (offset 0x2339); a mismatch returns 1, signature validation failed. The owner field of slot 1 is written at one place (offset 0x24eb), in initialize, which reverts now because the account is initialized. execute and executeBatch revert with 0x7ea4b59f unless the caller is the EntryPoint; upgradeTo and the other configuration functions revert with ACCOUNT__NOTOWNER (0xedccfee7) unless the caller is the account itself, so the owner reaches them only through a signed operation that calls execute on the account. An eth_call of upgradeTo from the account itself succeeds at the block. Under EIP-8151 an owner whose account has real code recovers to nothing, validateUserOp returns failure, and no operation, upgrade or withdrawal can run; an owner with an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a setter for the owner (setOwner, transferOwnership, setSigner or similar): no such selector is in the dispatcher, and the only store to the owner field is in initialize, which reverts as already initialized; so the row stays signer-upgrade-only, not rotate-signer-before-migrating.
- Ruled out: a direct call by the owner: execute from the owner reverts with 0x7ea4b59f, and upgradeTo from the owner reverts with 0xedccfee7.
- Ruled out: a fixed gas amount for the recovery: the ecrecover staticcall forwards GAS (offset 0x2a47), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused address: the EntryPoint nonce of this account is 2, so two operations ran; it holds 0.000342 ETH and an EntryPoint deposit of 61,560,755,268,657 wei.
- Ruled out: other copies: the dossier lists none, and other proxies of implementation 0xc19640f7 could be found only from logs, which this review did not read.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
