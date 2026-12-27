---
id: contract-d99571cc-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  code: decompiled
  code_url: code/0x6c9a002c1f42b2b5aabe0cb6cd86adb8f142e2afa4f03f02b7652b25ce8484f0.sol
  copies: 2
  family: 0f5943ea33595f90fba7ffd75c527dc0
  upgradeable: 'no'
  admin: '0x3a150da906a8f90d054d97187ee897a9ea32d0cd'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Add a new signer with addVerifyingSigner and remove the old one before moving a signer's account to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  has: 60015afa
  says: the code calls the recovery precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix of an ECDSA personal signature
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  has: 16855250600181528284205460ff1615
  says: after the recovery, the recovered address is looked up in the signer map at storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signer
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: verifyingSigners(address)(bool)
  args:
  - '0xe51145830dc729227a63c51a0bffa12c38227bd1'
  is: true
  says: the signer recovered in recent sponsored operations is in the signer list
  for:
  - what
- id: signercode
  code: '0xe51145830dc729227a63c51a0bffa12c38227bd1'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: add
  selector: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: addVerifyingSigner(address)
  says: the code has a function to add a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remove
  selector: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: removeVerifyingSigner(address)
  says: the code has a function to remove a signer
  for:
  - action
  - evidence-3
- id: owner
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: owner()(address)
  is: '0x3a150da906a8f90d054d97187ee897a9ea32d0cd'
  says: the owner who can change the signer list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  nonce: '0x3a150da906a8f90d054d97187ee897a9ea32d0cd'
  min: 3
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
  - justification
  - what
- id: tx
  tx: '0x29eac9cd1df425c2573bc4609d32bc6205ed6f316db4a24897ce8a33035d5ce0'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a user operation bundle sent to EntryPoint v0.6 succeeded
  for:
  - evidence-2
  - what
- id: uop
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - null
  - '0x000000000000000000000000d99571cc34bfc41bf469a8f346db4d32d7e957e1'
  from: 26159332
  to: 26159332
  min: 1
  says: EntryPoint's UserOperationEvent in that block names this address as the paymaster
  for:
  - evidence-2
  - what
- id: deposit
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: getDeposit()(uint256)
  is: 14375548991054186
  says: the paymaster's gas deposit in EntryPoint, which pays for sponsored operations
  for:
  - whose
- id: withdraw
  selector: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: withdrawTo(address,uint256)
  says: the code has a function to withdraw the deposit, owner-only in the decompiled code
  for:
  - whose
- id: validate-sel
  bytecode: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  has: 'f465c77e'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: addVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3a150da906a8f90d054d97187ee897a9ea32d0cd'
  is: []
  says: the owner can add a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: addVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - notes
- id: signer-remove-owner
  call: '0xd99571cc34bfc41bf469a8f346db4d32d7e957e1'
  fn: removeVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3a150da906a8f90d054d97187ee897a9ea32d0cd'
  is: []
  says: the owner can remove a signer with a direct call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-d99571cc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 paymaster in use: it sponsors an operation only when ECDSA recovers a signer
    in its stored list (recovered once, looked up, no ERC-1271 path); the one signer 0xe511...7bd1 has no code and
    nonce 0 (presumed live). Re-rated LOW to INFORMATIONAL, PQ-17: sponsorship stops only if that signer''s account
    takes real code, and the owner, a live account with no code, can add and remove signers first (owner-only from
    decompiled code). Replays of the same code on its other copy pass under EIP-8151 and with a delegated signer,
    failing only with real code at the signer. whose: operator (its gas deposit in EntryPoint, about 0.0144 ETH);
    0 ETH here. Candidate on bytecode. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: prefixed ecrecover, signer map slot 1, no 1271 selector; recent sponsored op logged; owner-only addVerifyingSigner, owner nonce 3"
  claims: "bf2462dee2ad7eba2ec3e7f458100b8fe6029df23047f661ba8ec7f1465be7c3"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "e18464241ad62e4a236189bb199d1b3c5e5aa10bdb709f6aebb825b5430d93db"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed removed is right: live owner 0x3a150da9 adds/removes signers by direct call; owner calls pass, a stranger reverts 'Ownable: caller is not the owner' (all three new checks ok)"
  claims: "7935d4f2330910c49a65bb70a0c059a86f0ae81b0ce84ccf110fefc0fd2999be"
related: []
---

## What happens

This ERC-4337 paymaster pays gas for user operations that carry an ECDSA signature from a signer in its stored list. If that signer's account takes real code, sponsored operations fail until the owner adds a new signer; no vouch can be set in the bundler's validation.

## Evidence

- The [contract code](https://etherscan.io/address/0xd99571cc34bfc41bf469a8f346db4d32d7e957e1#code) recovers the signature with ECDSA and checks the signer list; it never asks a signer by ERC-1271.
- A [recent operation](https://etherscan.io/tx/0x29eac9cd1df425c2573bc4609d32bc6205ed6f316db4a24897ce8a33035d5ce0) was sponsored by this paymaster and succeeded.
- The [owner](https://etherscan.io/address/0x3a150da906a8f90d054d97187ee897a9ea32d0cd) can add and remove signers.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. validatePaymasterUserOp (0xf465c77e) accepts calls only from EntryPoint v0.6, requires tx.origin in an allowed-origin map and the sender's code hash in an allowed EIP-7702 delegate map, then takes a 65-byte signature from paymasterAndData, hashes it with the Ethereum Signed Message prefix and recovers it by a staticcall to the precompile with all remaining gas. The recovered address is looked up in the signer map at storage slot 1 (verifyingSigners); if absent or the recovery fails, the paymaster returns a signature failure and EntryPoint rejects the operation. A second function, 0xe94525b7, records a markId with a timestamp on a signature from the same signer list over the caller and a deadline. addVerifyingSigner(s) and removeVerifyingSigner(s) are owner-only and edit the signer map. The owner is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the selector 0x1626ba7e is absent from the code and the only signer check is the slot-1 map lookup after the recovery.
- Ruled out: a fixed gas amount: the single call to the precompile passes GAS, all remaining gas.
- Ruled out: a dead owner: owner() is an EOA with nonce 3 at the block, so addVerifyingSigner can still be called.
- Ruled out: an unset key: the signer recovered in the latest traced transactions, 0xe511…7bd1, is in the signer map at the block and has no code.
- Ruled out: the family's replay (0x3524ee74…) is of another address's code (0x6c5626…), not this address, and succeeds under EIP-8151 alone; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census ruling of #5704 (2026-12-23 ruling 1): a live owner replaces the signer list by a direct call behind a plain owner check; `unfixed: no-vouch` removed.
