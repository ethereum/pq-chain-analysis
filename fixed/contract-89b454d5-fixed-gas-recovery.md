---
id: contract-89b454d5-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; Telcoin stuck after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and the code has no upgrade path, so only a new wallet avoids
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x89b454d50cb8808e55ecb3890815b6be5acd73e6#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the Telcoin balances to a new wallet before EIP-8151 activates; this code has no upgrade
  path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: selfonly
  bytecode: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
- id: nodelegate
  code: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: lasttx
  tx: '0xa9258d70de5d391142d51c6c7fb8066683b5f487d119b5bf9a9eaed943205c44'
  to: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  ok: true
  says: the wallet's latest signed call, adding a key, succeeded
  for:
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1c4f96d25219f5eb4e30ca30a794d8540a930eaed5d6927d8e4155e2adb301df000000000000000000000000000000000000000000000000000000000000001bf260c5815838069b3fd03b599d6a13fba0901b2e0efada29e507cebe48cf180471695a198f09debd07237dbfd6dd9944f201cfc8e5a284af94a5d59938a9a42a'
  is: '0x0000000000000000000000007274e525c120e9127f7e430835ffa312363b9c81'
  says: the first signature of the latest signed call recovers 0x7274e525…
  for:
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1c4f96d25219f5eb4e30ca30a794d8540a930eaed5d6927d8e4155e2adb301df000000000000000000000000000000000000000000000000000000000000001b94b7bc3c58c3d504bb63841a388dc9b195d1dc31046dab796994f46ca7b121f044ab76747ae0a0cd59601992b5ddebca20fa16f6726d6908ac4ca78002c6c291'
  is: '0x0000000000000000000000005a9fbb823eb3e23babde60e6308c7b91b2e7fdee'
  says: the second signature of the latest signed call recovers 0x5a9fbb82…
  for:
  - what
- id: k1
  storage: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  slot: '0x0000000000000000000000007274e525c120e9127f7e430835ffa312363b9c81'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x7274e525… is a stored key of level 3
  for:
  - action
  - what
  - whose
- id: k2
  storage: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  slot: '0x0000000000000000000000005a9fbb823eb3e23babde60e6308c7b91b2e7fdee'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x5a9fbb82… is a stored key of level 3
  for:
  - action
  - what
  - whose
- id: k3
  storage: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  slot: '0x000000000000000000000000e2adf7cf77ecb3e6f3e5306917b53a92133d4e94'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xe2adf7cf…, added by the latest signed call, is a stored key of level 1
  for:
  - what
- id: c1
  code: '0x7274e525c120e9127f7e430835ffa312363b9c81'
  is: empty
  says: key 1 has no code
  for:
  - notes
- id: c2
  code: '0x5a9fbb823eb3e23babde60e6308c7b91b2e7fdee'
  is: empty
  says: key 2 has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  is: '94494600'
  says: the wallet holds 944,946.00 TEL (2 decimals)
  for:
  - action
  - evidence-2
  - what
  - whose
- id: telold
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  is: '794542000'
  says: the wallet holds 7,945,420.00 of the older Telcoin token (2 decimals)
  for:
  - evidence-2
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-3
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-3
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-3
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: 'the study''s replay record: the copy''s transfer passes under today''s rules and fails under EIP-8151 with
    no signer migrated'
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b454d50cb8808e55ecb3890815b6be5acd73e6'
  is: '1000000000000000000'
  says: the wallet holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode 0xa2-0xcf gives ecrecover STATICCALL gas 0x0c00 then INVALID on failure; keys k1/k2 hold 3 and slot 0 lane nonces are low, so the path is live"
  claims: "a262fca37c0c7733cbddd6f93313208299f1c8316dcaf9bfb93599ece53c8464"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both value paths recover two stored keys with no code, and no owner, pause or upgrade exists."
  claims: "9db6b8471cbb418dce38b6b6f4df4ad39ef415430266809a48473a356fb6eded"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas recovery call ending in INVALID; dispatch has no other exit; level-3 keys set without code, path stated live; TEL and older TEL read"
  claims: "fbb36871b23c78b846ff77e42fa116dbdc62dc46c02ba8a8d8df4999b60a101b"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; keys live and both Telcoin balances read at 2 decimals."
  claims: "93a4f499e1e81de2020be3be947e0c6db56fc744a30ede2804b86c662b8d70a7"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Its keys are set and its signed path is open. Under EIP-8151 a recovery costs more, so every check fails and its Telcoin can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x89b454d50cb8808e55ecb3890815b6be5acd73e6#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- The wallet holds 944,946.00 [TEL](https://etherscan.io/token/0x467bccd9d29f223bce8043b84e8c8b282827790f?a=0x89b454d50cb8808e55ecb3890815b6be5acd73e6) and 7,945,420.00 of the older Telcoin token, and no ETH.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Runtime 1,041 bytes, unverified, same code hash as the filed copy. The subroutine at 0xa2 writes (hash, v+27, r, s) and runs STATICCALL(gas 0x0c00, 0x01); a failed call hits INVALID, so the whole call reverts. 0x9d55b53f (send ETH or call with data) hashes 0x1900 || this address || calldata[0:0x64] || the call data, recovers two signatures: the first recovered address must have a non-zero slot value, the second must hold 3; then slot 0 checks a wallet prefix, a per-lane nonce and a signer-chosen expiry, and a CALL forwarding all gas pays out. 0xf063042d (send tokens) does the same with up to three recoveries, all through 0xa2, and pays with transfer(). 0x7065cb48, 0x173825d9 and 0x7fb372b0 change keys and require msg.sender == the wallet, so they run only through a signed call. No DELEGATECALL, CALLCODE or SELFDESTRUCT; fallback is STOP. The latest signed call (block 13,569,975, addOwner of 0xe2adf7cf…) recovers 0x7274e525… and 0x5a9fbb82…, both holding 3 at the block; 0xe2adf7cf… holds 1. Keys are EOAs with no code. Path is live: keys set, no pause flag, nonce and expiry are per call. Under EIP-8151 a recovery costs 3,200 or 6,100 gas, above 3,072, for every signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: seven functions in the dispatcher and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet as caller, no DELEGATECALL, CALLCODE or SELFDESTRUCT in the runtime.
- Ruled out: another exit for the tokens or ETH: both payouts sit behind the same recoveries; the fallback only stops.
- Ruled out: a migration notice: the failure needs nobody to migrate; a copy's real transfer fails under EIP-8151 with no signer code.
- Ruled out: a closed path: three keys hold non-zero values at the block, and the latest signed call (block 13,569,975) succeeded.
- Ruled out: the dollar value: the tool counts $0 because Telcoin is not a priced token; the earlier board figure of $1,384 was the TEL balance.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; no claim changed; checked again and confirmed by another model family (DeepSeek).
