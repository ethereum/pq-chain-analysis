---
id: contract-012897f2-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses this wallet's signed operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  code: bytecode
  code_url: https://etherscan.io/address/0x012897f24d85dae1a19e6e3ac12cb59ee8a34617#code
  proxy_of: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  copies: 46
  family: ff7b7e30534ff85f4adde0546ecee963
  upgradeable: 'yes'
  admin: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
value:
  usd: 217
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before moving the owner's account to real code, switch to direct calls from the owner, or upgrade this account.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  says: the proxy runs the account code at 0x10c1...81fe
  for:
  - notes
- id: owner
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  fn: owner()(address)
  is: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  says: the account's owner
  for:
  - evidence-2
  - evidence-3
  - what
  - whose
- id: ownerslot
  storage: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  slot: 0
  is: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  says: the owner is kept in slot 0
  for:
  - notes
- id: ownercode
  code: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  is: empty
  says: the owner has no code and no delegation
  for:
  - evidence-2
  - whose
- id: ownernonce
  nonce: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  is: 0
  says: the owner has sent no transaction itself; it signs user operations
  for:
  - notes
- id: entrypoint
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts EntryPoint v0.6
  for:
  - notes
- id: ecrec
  bytecode: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  has: 60015afa
  says: the code calls the recovery precompile 0x01 with all remaining gas
  for:
  - justification
  - what
- id: ownercmp
  bytecode: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  has: '600054163314'
  says: the code compares the caller with the owner in slot 0, without a signature
  for:
  - notes
- id: no1271
  selector: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271old
  selector: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 function
  for:
  - evidence-1
  - what
- id: nosetter
  selector: '0x10c14bf223735f7a3f7a257bf20a51555e2c81fe'
  fn: transferOwnership(address)
  absent: true
  says: no owner setter
  for:
  - notes
- id: lasttx
  tx: '0xd6e507c73e065d9542e360d1a5b151b428d2e719ecd2de7b4634bc9fe2bde5e4'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the owner's signed operation for this account ran through the EntryPoint at block 25,855,179
  for:
  - evidence-1
- id: validok
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060a9a60e6fbbcfe967ab06c0aa9bd139b37656d881f2e7ed69ea87361dfe41eea60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012897f24d85dae1a19e6e3ac12cb59ee8a34617000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000001d599000000000000000000000000000000000000000000000000000000000000dcf2000000000000000000000000000000000000000000000000000000000000c4c60000000000000000000000000000000000000000000000000000000011021419000000000000000000000000000000000000000000000000000000000002401600000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000006439d23a86022ec97ed7ec66243c1efc149f39660000000000000000000000000000000000000000000000000000000017bf1a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cedb2a4118b2f525fc5a3721254632991398bac5e729f8e6b99ffedfe6fbef805d756d02253a4ae6956d1af9c255e53c4fe7d928ce807ae2a025914202fb9a861b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'validateUserOp on the owner''s last operation, with its EntryPoint hash, returns 0: the signature recovers
    to the owner'
  for:
  - evidence-1
  - what
- id: validbad
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012897f24d85dae1a19e6e3ac12cb59ee8a34617000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000001d599000000000000000000000000000000000000000000000000000000000000dcf2000000000000000000000000000000000000000000000000000000000000c4c60000000000000000000000000000000000000000000000000000000011021419000000000000000000000000000000000000000000000000000000000002401600000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4b61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000006439d23a86022ec97ed7ec66243c1efc149f39660000000000000000000000000000000000000000000000000000000017bf1a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cedb2a4118b2f525fc5a3721254632991398bac5e729f8e6b99ffedfe6fbef805d756d02253a4ae6956d1af9c255e53c4fe7d928ce807ae2a025914202fb9a861b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature over another hash recovers another address and returns 1, validation failed
  for:
  - evidence-1
  - what
- id: execowner
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  data: '0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000033fc2e887f105ff60ec65f5b698967634b398f69000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner calling execute directly moves USDT out of the account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execother
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000033fc2e887f105ff60ec65f5b698967634b398f69000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: not Owner or EntryPoint
  says: any other caller is refused
  for:
  - evidence-2
  - what
- id: upgowner
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  data: '0x4f1ef28600000000000000000000000010c14bf223735f7a3f7a257bf20a51555e2c81fe00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgother
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x4f1ef28600000000000000000000000010c14bf223735f7a3f7a257bf20a51555e2c81fe00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only owner
  says: other callers, the EntryPoint included, cannot upgrade it
  for:
  - evidence-2
  - what
- id: init
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x33fc2e887f105ff60ec65f5b698967634b398f69'
  reverts_with: '0xf92ee8a9'
  says: initialize, the only writer of slot 0, is already used (InvalidInitialization)
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  is: 189960000
  says: 189.96 USDT
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  is: 13736316
  says: 13.74 USDC
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  is: 7341552187824789
  says: 0.0073 ETH
  for:
  - evidence-3
  - whose
- id: replay8151
  replay: '0xf508272b1f05452e97145bef231f5fd03589d9cb442366d22ba1620c5813507f'
  run: eip8151
  ok: true
  says: another account of the same code passes under EIP-8151 alone
  for:
  - notes
- id: epexec
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000033fc2e887f105ff60ec65f5b698967634b398f69000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute is not refused to the EntryPoint, a caller other than the owner
  for:
  - evidence-2
- id: selfupg
  call: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  from: '0x012897f24d85dae1a19e6e3ac12cb59ee8a34617'
  data: '0x4f1ef28600000000000000000000000010c14bf223735f7a3f7a257bf20a51555e2c81fe00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: upgradeToAndCall is not refused to the account itself, so a signed operation can upgrade through execute
  for:
  - evidence-2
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
- who: r-012897f2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''other callers are refused'' is false: execute also accepts the EntryPoint, and
    upgradeToAndCall also accepts the account itself, so a signed operation can upgrade. It should say that apart
    from the owner, only the EntryPoint (execute) and the account itself (upgrade) are accepted. (the card was edited
    after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An ERC-4337 account (EIP-1967 proxy to the unverified implementation 0x10c14bf2, EntryPoint v0.6)
    whose owner 0x33fc…8f69, a key without code, signs user operations by ECDSA. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL (was LOW): if the owner''s account takes real code only the signed path
    through the EntryPoint is lost; the owner can still call execute and upgradeToAndCall directly, so nothing is
    locked ($217 held). Fix: none needed beyond using the direct path, or upgrading to code that accepts ERC-1271.
    This row carries the card of the family of 46 proxies that run this code, per the lead''s family rule on #660;
    the other 45 are copies. Reader correction on the refuter''s one objection: evidence-2 said other callers are
    refused, but execute also accepts the EntryPoint and upgradeToAndCall the account itself; the bullet now says
    so, with the refuter''s two calls as checks.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: validok/validbad show ECDSA-only userOps to owner 0x33fc (no 1271 selectors); execowner and upgowner show the owner's direct calls work, a PQ-19 shortcut loss"
  claims: "085d704228eae931ffdb068eedc77bcbe8f202c911e16a9bb8a5d99e0d9ccb60"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the other findings are copies at other addresses."
  claims: "7056030f0f6277691810de97755cfb63e8c265e354fc0f2498b8963e04c2ee32"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "1d2fd5624ad5466f91908ab71ec43e3e8cea15f05b4f09663eabd001553c5ad4"
related: []
---

## What happens

This ERC-4337 account runs user operations only when an ECDSA signature recovers to its stored owner; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [account code](https://etherscan.io/address/0x10c14bf223735f7a3f7a257bf20a51555e2c81fe#code) accepts the owner's signed [operation](https://etherscan.io/tx/0xd6e507c73e065d9542e360d1a5b151b428d2e719ecd2de7b4634bc9fe2bde5e4) by ECDSA and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x33fc2e887f105ff60ec65f5b698967634b398f69), a key without code, can call execute and upgradeToAndCall directly; besides it, only the EntryPoint may execute and only the account may upgrade.
- The [account](https://etherscan.io/address/0x012897f24d85dae1a19e6e3ac12cb59ee8a34617) holds 189.96 USDT, 13.74 USDC and 0.0073 ETH of its owner's.

## Reviewer notes

### Mechanism

EIP-1967 proxy delegating to an unverified ERC-4337 account for EntryPoint v0.6 (0x5ff1...2789), shaped like SimpleAccount built with OpenZeppelin 5. validateUserOp, callable only from the EntryPoint, hashes the operation, recovers the signature by a full-gas call to the precompile and compares the result with the owner in slot 0; a mismatch returns 1 (validation failed). Run on this account's last operation it returns 0, and 1 for the same signature over another hash. execute and executeBatch accept the EntryPoint or the owner as caller; upgradeToAndCall and withdrawDepositTo accept the owner or the account itself. The owner check is a plain caller comparison with slot 0, so an owner whose account takes real code still acts by direct call. Slot 0 is written only by initialize, already used (initialized version 1). No isValidSignature function exists, so a signer with code is never asked through ERC-1271. Under EIP-8151 an owner with real code recovers nothing, every user operation fails validation and the EntryPoint reverts it; bundled and sponsored flows stop, direct control stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 46 addresses run this code.
- Ruled out: A rotation setter: none (no transferOwnership); slot 0 changes only by initialize, which reverts InvalidInitialization, or by an upgrade the owner calls. The row's old root issue was the upgrade-only signer; the owner's direct calls make it the signed-shortcut case.
- Ruled out: Locked funds: the owner calls execute and upgradeToAndCall directly (eth_call from the owner succeeds), so nothing is locked if it migrates.
- Ruled out: Not in use: the proxy is initialized, its owner is set and its last operation (block 25,855,179) moved USDT through the EntryPoint.
- Ruled out: Key state: the owner has no code and no delegation, and has sent no transaction itself (nonce 0); it signs user operations.
- Ruled out: Breaks by itself: the family's one replay (another account, 0x2c81466b..., same code) succeeds under EIP-8151 alone; this account's own operations were not replayed. A signed verification gas limit too tight for the dearer recovery would be a sender-gas-limit question for the wallet software, not shown here.
- Ruled out: Bundler-level voiding of pending operations belongs to the EntryPoint, not to this account.
- Ruled out: Copies: the study's tables put 46 more addresses in this code family; each is its own wallet, not rated with this one and not read here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
