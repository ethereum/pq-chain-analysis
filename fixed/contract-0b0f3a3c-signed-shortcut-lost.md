---
id: contract-0b0f3a3c-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b0f3a3cf2b70a8d7b5adb774fb9b365c2803271'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b0f3a3cf2b70a8d7b5adb774fb9b365c2803271#code
  proxy_of: '0x135f7482593f842594546f18a2402edbf4c5d101'
  copies: 8
  family: c7ddac7206f78367de5459b3dd078628
  upgradeable: 'yes'
  admin: '0x829f4b3245f4f24ff20889220f768dc2c90ca746'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, switch to direct calls or upgrade this account to code that
  asks the owner by ERC-1271.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: operations are hashed with the Ethereum Signed Message prefix before recovery
  for:
  - what
- id: userop-owner
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: 5b60005473ffffffffffffffffffffffffffffffffffffffff908116911614610fbe5760019150506105ea565b
  says: validateUserOp compares the recovered address with the owner in slot 0 and returns 1 (failed) on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: sig-owner
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: 5b60005473ffffffffffffffffffffffffffffffffffffffff91821691160361067b57507f1626ba7e
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals the owner in slot
    0
  for:
  - evidence-1
  - justification
  - what
- id: owner-or-ep
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: 5b60005473ffffffffffffffffffffffffffffffffffffffff16331480611091575033
  says: execute, executeBatch and upgradeToAndCall accept a direct call from the owner (or the entry point)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-fn
  selector: '0x135f7482593f842594546f18a2402edbf4c5d101'
  fn: execute(address,uint256,bytes)
  says: the account has a direct execute function
  for:
  - evidence-2
  - what
- id: upgrade-fn
  selector: '0x135f7482593f842594546f18a2402edbf4c5d101'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded
  for:
  - action
  - evidence-2
- id: no-setter
  selector: '0x135f7482593f842594546f18a2402edbf4c5d101'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner setter
  for:
  - notes
- id: entrypoint
  call: '0x0b0f3a3cf2b70a8d7b5adb774fb9b365c2803271'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: owner
  call: '0x0b0f3a3cf2b70a8d7b5adb774fb9b365c2803271'
  fn: owner()(address)
  is: '0x829F4B3245F4f24fF20889220F768dC2C90CA746'
  says: the account's owner is one address
  for:
  - whose
- id: owner-code
  code: '0x829f4b3245f4f24ff20889220f768dc2c90ca746'
  is: empty
  says: the owner has no code at the block, so its signatures count today
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b0f3a3cf2b70a8d7b5adb774fb9b365c2803271'
  is: '51307854670642'
  says: the account holds about 0.00005 ETH
  for:
  - whose
- id: validate-sel
  bytecode: '0x135f7482593f842594546f18a2402edbf4c5d101'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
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
- who: r-0b0f3a3c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy smart account: entry-point operations and isValidSignature accept only an ECDSA
    signature of the stored owner, never ERC-1271; the owner keeps execute, executeBatch and upgradeToAndCall as
    direct calls. Moved from PQ-17 to PQ-19, INFORMATIONAL, candidate on bytecode. The old removal note''s SignatureChecker
    came from another code family. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show validateUserOp and isValidSignature compare the ECDSA-recovered address with owner slot 0, and execute/upgradeToAndCall also accept a direct owner call; owner() is 0x829f...a746"
  claims: "747c07e6ea98bc28671034da28efd32d0fd5149a6d31ddc06f7cfd519448d241"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "43cca693cf64e22812a7146cd497f6951cca31f6e4c00d808121f17a87051c77"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "3773d0d53bb8ff7fa1814bf3e3b94b64eef13b91d7e597d21ac78b6f5330d457"
related: []
---

## What happens

This smart account runs entry-point operations and signs messages for apps with its owner's ECDSA signature; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [account code](https://etherscan.io/address/0x135f7482593f842594546f18a2402edbf4c5d101#code) compares the ECDSA-recovered address with its stored owner for operations and for isValidSignature.
- The [same code](https://etherscan.io/address/0x135f7482593f842594546f18a2402edbf4c5d101#code) lets the owner or the entry point call execute, executeBatch and upgradeToAndCall directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code (8,503 bytes) shaped like an ERC-4337 v0.6 SimpleAccount, version string 2.0.0. validateUserOp (0x3a871cdd) first requires the caller to be the entry point 0x5ff1...2789, then hashes the operation hash with the Ethereum Signed Message prefix (0xf15), recovers it through the precompile (the only call to 0x01, at 0x16e0, with all remaining gas) and compares the result with slot 0, the owner; a mismatch returns 1 (signature failed). isValidSignature (0x05f0) recovers the given hash and returns 0x1626ba7e only when the result equals slot 0, else 0xffffffff. execute (0xac7), executeBatch (0x6c4) and upgradeToAndCall (0x12f9) require msg.sender to be the owner or the entry point (0x1036, revert 'account: not Owner or EntryPoint'), so an owner whose account has real code still acts by a direct call. withdrawDepositTo requires the owner (0x1174). The owner is written only in initialize (0xd18), guarded by the initializer flag; there is no owner setter, so only an upgrade replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the code makes no call that asks the owner; its only outgoing calls are the precompile, the entry point and execute's target, and 0x1626ba7e appears only in the dispatcher and as isValidSignature's return value (0x0656).
- Ruled out: the old template reading (owner checked through SignatureChecker): that was another code family; this code recovers with ECDSA only.
- Ruled out: an unused implementation: this address is a proxy with its own owner set in slot 0 (0x829f...a746), so it is an initialized account; the implementation 0x135f...d101 is not the subject.
- Ruled out: a rated issue: the precompile gets all remaining gas (GAS before STATICCALL), so nothing fails with nobody migrating; no replays are listed for this code family.
- Ruled out: an owner setter that would make this a rotate-before-migrating notice: transferOwnership is absent; only upgradeToAndCall, callable by the owner or the entry point, can change the owner logic.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
