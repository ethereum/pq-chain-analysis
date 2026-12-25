---
id: contract-61d89508-signer-upgrade-only
format: 2
title: Smart account locks if its one owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  code: bytecode
  code_url: https://etherscan.io/address/0x61d895084594df523ca7df5b4d14642c0b17dcff#code
  proxy_of: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  copies: 13
  family: 69fedfd0054f5eaf60711b61796c59da
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Upgrade the account, by an operation the owner key signs, to logic with a new owner before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  has: 60015462010000900473ffffffffffffffffffffffffffffffffffffffff9081169116146112e75760019150
  says: the recovered address is compared with the owner in slot 1 (bits 16 to 175); a mismatch returns 1, signature
    validation failed
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ep-const
  bytecode: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  has: 7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789
  says: the code names the ERC-4337 EntryPoint v0.6
  for:
  - what
- id: owner-slot
  storage: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  slot: '0x1'
  is: '0x00000000000000000000c2eb9b46ce74b8130b9dde86b5da47c74043313b0001'
  says: the owner key stored at setup is 0xc2eb9b46ce74b8130b9dde86b5da47c74043313b
  for:
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0xc2eb9b46ce74b8130b9dde86b5da47c74043313b'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - evidence-2
- id: init-done
  call: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  fn: initialize(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the only function that writes the owner is already used and cannot run again
  for:
  - what
- id: upgrade-sel
  selector: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  fn: upgradeTo(address)
  says: the account code has upgradeTo
  for:
  - action
- id: upgrade-self
  call: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  fn: upgradeTo(address)()
  args:
  - '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  from: '0xc2eb9b46ce74b8130b9dde86b5da47c74043313b'
  reverts_with: '0xedccfee7'
  says: upgradeTo refuses any caller but the account itself, the owner included
  for:
  - action
  - justification
  - what
- id: exec-ep
  call: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  fn: execute(address,uint256,bytes)()
  args:
  - '0xc2eb9b46ce74b8130b9dde86b5da47c74043313b'
  - 0
  - 0x
  from: '0xc2eb9b46ce74b8130b9dde86b5da47c74043313b'
  reverts_with: '0x7ea4b59f'
  says: execute refuses the owner calling directly; only the EntryPoint may call it
  for:
  - action
  - what
- id: exec-call
  bytecode: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  has: 5b60006040518083038185875af1
  says: execute makes a general call with value and data, so a signed operation can call the account's own upgradeTo
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61d895084594df523ca7df5b4d14642c0b17dcff'
  is: '441211988969874'
  says: the account holds 0.000441 ETH
  for:
  - what
  - whose
- id: tx-ok
  tx: '0x126e9d6ea20f8452707514f98f8927bbf79a9c918f500e370384f6ae0d165489'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundler's handleOps to the EntryPoint succeeded
  for:
  - evidence-2
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 25926855
  to: 25926855
  has: 61d895084594df523ca7df5b4d14642c0b17dcff
  says: the EntryPoint logged a user operation of this account in that block
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0x61d895084594df523ca7df5b4d14642c0b17dcff'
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
reviews:
- who: r-61d89508, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x61d89508 is an unverified ERC-4337 smart account whose single stored
    ECDSA owner 0xc2eb..313b is written only by initialize and can be replaced only by an upgrade that same key
    signs (shown working by the account''s own deployment, which upgraded through the signed EntryPoint path); no
    isValidSignature, and execute refuses the owner calling directly. If the owner''s account takes real code the
    account locks: PQ-17, INFORMATIONAL, funds-locked. The pull allowances in slot 6 could not be listed and stay
    an open question, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: validateUserOp compares ecrecover with the slot-1 owner, whose only write is initialize (0x1472, already run); upgradeTo is self-only via EntryPoint execute"
  claims: "1736c44d842748737ee62d0d7dbac55f8e96036157217d7a6dd81f2540082f63"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "6556eee07e1835045360bcff9f2498f3a17b177791d7e2897dffe74fc8db332a"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block, including the account's single bundled operation (EntryPoint nonce 1) whose recovery returns the stored owner. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the owner bits in slot 1; no ERC-1271 branch, execute takes only the EntryPoint, upgradeTo only the account itself, and the owner has no setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "1b76983ca8902da6010cb72624600f6d3213a5d381a607b092608509a110b2e2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This ERC-4337 smart account accepts an operation only if ECDSA recovers the owner key set at setup. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The [account code](https://etherscan.io/address/0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc#code) recovers each operation's signer and fails validation unless it equals the stored owner.
- The owner key [0xc2eb…313b](https://etherscan.io/address/0xc2eb9b46ce74b8130b9dde86b5da47c74043313b) has no code; a [bundled operation](https://etherscan.io/tx/0x126e9d6ea20f8452707514f98f8927bbf79a9c918f500e370384f6ae0d165489) of this account ran on 2026-09-30.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code 0x94f5…bbcc. validateUserOp (0x3a871cdd) requires the EntryPoint 0x5ff1…2789 as caller, hashes the operation, recovers the signer with the ecrecover precompile (all gas forwarded, code offset 0x19ba) and compares it with the owner in slot 1, bits 16-175 (offset 0x12b6): equal returns 0, else 1 (signature validation failed). execute (0xb61d27f6) is callable only by the EntryPoint and makes a general call with value and data, so the owner can call the account's own upgradeTo/upgradeToAndCall, which require msg.sender to be the account. The only write of the owner bits is in initialize (offset 0x1472), and initialize reverts as already initialized. The owner is 0xc2eb…313b, an address with no code and nonce 0 (it signs operations a bundler sends).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: validation only compares the recovered address with the stored owner (offset 0x12b6).
- Ruled out: a direct call by the owner: execute from the owner reverts 0x7ea4b59f (not the EntryPoint) and upgradeTo from the owner reverts 0xedccfee7 (not self).
- Ruled out: a fixed gas amount to the precompile: the staticcall forwards GAS. No replay is listed for this code, so a tight verification gas limit a user signed is not tested here.
- Ruled out: a key setter: initialize is the only writer of the owner and is already used; the other self-only functions (0x963bfbd4, 0xc5b1ed12) set the pull allowances in slot 6, not the owner.
- Ruled out: 12 other addresses run this code (row note); this card is this address only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: the pull-allowance question answered: allowances are written only by the two self-only functions, and the account's single EntryPoint operation (nonce 1, tx 0x126e9d6e) only sent 0.00027 ETH out and called upgradeTo on itself, so no allowance was ever granted and none can hold.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
