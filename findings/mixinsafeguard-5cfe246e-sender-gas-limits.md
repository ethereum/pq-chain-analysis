---
id: mixinsafeguard-5cfe246e-sender-gas-limits
format: 2
title: Guarded Safe transactions with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A recovery costs 3,100 more cold; the placed transaction kept 2,025 spare, so its limit fails on
  activation day.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  name: MixinSafeGuard
  code: verified
  code_url: https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the account that submits this Safe's transactions re-estimate its gas limit under EIP-8151 before activation.
evidence_level: onchain
checks:
- id: tx-placed
  tx: '0xaf9652738d95968e5f76b3b624f0c6d2a9b0ba4b8a0656b513891d0a40a2a370'
  to: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  ok: true
  says: 'the placed Safe transaction succeeded, using 108,026 of its 110,051 limit: 2,025 spare, both signatures
    eth_sign type'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-slot
  storage: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  says: the Safe's guard slot holds this guard at the study block
  for:
  - notes
- id: guard-at-tx
  storage: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  at: 26350264
  is: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  says: the same slot held this guard when the placed transaction ran
  for:
  - notes
- id: safe-version
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: VERSION()(string)
  args: []
  is: 1.4.1
  says: the Safe the transaction calls is a 1.4.1 Safe
  for:
  - notes
- id: safe-singleton
  storage: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  slot: '0x0'
  is: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  says: the proxy's singleton slot holds the 1.4.1 mastercopy whose code runs the Safe's checks
  for:
  - notes
- id: threshold
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: 'the Safe''s threshold is 2: its own signature check recovers two owner signatures'
  for:
  - what
- id: safe-owners
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x0cb983aa39d3876d2fa90e237e0be62e3ce81dd1'
  - '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff'
  - '0xa528a6939e9e409fefcd8c4cb063a62eba0817ea'
  says: the Safe has three owners, one of them the guard's observer
  for:
  - what
- id: observer
  call: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  fn: safeObserver(address)(address)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff'
  says: the guard holds an observer key for this Safe
  for:
  - notes
- id: last-write
  call: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  fn: safeLastTxTime(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 1793901359
  says: the guard's last write for this Safe is 1,793,901,359, the placed transaction's block timestamp
  for:
  - notes
- id: hook-write
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 76
  has: safeLastTxTime[msg.sender] = block.timestamp;
  says: the guard's post-execution hook writes that timestamp after every transaction it guards
  for:
  - notes
- id: recovers-first
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 62
  has: address currentSigner = recoverSignerAddress(signatures, txHash, 0);
  says: the guard recovers the first signature of each guarded transaction
  for:
  - evidence-1
  - justification
  - what
- id: recovers-second
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 64
  has: currentSigner = recoverSignerAddress(signatures, txHash, 1);
  says: when that first signer is not the observer, the guard recovers the second
  for:
  - evidence-1
- id: plain-ecrecover
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 104
  has: return ecrecover(txHash, v, r, s);
  says: the recovery is a plain ecrecover, with no gas amount set in code
  for:
  - evidence-1
  - what
- id: all-gas
  bytecode: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  has: 9080840390855afa
  says: 'the guard''s recovery calls take GAS, all remaining gas: no fixed amount'
  for:
  - evidence-1
  - what
- id: no-fixed-3000
  bytecode: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  has: 610bb8
  absent: true
  says: 'no 3,000-gas push in the guard''s code: no fixed gas amount'
  for:
  - notes
- id: safe-ecrecover
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the Safe's own signature check recovers owner signatures with plain ecrecover
  for:
  - notes
- id: eth-sign-branch
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: 'a signature type over 30 is recovered the same way: both placed signatures are that type'
  for:
  - notes
- id: guard-call
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 75f0bb528f8f8f8f8f8f8f8f8f8f8f33
  says: the Safe's code calls its guard's checkTransaction with the eleven arguments and the caller
  for:
  - notes
- id: singleton-gas
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 9080840390855afa
  says: 'the mastercopy''s recovery calls take GAS too: no fixed amount in the Safe''s code'
  for:
  - notes
- id: singleton-no-3000
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 610bb8
  absent: true
  says: no 3,000-gas push in the Safe's code either
  for:
  - notes
- id: txhash
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)(bytes32)
  args:
  - '0xa974c709cfb4566686553a20790685a47aceaa33'
  - 0
  - '0xa9059cbb00000000000000000000000075bbded46be059da7a3985f1d560c5629abefdf300000000000000000000000000000000000000000000003635c9adc5dea00000'
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 217
  is: '0xc252b3a6204b82adad85c1307f7d2f07cec23a68ef1062b9c7e943d1f0202cf5'
  says: the hash the guard recovers over for the placed transaction equals the one the Safe emitted
  for:
  - notes
- id: emitted-hash
  logs: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  topic: '0x442e715f626346e8c54381002da614f62bee8d27386535b2521ec8540898556e'
  topics:
  - '0xc252b3a6204b82adad85c1307f7d2f07cec23a68ef1062b9c7e943d1f0202cf5'
  from: 26350264
  to: 26350264
  count: 1
  says: the Safe emitted that hash as its transaction hash in the placed transaction
  for:
  - notes
- id: sender-plain
  code: '0x54e7db1ce1df1fe7a84b1570f18d220001ea8ece'
  is: empty
  says: the placed transaction's sender is a plain account that sets its own gas limit
  for:
  - action
- id: safe-xin
  call: '0xa974c709cfb4566686553a20790685a47aceaa33'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 81000000000000000000000
  says: the Safe it guards held 81,000 XIN at the block
  for:
  - evidence-3
- id: xin-symbol
  call: '0xa974c709cfb4566686553a20790685a47aceaa33'
  fn: symbol()(string)
  args: []
  is: XIN
  says: the token the placed transaction moved out is XIN
  for:
  - evidence-3
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 750000000006789000000
  says: the Safe held 750 ETH at the block
  for:
  - evidence-3
- id: other-deploy
  call: '0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203'
  fn: safeObserver(address)(address)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: '0x0000000000000000000000000000000000000000'
  says: the family's other deployment holds no observer entry for this Safe
  for:
  - notes
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change prices each successful recovery 3,100 gas more cold (200 warm)
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5cfe246e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: MixinSafeGuard, the live deployment (verified source; the copy of the removed 0xd1bb6a77 this row
    was added from): a registered Safe 1.4.1 transaction guard on Safe 0xA82bCC5b, recovering the Safe''s owners''
    signatures for every guarded transaction. The row''s claim holds: the placed transaction 0xaf9652738 (block
    26,350,264) succeeded using 108,026 of its sender''s 110,051 gas (2,025 spare), its access list is empty so
    the first recovered owner is cold, and the Safe''s own checkSignatures plus the guard''s two recoveries put
    at least three recoveries on the path (threshold 2 + the guard''s), the first cold one costing 3,100 more under
    EIP-8151 - above the 2,025 spare - with all three owners'' code empty so recoveries still succeed and pay the
    added price. PQ-18, LOW: whoever sends the Safe transaction fixes it by re-estimating the limit; the card stays
    a candidate because no replay run exists for the transaction, so ''more gas fixes it'' rests on the all-gas
    ecrecover calls in the guard''s and mastercopy''s bytecode (the author''s eth_call bisect put the least passing
    gas 845 above what the transaction used). The observer''s own migration notice is named in ruled_out as a separate
    issue. Refuter agreed with no objections (24 re-run checks); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the guard slot of Safe 0xA82bCC5b (a verified 1.4.1 Safe, threshold 2, three owners) holds this address both at the placed transaction's block and at the study block (slot re-read twice); the placed transaction succeeded using 108,026 of its sender's 110,051 gas, its two owner signatures are eth_sign-type and recovered with plain ecrecover over the prefixed hash (Safe.sol line 325), and the guard recovers the first signature (line 62) and, the first not being the observer, the second (line 64), all with all-gas calls (bytecode 9080840390855afa in both the guard and the mastercopy, no 3,000 push in either); the cited transaction summary shows four ecrecover calls recovering the two owners, the first accesses cold, and 3,100 cold exceeds the 2,025 spare, so the sender's limit fails on activation day while all recoveries still succeed (all three owners codeless). The author's eth_call bisect (least passing gas 109,206 at the block before) confirms the limit covers today with only 845 to spare, far under the added price. LOW and liveness fit: the sender re-estimates and resends; the two open questions (no published replay run for the placed transaction, and whether other Safes register this guard, which a mapping scan would answer) keep it a candidate honestly. The Safe's holdings (81,000 XIN at 18 decimals, 750 ETH via Multicall3) re-read correctly and give the reader the stake. No fixed gas amount anywhere, so PQ-18 and not PQ-14; no other card covers this address or issue."
  claims: "85cc69b82d62d253444d1fe05c51335f3ccd6b77312d5beabc749548021e7cae"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the guard slot, the code's all-gas recoveries, the plain-key owners and the receipt's 2,025 spare gas all re-read as stated; the first cold recovery alone costs 3,100 more, so the claim holds"
  claims: "85cc69b82d62d253444d1fe05c51335f3ccd6b77312d5beabc749548021e7cae"
related: []
---

## What happens

This guard sits on a 2-of-3 Safe and recovers its transaction signers with the ecrecover precompile, given all gas. The placed transaction left 2,025 of its 110,051 limit spare; its checks recover at least three signatures, the first alone costing 3,100 more, so it fails under the change.

## Evidence

- The [guard](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) recovers the first signature of each guarded transaction, and the second when it is not the observer, with plain ecrecover.
- [The placed transaction](https://etherscan.io/tx/0xaf9652738d95968e5f76b3b624f0c6d2a9b0ba4b8a0656b513891d0a40a2a370) used 108,026 of its 110,051 limit: 2,025 spare, less than one recovery's added price.
- The Safe it guards [held 81,000 XIN and 750 ETH](https://etherscan.io/address/0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb) at the block.

## Reviewer notes

### Mechanism

execTransaction checks the owner signatures first: threshold 2, both placed signatures eth_sign type (v 32), each recovered with plain ecrecover over the prefixed hash (line 325) — 0x0cb983aa… and 0xa528a693…, two of the three owners, each first access in the transaction: cold. It then calls this guard with all remaining gas (line 177; the call with eleven arguments and the caller is in the mastercopy's bytecode). The guard rebuilds the signed hash (0xc252b3a6…, the hash the Safe emitted) and recovers the first signature (line 62): 0x0cb983aa…, not the observer 0x6861c35e…, so it recovers the second (line 64): 0xa528a693…, also not the observer, so the lock check (lines 67-72) never runs. The guard's two recoveries re-touch accessed accounts: warm. The change adds 3,100 per cold recovery and 200 per warm one; the first recovery alone exceeds the 2,025 spare. An eth_call bisect at the block before, from the sender with the same calldata, puts the least passing gas at 109,206, 845 above use; the sender 0x54e7db1c… is a plain account, not an owner. The Safe held 81,000 XIN and 750 ETH at the study block; the guard's last write for it is the placed transaction's timestamp: nothing has run through this guard since.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the guard's recovery is a plain ecrecover with no 3,000-gas push, and the Safe's own recovery is the same; the limit that fails is the sender's.
- Ruled out: the failure being something else: the transaction succeeded at the block, and its inner call is a plain token transfer with no other signed step.
- Ruled out: the guard not being in use, or another copy acting: the Safe's guard slot reads this address at both blocks, its observer entry here is set, the guard's last write for it is the placed transaction's timestamp, and the family's other deployment holds no observer entry for this Safe.
- Ruled out: the observer's migration notice folded in here: when the observer's account takes real code its signature stops matching and the lock with it — a separate issue of this code.
- Ruled out: 'more gas fixes it' measured by a replay: the published record has no run of this transaction; it rests on the code forwarding all remaining gas to the recovery calls.

### Questions

- The published replay record holds no run of the placed transaction 0xaf9652738…: its eip8151 and eip8151_more_gas runs would confirm the failure and size the fix; until then the card rests on the receipt, the code path and the change's prices.
- Whether other Safes also register this guard: registrations sit in its safeObserver mapping and its registration logs, which this review does not scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
