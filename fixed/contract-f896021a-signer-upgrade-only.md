---
id: contract-f896021a-signer-upgrade-only
format: 2
title: Smart account locks if its single owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0'
  code: bytecode
  code_url: https://etherscan.io/address/0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Upgrade the account to a new signer, or move its assets out, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461236b57
  says: the recovered address is compared with the owner stored in slot 1 (shifted past the Initializable bytes)
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the operation hash is signed as an Ethereum Signed Message, an ECDSA signature
  for:
  - what
- id: epguard
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161461196a57
  says: execute's body requires the caller to be the entry point, with no owner alternative
  for:
  - evidence-2
  - justification
  - what
- id: selfguard
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b333014610c5a576040517fedccfee7
  says: the upgrade authorisation requires the account itself as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: upgradeToAndCall(address,bytes)
  says: the account has an upgrade function
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - evidence-1
  - what
- id: noxfer
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: transferOwnership(address)
  absent: true
  says: no owner-transfer function
  for:
  - notes
- id: owner
  storage: '0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0'
  slot: '0x1'
  is: '0x00000000000000000000b688ff8cfd66f41df89d84b0653551d12f81488f0001'
  says: the owner is 0xb688ff8c and the account is initialized
  for:
  - action
  - evidence-1
  - justification
  - whose
- id: ownercode
  code: '0xb688ff8cfd66f41df89d84b0653551d12f81488f'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ep
  call: '0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
  - whose
- id: used
  call: '0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0'
  fn: getNonce()(uint256)
  is: '3'
  says: the account has run three operations
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf896021a038b952ef5d41fd1e886dbd1c5b91cd0'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: pull-dispatch
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 63aef814a7146104aa57
  says: the dispatcher routes pullSplitPay(address,uint256) to its body with no entry-point check in between
  for:
  - what
- id: pull-caller-slot6
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b336000908152600660205260409020548015
  says: pullSplitPay's body starts by reading the allowance of msg.sender in the mapping at slot 6, not by checking
    a signature or the entry point
  for:
  - what
- id: pull-ethcall
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 85169084908381818185875af1
  says: pullSplitPay then sends the requested ETH amount to the given address with a CALL
  for:
  - what
- id: validate-sel
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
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
- who: r-f896021a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''nothing can run'' is false: pullSplitPay still lets addresses the owner granted a split-pay
    allowance pull ETH up to it without any signature; the card should say only the owner-signed path (operations,
    upgrade) stops, while pre-granted split-pay allowances can still be pulled (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account (unverified, bytecode): operations only through the entry point on an ECDSA signature
    of the stored owner 0xb688ff8c; no ERC-1271, no transferOwnership; only an owner-signed self-upgrade replaces
    it. Refuter objected that ''nothing can run'' omits pullSplitPay, which any address with an existing split-pay
    allowance can call: corrected by the reader, with checks added. 0 ETH. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account (unverified, bytecode): operations only through the entry point on an ECDSA signature of the stored owner 0xb688ff8c; no ERC-1271, no transferOwnership; only an owner-signed self-u..."
  claims: "482a5dfde3d06453baaeb5844872325847d707b5abbc00603fbfb089bf332e12"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "c8be1a8afcf8e40529845cffe3903dcefaf1e9db519a183ff7eef3cdc404ad19"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature with all gas and compares it with the stored owner; no ERC-1271 selector, execute's guard compares the caller with the EntryPoint only, upgrades pass a self-only authorisation, the owner write sits in the spent initializer, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "766d65ac8ef38e02b4ea01272614aad8c5a7511acdb6ec241fb434cddf7cf7b0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This ERC-4337 smart account runs operations only when its stored owner signs with ECDSA. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the funds locked.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) recovers the signer with ECDSA and compares it with the stored owner; there is no ERC-1271 path.
- [execute](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) accepts only the entry point as caller, and upgrades only the account itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0xc19640f7 (an extended eth-infinitism SimpleAccount for EntryPoint v0.6 0x5ff137d4, with split-pay, group and auto-saving functions). validateUserOp (0x3a871cdd) requires the entry point as caller, hashes the operation with the Ethereum Signed Message prefix, recovers it with OpenZeppelin ECDSA (staticcall to precompile 1 forwarding all gas, at 0x2a47) and compares the result with the owner stored in slot 1 above the Initializable bytes (0x2339-0x2361); a mismatch returns 1 (signature failure). execute (0xb61d27f6, body at 0x18fb) and executeBatch revert with 0x7ea4b59f unless the caller is the entry point; there is no direct owner path. upgradeTo and upgradeToAndCall pass _authorizeUpgrade at 0x1f72, which requires msg.sender == address(this), so an upgrade needs a signed operation. The owner is written only by initialize, which is already used (slot 1 low byte 1). The owner 0xb688ff8c is an account with no code and nonce 0 at the block (a 4337 owner signs off chain; never having sent a transaction, it is presumed live). The account has used entry point nonce 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: rotate-signer-before-migrating: no owner setter; selectors transferOwnership (0xf2fde38b) and owner() (0x8da5cb5b) are absent, and the owner slot is written only by initialize, already initialized (slot 1).
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature (0x1626ba7e) is absent from the code.
- Ruled out: a direct owner call like SimpleAccount's _requireFromEntryPointOrOwner: execute's guard at 0x18fb compares the caller with the entry point only.
- Ruled out: a fixed gas amount for the recovery: the staticcall at 0x2a48 forwards GAS.
- Ruled out: pullSplitPay (0xaef814a7) is callable by others, but heimdall's reading shows it limited to amounts the account itself granted through acceptSplitPay (self-only); it is not an owner exit and was not used on the card.
- Ruled out: holdings: 0 ETH at the block and 0 entry point deposit; the account's value is $0, so the card states no amount.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
