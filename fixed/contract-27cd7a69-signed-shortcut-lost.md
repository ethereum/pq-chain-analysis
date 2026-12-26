---
id: contract-27cd7a69-signed-shortcut-lost
format: 2
title: Wallet owner loses user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  code: bytecode
  code_url: https://etherscan.io/address/0x27cd7a693f04c701b7d72bd6c0fbd45260d65427#code
  proxy_of: '0x5453857e4e7c2de37c7354a6b9a6c4791330ce78'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c16d66e8463897991420810731c3c15f206a7d8'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005453857e4e7c2de37c7354a6b9a6c4791330ce78'
  says: the proxy runs implementation 0x5453...ce78
  for:
  - what
- id: ep
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  fn: entryPoint()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: the wallet trusts EntryPoint v0.8
  for:
  - what
- id: owner
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  fn: owner()(address)
  is: '0x2C16D66e8463897991420810731c3c15F206a7D8'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x2c16d66e8463897991420810731c3c15f206a7d8'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0x2c16d66e8463897991420810731c3c15f206a7d8'
  is: 21
  says: the owner has sent transactions itself
  for:
  - notes
- id: optx
  tx: '0xa2d5833acc9e6b219fa804320924192fe678b49d278a58111f5afca627b80ec9'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a bundler ran a user operation of this wallet through the EntryPoint
  for:
  - evidence-1
- id: validate-ok
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060cecfb14f5002c8be1e819baa80c85eac7f5bcc419007c02e0b5a572ca45f750f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000027cd7a693f04c701b7d72bd6c0fbd45260d6542700000000000000000000000000000000000001968dab76ca0000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000e7a800000000000000000000000000004623000000000000000000000000000000000000000000000000000000000000e13e000000000000000000000000096342600000000000000000000000001f51dcb900000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000002c16d66e8463897991420810731c3c15f206a7d80000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa0578cfb241215b77442a541325d6a4e6dfe700ec00000000000000000000000000030d4000000000000000000000000000003a9800a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b40b3f9e64fd9d5f04f3af2aba9bdfc35a0b033017d92950ddf72493ab7377736ce07bcbb597b8def06807c91600036d7429cae7783f15bdc742a8572328d30ce801b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a5e12b19d05a38ccefd03ec96e92a7c091b02ceb4ae7328dce263ddce9f53fe126c869a2f881cf7d4f2612e670c1280aa9745f3725b106300384a8e9e2dba2181b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner's ECDSA signature on that user operation validates
  for:
  - evidence-1
  - justification
  - what
- id: validate-bad
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060cecfb14f5002c8be1e819baa80c85eac7f5bcc419007c02e0b5a572ca45f750f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000027cd7a693f04c701b7d72bd6c0fbd45260d6542700000000000000000000000000000000000001968dab76ca0000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000e7a800000000000000000000000000004623000000000000000000000000000000000000000000000000000000000000e13e000000000000000000000000096342600000000000000000000000001f51dcb900000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000002c16d66e8463897991420810731c3c15f206a7d80000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa0578cfb241215b77442a541325d6a4e6dfe700ec00000000000000000000000000030d4000000000000000000000000000003a9800a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b40b3f9e64fd9d5f04f3af2aba9bdfc35a0b033017d92950ddf72493ab7377736ce07bcbb597b8def06807c91600036d7429cae7783f15bdc742a8572328d30ce801b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a5e12b19d05a38cdefd03ec96e92a7c091b02ceb4ae7328dce263ddce9f53fe126c869a2f881cf7d4f2612e670c1280aa9745f3725b106300384a8e9e2dba2181b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same user operation with one signature byte changed fails validation
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3368813012ca4c668a166da48635f84b418e8f410766226bb9d1fcb9174ca8be'
  - '0xa5e12b19d05a38ccefd03ec96e92a7c091b02ceb4ae7328dce263ddce9f53fe126c869a2f881cf7d4f2612e670c1280aa9745f3725b106300384a8e9e2dba2181b'
  is: '0x1626ba7e'
  says: the wallet's ERC-1271 answer also rests on the owner's ECDSA signature
  for:
  - notes
- id: ecrec
  bytecode: '0x5453857e4e7c2de37c7354a6b9a6c4791330ce78'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: exec-owner
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c16d66e8463897991420810731c3c15f206a7d8'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - action
  - evidence-2
  - what
- id: upg-owner
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x4f1ef2860000000000000000000000005453857e4e7c2de37c7354a6b9a6c4791330ce7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c16d66e8463897991420810731c3c15f206a7d8'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x4f1ef2860000000000000000000000005453857e4e7c2de37c7354a6b9a6c4791330ce7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - action
  - evidence-2
  - what
- id: init
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner (InvalidInitialization)
  for:
  - notes
- id: no-setter
  selector: '0x5453857e4e7c2de37c7354a6b9a6c4791330ce78'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  is: '4736653'
  says: the wallet holds 4.736653 USDC
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: exec-ep
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: 0x
  says: the EntryPoint can also call execute
  for:
  - action
  - evidence-2
  - what
- id: upg-ep
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x4f1ef2860000000000000000000000005453857e4e7c2de37c7354a6b9a6c4791330ce7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  reverts_with: only owner
  says: the EntryPoint cannot upgrade the wallet
  for:
  - action
  - evidence-2
  - what
- id: upg-self
  call: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  data: '0x4f1ef2860000000000000000000000005453857e4e7c2de37c7354a6b9a6c4791330ce7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x27cd7a693f04c701b7d72bd6c0fbd45260d65427'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27cd7a69-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified ERC-4337 wallet: user operations run only when ECDSA recovers the owner (a plain address),
    with no ERC-1271 path; the owner can still call execute and upgradeToAndCall directly. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL (PQ-19), a candidate on bytecode evidence. It holds 4.74 USDC. The first
    refuter showed execute also accepts the EntryPoint and upgradeToAndCall also the wallet itself; the author fixed
    evidence-2 (answer kept as refute-before-edit.json) and a second refuter agrees.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the replayed user operation passing with the owner's signature and failing with one byte changed, the owner having no code, and the owner, EntryPoint and self caller checks on execute and upgradeToAndCall. PQ-19 at INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "c7ad5e609dd3cb56d0dc5177ca22e532459c63600429e6024ea76405610b9066"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "6d490dab2a5b1843354eda849d01fa8ee385c851ed48be4eea0edff56e9c0d86"
related: []
---

## What happens

This ERC-4337 wallet runs user operations only when its owner signs them with ECDSA; the owner can also call execute or upgrade the wallet directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- A [user operation](https://etherscan.io/tx/0xa2d5833acc9e6b219fa804320924192fe678b49d278a58111f5afca627b80ec9) signed by the owner validates; the same with one byte of the signature changed fails.
- The [wallet code](https://etherscan.io/address/0x5453857e4e7c2de37c7354a6b9a6c4791330ce78#code) lets the owner or the EntryPoint call execute; only the owner or the wallet itself can upgrade.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of unverified code 0x5453...ce78, an ERC-4337 account for EntryPoint v0.8 (entryPoint() returns 0x4337084d...f108). validateUserOp accepts calls only from the EntryPoint, recovers the signature with ecrecover (precompile 0x01 called with all remaining gas) over the prefixed user operation hash, and returns 0 when the stored owner comes back and 1 otherwise: an eth_call from the EntryPoint with the real user operation of tx 0xa2d5...0ec9 and its hash (getUserOpHash at the block) returns 0, and with one signature byte changed returns 1. isValidSignature recovers the same owner (it returns 0x1626ba7e for that signature over the prefixed hash). The owner 0x2c16...a7d8 has no code and nonce 21. execute and executeBatch accept the owner or the EntryPoint and refuse other callers; upgradeToAndCall accepts the owner or the wallet itself and refuses the EntryPoint and others (eth_calls at the block). initialize reverts with InvalidInitialization and there is no owner setter, so only an upgrade changes the signer. Under EIP-8151 an owner whose account takes real code no longer recovers, so user operations and ERC-1271 answers fail, while direct calls stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: the owner keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost (a lost signed shortcut).
- Ruled out: an ERC-1271 path for an owner with code: the decompiled code has one ecrecover and no call to the owner on validation; the card stays at bytecode evidence.
- Ruled out: a break with nobody migrating: the only precompile call in the bytecode passes all remaining gas (PUSH1 1, GAS, STATICCALL); the dossier lists no replays.
- Ruled out: an owner setter: transferOwnership(address) is absent from the code and initialize reverts at the block.
- Ruled out: an unused address: the EntryPoint ran a user operation of this wallet in tx 0xa2d5...0ec9; it holds 4.736653 USDC and no ETH at the block.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
