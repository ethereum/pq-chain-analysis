---
id: contract-8bcaefbe-signed-shortcut-lost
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
  address: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  code: bytecode
  code_url: https://etherscan.io/address/0x8bcaefbea3c37116c34a3971843969e6497a3014#code
  proxy_of: '0xd920690dbce161953383d5e34e298481ed069607'
  copies: 3
  family: 799514587da29ae36df64a23b4d4068e
  upgradeable: 'yes'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly from the owner account once it has real code; its user operations and signatures
  stop counting.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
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
- id: owner
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  fn: owners(address)(bool)
  args:
  - '0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8'
  is: true
  says: the key recovered in the wallet's user operation is an owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8'
  is: empty
  says: the owner is a plain key with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8'
  is: 0
  says: the owner key has never sent a transaction itself
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  is: 900000000000000
  says: the wallet holds 0.0009 ETH
  for:
  - what
  - whose
- id: tx
  tx: '0xf61f79679d51b66f335cf05be2b9d995fca395c31f5fbc62d2f69c6cf11b7ebd'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the owner's signed user operation ran through the entry point
  for:
  - evidence-1
- id: accept
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000602d2bb193e64fafd0ca7dfc7157f3198ab0ed452d1d1d699c3dc295a3a85688ab00000000000000000000000000000000000000000000000000000000000000000000000000000000000000008bcaefbea3c37116c34a3971843969e6497a30140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000004bb80000000000000000000000000000000000000000000000000000000000046839000000000000000000000000000000000000000000000000000000000000bed400000000000000000000000000000000000000000000000000000001a173c2a7000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000003400000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc000000000000000000000000696020e59d5e4fae28ba3434b12500f9bfa1e6a8000000000000000000000000696020e59d5e4fae28ba3434b12500f9bfa1e6a800000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f60000000000000000000000001e864246daa606e5cd71a44a42fdd7ad052b947800000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000750f49e21609d5927dbecaecbc8018737ce230eaba0000000000000000000000000000000000000000000000000008e259ea132280cc5fe86ef8346a2c72115facad23add35019005c65c810d3ff075b6ff8110a617382714c0342971d89f665ad690cda063485ba5b84b61349941ce01690933e051c00000000000000000000000000000000000000000000000000000000000000000000000000000000000041818b6f072f29c20423bd4fb7adbf13873a848a855a7837454d5709ff70cb20b802c460e5bb61b6b60049efcea4d5cc4b6f35a48fb62315d690721c4944de0e961c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: validateUserOp accepts the owner's real ECDSA signature over its user operation hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000008bcaefbea3c37116c34a3971843969e6497a30140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000004bb80000000000000000000000000000000000000000000000000000000000046839000000000000000000000000000000000000000000000000000000000000bed400000000000000000000000000000000000000000000000000000001a173c2a7000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000003400000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc000000000000000000000000696020e59d5e4fae28ba3434b12500f9bfa1e6a8000000000000000000000000696020e59d5e4fae28ba3434b12500f9bfa1e6a800000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f60000000000000000000000001e864246daa606e5cd71a44a42fdd7ad052b947800000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000750f49e21609d5927dbecaecbc8018737ce230eaba0000000000000000000000000000000000000000000000000008e259ea132280cc5fe86ef8346a2c72115facad23add35019005c65c810d3ff075b6ff8110a617382714c0342971d89f665ad690cda063485ba5b84b61349941ce01690933e051c00000000000000000000000000000000000000000000000000000000000000000000000000000000000041818b6f072f29c20423bd4fb7adbf13873a848a855a7837454d5709ff70cb20b802c460e5bb61b6b60049efcea4d5cc4b6f35a48fb62315d690721c4944de0e961c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature over another hash fails validation
  for:
  - evidence-1
  - what
- id: isvalid
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2d2bb193e64fafd0ca7dfc7157f3198ab0ed452d1d1d699c3dc295a3a85688ab'
  - '0x818b6f072f29c20423bd4fb7adbf13873a848a855a7837454d5709ff70cb20b802c460e5bb61b6b60049efcea4d5cc4b6f35a48fb62315d690721c4944de0e961c'
  is: '0x1626ba7e'
  says: ERC-1271 answers valid for the owner's ECDSA signature
  for:
  - notes
- id: direct-exec
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger-exec
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: not Owner or EntryPoint
  says: execute refuses callers other than an owner or the entry point
  for:
  - evidence-2
- id: grant
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
  data: '0xacfd82f20000000000000000000000001111111111111111111111111111111111111111'
  from: '0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8'
  is: 0x
  says: the owner can grant a new owner key directly
  for:
  - evidence-2
  - justification
  - what
- id: grant-stranger
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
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
  call: '0x8bcaefbea3c37116c34a3971843969e6497a3014'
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
- who: r-8bcaefbe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In-use ERC1967 proxy to unverified multi-owner ERC-4337 account code 0xd920…9607 (0.0009 ETH, one
    owner key with no code). An owner can replace the key (grantOwnership, revokeOwnership) and call execute and
    upgradeTo directly, so only signed user operations and ERC-1271 signatures are lost: signed-shortcut-lost, INFORMATIONAL
    PQ-19, not signer-upgrade-only HIGH. validateUserOp re-run from the EntryPoint returns 0 for the real hash.
    Refuter agrees. Bytecode evidence, so the card stays a candidate.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks pass: the proxy runs 0xd920\u20269607; validateUserOp from the EntryPoint accepts the real hash and rejects another; an owner's direct execute and grantOwnership work and a stranger's revert; the wallet holds 0.0009 ETH. No other card covers this address."
  claims: "cca1920fc214821ab1b1734d404213337542fe2d40b0403782eda7266f32a643"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "03ecdc555309fd9e5ddf90f47b463fd39ca9b27b547e3caec9a608ce18bb7544"
related: []
---

## What happens

This smart wallet holds 0.0009 ETH for one owner key, which acts through ECDSA-signed user operations or by calling the wallet directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [A user operation](https://etherscan.io/tx/0xf61f79679d51b66f335cf05be2b9d995fca395c31f5fbc62d2f69c6cf11b7ebd) signed by the owner key deployed and used this wallet; the wallet still accepts that signature.
- [The wallet](https://etherscan.io/address/0x8bcaefbea3c37116c34a3971843969e6497a3014#code) lets an owner call execute and grantOwnership directly and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy to unverified code at 0xd920690dbce161953383d5e34e298481ed069607 (a multi-owner ERC-4337 account for entry point v0.6). validateUserOp, callable only by the entry point, recovers the signer of the user operation hash with ECDSA and returns 0 when the recovered address is in the owners mapping, 1 otherwise: replaying the real user operation of August 2024 returns 0, the same signature over another hash returns 1. isValidSignature recovers the same way. execute accepts the entry point or an owner as caller; grantOwnership, revokeOwnership and upgradeTo accept an owner or the wallet itself. The one owner found, 0x696020e59d5e4fae28ba3434b12500f9bfa1e6a8, is a plain key that has never sent a transaction itself. Under EIP-8151 an owner whose account takes real code no longer recovers, so its user operations and ERC-1271 signatures fail, while it can still call execute, grant a new owner key or upgrade directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: signer-upgrade-only: a function replaces the key; grantOwnership and revokeOwnership succeed for the owner as caller.
- Ruled out: fixed-gas-recovery: every STATICCALL in the implementation forwards GAS; no constant gas amount is given to the precompile (read from the disassembly).
- Ruled out: not in use: the proxy points at the implementation, holds 0.0009 ETH and has a live owner key; the implementation itself is a separate row.
- Ruled out: whether other owners were granted later: only event logs show it; the one recovered owner is still an owner at the block.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
