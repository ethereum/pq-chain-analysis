---
id: contract-3f17598e-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations if it takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f17598ea7f57b2f6436d46a0251883a4b210190#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly, or upgrade to logic with another owner, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  fn: owner()(address)
  is: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
  says: the account's stored owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: owner-nonce
  nonce: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: entrypoint
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: the account trusts this entry point
  for:
  - what
- id: acct-nonce
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  fn: nonce()(uint256)
  is: '19'
  says: the account has validated 19 user operations
  for:
  - evidence-3
- id: ecdsa-str
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation holds the ECDSA library''s ''ECDSA: invalid signature'' revert text'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: execute-str
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74
  says: the runtime code holds the revert text of execute's caller check
  for:
  - evidence-2
- id: exec-owner
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
  is: 0x
  says: the owner can call execute directly and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upgrade-owner
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0xac72d95d369f1fc3b3684b6344e02e4dc94f09a3'
  is: 0x
  says: the owner can upgrade the account directly
  for:
  - action
- id: upgrade-other
  call: '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f17598ea7f57b2f6436d46a0251883a4b210190'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; direct calls are unaffected
  for:
  - action
  - justification
  - what
- id: validate-sel
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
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
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the EntryPoint 0x0576a174... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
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
- who: r-3f17598e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy of the unverified 4337 account logic 0x4cc8335e (not the family''s parent, 0xcc04f1f4):
    user operations run only when ECDSA recovers the owner, with no ERC-1271 selector; the owner, which has no code,
    can still call execute and upgradeTo directly, and other callers are refused. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL (PQ-19), kept a candidate because the logic is unverified. It holds no
    ETH and no EntryPoint deposit. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode signature check in the unverified logic 0x4cc8335e, the owner direct execute and upgradeTo paths with other callers refused, the stored owner and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "252bea2c8d4cb3b94f61c3d756a2583780fe5e2d2c8834d3cac0f6d6f3b9885c"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "8228ead7f9c33917a7fc04e1552c060a27b273fb55177aea0c248002f35c02af"
related: []
---

## What happens

This smart account runs user operations only when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) checks an ECDSA signature of the owner and holds no ERC-1271 selector.
- [execute](https://etherscan.io/address/0x3f17598ea7f57b2f6436d46a0251883a4b210190#code) succeeds when the owner calls it directly; another address is refused.
- The [account](https://etherscan.io/address/0x3f17598ea7f57b2f6436d46a0251883a4b210190#code) has run 19 signed operations and holds no ETH.

## Reviewer notes

### Mechanism

The address is an 845-byte ERC-1967 proxy whose implementation slot points at unverified code 0x4cc8...a699. Its runtime strings match the eth-infinitism SimpleAccount (v0.4 style with its own nonce): 'account: not from EntryPoint', 'account: invalid nonce', 'Ethereum Signed Message:', the ECDSA error strings, 'account: not Owner or EntryPoint' and 'only owner'. validateUserOp, callable only by the stored entry point (0x0576...1b57), hashes the operation as an eth-signed message and recovers it with ECDSA; no ERC-1271 selector (final or legacy) is in the code. execute and executeBatch accept the entry point or the owner as caller: an eth_call from the owner succeeds, from another address it reverts. upgradeTo is owner-only: it succeeds from the owner and reverts with 'only owner' from another address. The owner 0xac72...09a3 has no code and has sent no transaction itself; the account's nonce is 19. There is no setter for the owner; only an owner-gated upgrade changes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored key replaceable only by an upgrade with no direct path (the row's old reading): execute and upgradeTo accept the owner's plain call at the block, so the signed path is a lost shortcut, not the only way in.
- Ruled out: an ERC-1271 or code-first path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an own-key reading: the compared value is a separately stored owner, not the address the code runs at.
- Ruled out: a break with nobody migrating: the dossier lists no replays for this address, and recovery is reached through the entry point's own gas budget; no fixed gas amount was found, but the bytecode was not decompiled.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
