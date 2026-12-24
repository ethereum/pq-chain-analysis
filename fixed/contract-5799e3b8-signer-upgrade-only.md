---
id: contract-5799e3b8-signer-upgrade-only
format: 2
title: Smart account locks if its owner key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5799e3b83c74fa088884831ca6379a89254649a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x5799e3b83c74fa088884831ca6379a89254649a5#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Upgrade this account to code that accepts a new owner, or move its ETH out, before the owner key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: exec-ep
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161461196a57
  says: execute continues only when the caller is the EntryPoint 0x5ff137d4, and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch-ep
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614610cf257
  says: executeBatch continues only when the caller is the EntryPoint
  for:
  - evidence-2
  - what
- id: owner-cmp
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60015462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461236b57
  says: the signature check compares the recovered address with the owner stored in slot 1 and fails otherwise
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - what
- id: upgrade-self
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 333014610c5a576040517fedccfee7
  says: the upgrade authorisation passes only when the caller is the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: impl-slot
  storage: '0x5799e3b83c74fa088884831ca6379a89254649a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  says: the proxy runs the account code at 0xc19640f7
  for:
  - notes
- id: owner-slot
  storage: '0x5799e3b83c74fa088884831ca6379a89254649a5'
  slot: '0x1'
  is: '0x00000000000000000000915ec3ee435eed1cdcbd1d407f7bc424c68bcf9c0001'
  says: the account is initialized and its owner is 0x915ec3ee435eed1cdcbd1d407f7bc424c68bcf9c
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: '0x915ec3ee435eed1cdcbd1d407f7bc424c68bcf9c'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - evidence-1
  - whose
- id: owner-nonce
  nonce: '0x915ec3ee435eed1cdcbd1d407f7bc424c68bcf9c'
  is: 0
  says: the owner key has sent no transaction itself; it signs operations
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x5799e3b83c74fa088884831ca6379a89254649a5'
  - 0
  is: 2
  says: the EntryPoint has run two operations of this account, each signed by the owner key
  for:
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5799e3b83c74fa088884831ca6379a89254649a5'
  is: 233233204420088
  says: the account holds about 0.000233 ETH
  for:
  - what
  - whose
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5799e3b83c74fa088884831ca6379a89254649a5'
  is: 53060657842583
  says: the account has about 0.000053 ETH deposited at the EntryPoint
  for:
  - what
- id: pull-split-exists
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: aef814a7
  says: the pullSplitPay(address,uint256) selector is in the implementation
  for:
  - what
- id: split-owner-zero
  call: '0x5799e3b83c74fa088884831ca6379a89254649a5'
  fn: getSplitPay(address)(uint256)
  args:
  - '0x915ec3ee435eed1cdcbd1d407f7bc424c68bcf9c'
  is: 0
  says: the owner key has no split-pay allowance
  for:
  - what
- id: split-ep-zero
  call: '0x5799e3b83c74fa088884831ca6379a89254649a5'
  fn: getSplitPay(address)(uint256)
  args:
  - '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0
  says: the EntryPoint has no split-pay allowance
  for:
  - what
- id: validate-sel
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0x5799e3b83c74fa088884831ca6379a89254649a5'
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
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): calls only from the EntryPoint on an
    ECDSA signature of one stored owner (0x915ec3ee, signs via EntryPoint nonce 2); no ERC-1271, no owner setter;
    only a self-call upgrade the owner signs replaces it. Refuter (unsure) objected that ''ETH stuck'' omits pullSplitPay:
    corrected by the reader to say only an address approved for split-pay can pull its share (owner and EntryPoint
    allowances read 0), with checks added. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy to unverified 0xc19640f7 (bytecode): calls only from the EntryPoint on an ECDSA signature of one stored owner (0x915ec3ee, signs via EntryPoint nonce 2); no ERC-1271, no owne..."
  claims: "d9b754e1de369ade50124dcc8dba3b6458c2d7e1efbc71f6a895482446a08272"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "a46025985b78c79395d3ef0b6c23ad39f2ce0edd6ac535ff2acf3b8ea141d435"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature with all gas and compares it with the stored owner; no ERC-1271 selector, execute and executeBatch take only the EntryPoint, upgrades and every state-changing account function take only the account itself, the owner write sits in the spent initializer, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "e2114a8b203ff2af09c380e0084f6deaf1408f562e1998ba962dde486457fc32"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This ERC-4337 account runs calls only from the EntryPoint on an ECDSA signature of its stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The [account code](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) compares the recovered signer with its stored owner, an account with no code that has signed two operations.
- In the [account code](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code), execute takes calls only from the EntryPoint and upgradeTo only from the account itself.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names the implementation 0xc19640f7 (unverified, read from bytecode). validateUserOp (0x3a871cdd) requires the EntryPoint v0.6 as caller, hashes the userOpHash with the Ethereum signed-message prefix, recovers it with ECDSA (staticcall to the precompile forwarding all gas, so no fixed gas amount) and returns 1 (failed) unless the result equals the owner held in slot 1 at offset 2. execute (0xb61d27f6) and executeBatch (0x47e1da2a) require msg.sender == EntryPoint. upgradeTo and upgradeToAndCall (UUPS) and every other state-changing account function (withdrawDepositTo, addDeposit, setAutoSaving, group and split-pay functions) require msg.sender == address(this), so they run only inside an operation the owner signed. The only write to the owner field is in initialize, behind the OpenZeppelin initializer, and slot 1 shows the account initialized (version 1). The owner 0x915ec3ee…9c has no code and nonce 0; the EntryPoint nonce of the account is 2, so the key has signed operations. At the block the account holds about 0.000233 ETH and has about 0.000053 ETH deposited at the EntryPoint, withdrawable only through withdrawDepositTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: the implementation holds neither isValidSignature selector, and the recovered address is compared directly with the stored owner.
- Ruled out: a direct path for the owner: the bytecode reads the owner field only in the signature check; execute and executeBatch accept only the EntryPoint, and upgrades only the account itself.
- Ruled out: a setter that replaces the owner: the only store into the owner field is in initialize, and the initializer is spent (slot 1 low byte is 1); so this is not a rotate-signer row.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS, so EIP-8151's price does not break it by itself.
- Ruled out: a dormant or closed path: nothing pauses validateUserOp, and the EntryPoint nonce of 2 shows the path in use.
- Ruled out: other copies: the dossier lists none, and finding other proxies of this implementation needs log scans this review cannot run.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
