---
id: contract-a49f3247-signed-shortcut-lost
format: 2
title: Wallet owner moving to real code loses signed user operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa49f324751267417e643ca782b129afd149d3423'
  code: bytecode
  code_url: https://etherscan.io/address/0xa49f324751267417e643ca782b129afd149d3423#code
  proxy_of: '0xd920690dbce161953383d5e34e298481ed069607'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call the wallet directly from the owner account once it has real code; its user operations and signatures
  stop counting.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0xa49f324751267417e643ca782b129afd149d3423'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd920690dbce161953383d5e34e298481ed069607'
  says: the wallet is a proxy to the multi-owner account code
  for:
  - notes
- id: ecdsa-str
  bytecode: '0xd920690dbce161953383d5e34e298481ed069607'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the account code carries the ECDSA library's revert strings
  for:
  - notes
- id: init
  logs: '0xa49f324751267417e643ca782b129afd149d3423'
  topic: '0xa538af1dc71cf863394ad275bb0d79fc56e3c210413eaf1e2960c6c29653c9fb'
  from: 20382436
  to: 20382436
  count: 1
  has: b671d20d5394661903e587ee812534c87b888bad
  says: the wallet was initialized with the entry point and this owner key
  for:
  - notes
- id: owner
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  fn: owners(address)(bool)
  args:
  - '0xb671d20d5394661903e587ee812534c87b888bad'
  is: true
  says: the key that signed the wallet's user operation is an owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0xb671d20d5394661903e587ee812534c87b888bad'
  is: empty
  says: the owner is a plain key with no code
  for:
  - notes
- id: ownernonce
  nonce: '0xb671d20d5394661903e587ee812534c87b888bad'
  is: 0
  says: the owner key has never sent a transaction itself
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa49f324751267417e643ca782b129afd149d3423'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - what
  - whose
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xa49f324751267417e643ca782b129afd149d3423'
  - 0
  is: 1
  says: the entry point has run one user operation for this wallet
  for:
  - notes
- id: tx
  tx: '0xee3cc7a77fe9e90a3e457572dd15da869d49a1651370230801ed522de391c1c8'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the owner's signed user operation deployed the wallet and ran through the entry point
  for:
  - evidence-1
- id: accept
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000609b80b7e271c4e05086261afb79987f3ee6957fea2ffa9e6fe75d9b7c524b8e980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a49f324751267417e643ca782b129afd149d34230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000004bb80000000000000000000000000000000000000000000000000000000000046839000000000000000000000000000000000000000000000000000000000000beec0000000000000000000000000000000000000000000000000000000110423da5000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000003400000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc000000000000000000000000b671d20d5394661903e587ee812534c87b888bad000000000000000000000000b671d20d5394661903e587ee812534c87b888bad00000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f60000000000000000000000007219612be7036d1bfa933e16ca1246008f38c5fe000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000750f49e21609d5927dbecaecbc8018737ce230eaba0000000000000000000000000000000000000000000000000005dc778a45a34c0100ab573545b38e8245b4e2576087c09b9370e4417c1734171929dd7c300ad209ce2384cf258f665e580c375a48d04fc4642972cf772f11493cc0da79e5d7b01b000000000000000000000000000000000000000000000000000000000000000000000000000000000000418fe2e808b1a959083b82d586d95e3593c20c7e308ea3cf61d98b9744eaa90eba3dd53cd8430eec986180b29390ee7f0c1bd015d5613d5653695bdea82503cd5e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: validateUserOp accepts the owner's real ECDSA signature over its user operation hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a49f324751267417e643ca782b129afd149d34230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000004bb80000000000000000000000000000000000000000000000000000000000046839000000000000000000000000000000000000000000000000000000000000beec0000000000000000000000000000000000000000000000000000000110423da5000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000003400000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc000000000000000000000000b671d20d5394661903e587ee812534c87b888bad000000000000000000000000b671d20d5394661903e587ee812534c87b888bad00000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f60000000000000000000000007219612be7036d1bfa933e16ca1246008f38c5fe000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000750f49e21609d5927dbecaecbc8018737ce230eaba0000000000000000000000000000000000000000000000000005dc778a45a34c0100ab573545b38e8245b4e2576087c09b9370e4417c1734171929dd7c300ad209ce2384cf258f665e580c375a48d04fc4642972cf772f11493cc0da79e5d7b01b000000000000000000000000000000000000000000000000000000000000000000000000000000000000418fe2e808b1a959083b82d586d95e3593c20c7e308ea3cf61d98b9744eaa90eba3dd53cd8430eec986180b29390ee7f0c1bd015d5613d5653695bdea82503cd5e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature over another hash fails validation
  for:
  - evidence-1
  - what
- id: isvalid
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x9b80b7e271c4e05086261afb79987f3ee6957fea2ffa9e6fe75d9b7c524b8e98'
  - '0x8fe2e808b1a959083b82d586d95e3593c20c7e308ea3cf61d98b9744eaa90eba3dd53cd8430eec986180b29390ee7f0c1bd015d5613d5653695bdea82503cd5e1b'
  is: '0x1626ba7e'
  says: ERC-1271 answers valid for the owner's ECDSA signature
  for:
  - notes
- id: direct-exec
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb671d20d5394661903e587ee812534c87b888bad'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger-exec
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: not Owner or EntryPoint
  says: execute refuses callers other than an owner or the entry point
  for:
  - evidence-2
- id: grant
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0xacfd82f20000000000000000000000001111111111111111111111111111111111111111'
  from: '0xb671d20d5394661903e587ee812534c87b888bad'
  is: 0x
  says: the owner can grant a new owner key directly
  for:
  - evidence-2
  - justification
  - what
- id: grant-stranger
  call: '0xa49f324751267417e643ca782b129afd149d3423'
  data: '0xacfd82f20000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only owner
  says: grantOwnership refuses non-owners
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xa49f324751267417e643ca782b129afd149d3423'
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
- who: r11-a49f3247, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multi-owner ERC-4337 account proxy of 0xd920 (unverified), in use: user operations and isValidSignature
    check owners by ECDSA only, no ERC-1271; the owner keeps direct execute, grantOwnership and upgradeTo. Moved
    to signed-shortcut-lost, PQ-19, INFORMATIONAL from HIGH; bytecode, candidate. Same judgment as contract-8bcaefbe-signed-shortcut-lost.
    Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp accepts the real hash and rejects another; owner's direct execute and grantOwnership succeed, stranger refused; no 1271 call"
  claims: "ec2b1d2b33422ad4bda44ef039e010ec45aea052d00af5a7ba1c5924ee04b908"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "c99646bf8c239d11cfe78c8455229cf52729aa58ee6c873148d2809dcf1a984e"
related: []
---

## What happens

This smart wallet holds no ETH; one owner key acts through ECDSA-signed user operations or by calling the wallet directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [A user operation](https://etherscan.io/tx/0xee3cc7a77fe9e90a3e457572dd15da869d49a1651370230801ed522de391c1c8) signed by the owner key deployed and used this wallet; the wallet still accepts that signature.
- [The wallet](https://etherscan.io/address/0xa49f324751267417e643ca782b129afd149d3423#code) lets an owner call execute and grantOwnership directly and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy to unverified code at 0xd920690dbce161953383d5e34e298481ed069607 (a multi-owner ERC-4337 account for entry point v0.6), the same code as the filed card on 0x8bcaefbe. It was deployed and initialized in one user operation (block 20,382,436) with owner 0xb671d20d5394661903e587ee812534c87b888bad. validateUserOp, callable only by the entry point, recovers the signer of the user operation hash with ECDSA and returns 0 when the recovered address is an owner, 1 otherwise: re-running that user operation returns 0, the same signature over another hash returns 1. isValidSignature recovers the same way. execute accepts the entry point or an owner as caller; grantOwnership accepts an owner. The owner is a plain key that has never sent a transaction itself. Under EIP-8151 an owner whose account takes real code no longer recovers, so its user operations and ERC-1271 signatures fail, while it can still call execute or grant a new owner key directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: a function replaces the key; grantOwnership succeeds for the owner as caller and refuses a stranger.
- Ruled out: not in use: the proxy was initialized with a live owner key and ran one user operation; it holds no ETH at the block, which does not remove it.
- Ruled out: an ERC-1271 path for an owner with code: none seen; isValidSignature recovers with ECDSA like validateUserOp (bytecode reading, as on the sibling card).
- Ruled out: other owners granted after deployment: only this wallet's logs since block 20,384,435 would show it; the initial owner is still an owner at the block.
- Ruled out: copies: 0x8bcaefbea3c37116c34a3971843969e6497a3014 runs the same implementation and has its own filed card.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
