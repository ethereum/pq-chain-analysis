---
id: contract-3e70b069-rotate-signer-before-migrating
format: 2
title: Signed packet deliveries stop if this verifier's signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  code: bytecode
  code_url: https://etherscan.io/address/0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb19f00e095b1387061d73751c772bba848d196b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 60015afa15610eb45782516001600160a01b03168015611121578354
  says: the code calls the ecrecover precompile with all gas and branches on a zero result before loading the stored
    signer
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 83546001600160a01b03160361110f57
  says: the recovered address is compared with the stored signer, and a mismatch jumps to the revert with error
    0x61330e93
  for:
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  slot: 0
  is: '0x592bcc953f683c4b0a42b0950af1da18aaff55e3'
  says: storage slot 0 holds the signer
  for:
  - what
- id: signer
  call: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  fn: signer()(address)
  is: '0x592bcc953f683c4b0a42b0950af1da18aaff55e3'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x592bcc953f683c4b0a42b0950af1da18aaff55e3'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - what
- id: uln
  call: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  fn: receiveUln()(address)
  is: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  says: the receive library on which the contract commits verified packets
  for:
  - what
- id: setter
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 7f000000000000000000000000b19f00e095b1387061d73751c772bba848d196b1163303610530
  says: setSigner requires the caller to be the immutable owner 0xb19f00e095b1387061d73751c772bba848d196b1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsel
  selector: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  fn: setSigner(address)
  says: the code has setSigner(address)
  for:
  - action
  - evidence-1
- id: owner
  call: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  fn: owner()(address)
  is: '0xb19f00e095b1387061d73751c772bba848d196b1'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xb19f00e095b1387061d73751c772bba848d196b1'
  is: 108
  says: the owner is an account that has sent 108 transactions
  for:
  - action
  - justification
- id: tx
  tx: '0xff372ba3a784db33461862e328f1178fd2cab08064a9a5ea35b66c1f6d15b0bc'
  to: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  ok: true
  says: a real delivery sent to this address succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0xff372ba3a784db33461862e328f1178fd2cab08064a9a5ea35b66c1f6d15b0bc'
  run: eip8151
  ok: true
  says: the delivery still succeeds under the change with nobody migrating
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xff372ba3a784db33461862e328f1178fd2cab08064a9a5ea35b66c1f6d15b0bc'
  run: eip8151_signer_code
  ok: false
  says: the delivery reverts when the signer's account holds real code
  for:
  - evidence-2
  - what
- id: replay-7702
  replay: '0xff372ba3a784db33461862e328f1178fd2cab08064a9a5ea35b66c1f6d15b0bc'
  run: eip8151_signer_delegated
  ok: true
  says: the delivery succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: bypass-branch
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 610b0f33611246565b1561104257
  says: the verify path calls a check on the caller and jumps to the signature block 0x1042 only when that check
    is false
  for:
  - what
- id: trusted-executor
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 7f000000000000000000000000173272739bd7aa6e4e214714048a9fe69945305981169116808214
  says: the caller check returns true when the caller is the immutable executor
  for:
  - what
- id: trusted-admin-role
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 632474521560e21b83527fa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: otherwise it asks the executor hasRole(keccak('ADMIN_ROLE'), caller)
  for:
  - what
- id: sig-joins-commit
  bytecode: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  has: 61110f573880610b1556
  says: after a matching signature the code jumps to 0x0b15, the same commit path the trusted caller reaches directly
  for:
  - what
- id: executor
  call: '0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18'
  fn: executor()(address)
  is: '0x173272739bd7aa6e4e214714048a9fe699453059'
  says: the executor the caller check trusts
  for:
  - what
- id: sender-not-admin
  call: '0x173272739bd7aa6e4e214714048a9fe699453059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x7a296fcfba4140be5b3b378be4c4e39fb42da3d6'
  is: false
  says: the sender of the replayed delivery is not an executor admin, so it went through the signature
  for:
  - evidence-2
  - what
- id: owner-not-admin
  call: '0x173272739bd7aa6e4e214714048a9fe699453059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb19f00e095b1387061d73751c772bba848d196b1'
  is: false
  says: the verifier's owner does not hold the executor's ADMIN_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-3e70b069, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; packet verifier: public deliveries need the stored signer''s ECDSA
    signature (owner setSigner), the executor and its ADMIN_ROLE holders commit unsigned. Live; executed replays.
    Redone after the first refuter found the unsigned path; second refuter agrees. Candidate: who holds ADMIN_ROLE
    is open.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: stored signer check skipped only for executor/admins (stated); owner setSigner; executed replays; live"
  claims: "27cc13c17ea65ecb59eb702ada5e551cea1c4373e16a213f1d3336ed6caf8e16"
related: [contract-3e70b069-dvn-signer-key]
---

## What happens

This verifier commits cross-chain packets that carry an ECDSA signature from one stored signer; its executor and the executor's admins commit them unsigned. If the signer's account takes real code, signed packets fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x3e70b0695ecd987c7c2a52ca1edc0979355a0d18#code) recovers the signer with ECDSA, compares it with the stored signer, and lets only the owner replace it.
- A real [delivery](https://etherscan.io/tx/0xff372ba3a784db33461862e328f1178fd2cab08064a9a5ea35b66c1f6d15b0bc) succeeds under the change but reverts when the signer's account holds real code.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Functions 0x6c64cbfc(bytes,bytes) and 0x3bf8d626(bytes[],bytes[]) parse a packet and jump to 0x09eb. At 0x0b07 an internal check on CALLER (0x1246) returns true when the caller is the immutable executor 0x1732...3059 or when the executor's hasRole(keccak('ADMIN_ROLE'), caller) is true; then the signature block at 0x1042 is skipped and the packet goes straight to the commit at 0x0b15. Otherwise the code hashes the packet and calls ecrecover at the single precompile call site (all gas forwarded); a zero result or one that differs from slot 0 (signer()) reverts with 0x61330e93, and a match jumps to 0x0b15. The commit calls getUlnConfig, verify and commitVerification on the immutable receive library 0xc02a...24c2, then the immutable endpoint 0x1a44...728c. setSigner(address) requires CALLER to be the immutable owner 0xb19f...96b1 and writes slot 0. The owner has no code and nonce 108; the signer has no code and nonce 0. The replayed delivery's sender and the owner do not hold the executor's ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS before STATICCALL), and the replay under the change alone succeeds
- Ruled out: an ERC-1271 path for a signer with code: the code has one recovery and compares its result with slot 0 directly
- Ruled out: another signed step in the replayed transaction: it is sent straight to this address by an account that is not the signer, and the only signer recovered is the stored one
- Ruled out: a dormant path: the stored signer is set and recovered in nine real calls in the two weeks before the block
- Ruled out: a signature-free bypass for everyone: the unsigned path is open only to the executor and holders of its ADMIN_ROLE; the replayed delivery's sender does not hold that role, so its revert under real code comes from the signature check

### Questions

- Which accounts hold the executor 0x173272739bd7aa6e4e214714048a9fe699453059's ADMIN_ROLE (0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775) at block 26,438,999? The role is not enumerable (getRoleMemberCount reverts); RoleGranted/RoleRevoked logs of the executor answer it. If any holder relays packets, deliveries continue unsigned after the signer migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
