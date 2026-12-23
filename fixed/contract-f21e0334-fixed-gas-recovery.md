---
id: contract-f21e0334-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; its TEL locks after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  code: bytecode
  code_url: https://etherscan.io/address/0xf21e0334d97ce415c55a1712b61ab02d8791e2e4#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the 800,000 TEL to a new wallet before EIP-8151 activates; this code has no upgrade path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
  - what
- id: keycheck
  bytecode: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  has: 8054158115171561025457fe5b60e43593506101043592506101243591506102718284868861
  says: the first recovered key needs a non-zero slot, then the second signature is recovered
  for:
  - what
- id: nodelegate
  code: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: k1
  storage: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  slot: '0x0000000000000000000000008e10115174787026fef9ae299a8a1afdba73abc6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x8e10…abc6 is a stored key at 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  slot: '0x000000000000000000000000bcad053cd710694684e002477b0dbd4ab2713446'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xbcad…3446 is a stored key at 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k3
  storage: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  slot: '0x0000000000000000000000001495e0537391281a94ce54b160d4b16a996b62c2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1495…62c2, added by the latest signed call, is a stored key at 1
  for:
  - evidence-2
- id: c1
  code: '0x8e10115174787026fef9ae299a8a1afdba73abc6'
  is: empty
  says: key 0x8e10…abc6 has no code
  for:
  - notes
- id: c2
  code: '0xbcad053cd710694684e002477b0dbd4ab2713446'
  is: empty
  says: key 0xbcad…3446 has no code
  for:
  - notes
- id: lasttx
  tx: '0x0dc8cc02fa75a8a8aa83053f7a5f687904d7b136eec11fe616719713f5f49505'
  to: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  ok: true
  says: the latest signed call (send, to the wallet itself, adding key 0x1495…62c2) succeeded
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x32729be29ab4b77bb7a188be97fdfa7b91851a4e946920aef7275eee8790860d000000000000000000000000000000000000000000000000000000000000001c785735c2992fc5de3e3d2293c67a83a11f1795ab3d01918c7de40fee386443646e48405c022d4aa48db9c06216c6cde1e85ccdbd715aea453f7e50446c670190'
  is: '0x0000000000000000000000008e10115174787026fef9ae299a8a1afdba73abc6'
  says: the first signature of the latest signed call recovers 0x8e10…abc6
  for:
  - action
  - evidence-2
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x32729be29ab4b77bb7a188be97fdfa7b91851a4e946920aef7275eee8790860d000000000000000000000000000000000000000000000000000000000000001b1d6dca9ffb2f25be0ccf5a9c9ca1404036ae648cc43da0a7af0701039e9c5afe1f5d5dff7bac8a69c412f55f3f9d82434f56794370fae1eca060c4d4ee6c8cb7'
  is: '0x000000000000000000000000bcad053cd710694684e002477b0dbd4ab2713446'
  says: the second signature of the latest signed call recovers 0xbcad…3446
  for:
  - action
  - evidence-2
  - what
- id: state
  storage: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  slot: '0x0'
  is: '0x9307bca625acccde0020000c0000000000000000000000000000000000000000'
  says: slot 0 holds the wallet's prefix and the counter lanes; lane 9 is at 3, the rest at 0
  for:
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  is: '80000000'
  says: the wallet holds 800,000.00 TEL (2 decimals)
  for:
  - action
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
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
  says: 'the study''s replay record: the copy''s transfer passes today and fails under EIP-8151 with no signer migrated'
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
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
  - '0xf21e0334d97ce415c55a1712b61ab02d8791e2e4'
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
  note: "tools/verify_card.py, another model, from --prepare: Runtime at block has STATICCALL(0x0c00, 0x01) then INVALID at 0xc5; keys k1,k2 still at 3, slot-0 prefix/lane/deadline guards are signer-set, so path live; replay fails under EIP-8151"
  claims: "43f6febedc914dd3ee5667416cfcb23c03391b7c08b4b652ac4e093eb634e857"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both value paths recover two stored keys with no code, and no owner, pause or upgrade exists."
  claims: "656459a0130a32fcd0516d28bdf67de78627c16f51363f5b6e726cc05e7a59af"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas recovery call ending in INVALID; dispatch has no other exit; level-3 keys set without code, slot 0 counter open, path stated live"
  claims: "e9dc21d17fae4038e60a47f4c28d1dd8dab336ed6b33028afd37a8beb9554474"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; both stored keys live and TEL reads 800,000 at 2 decimals."
  claims: "804e6fd9f20bb6c294d195e6321e2a2916bfb32d0dd7f99160d7c17cee310fd0"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and gives the recovery precompile exactly 3,072 gas for each check. Its signed path is live: the keys can still sign. Under EIP-8151 a recovery costs at least 3,200 gas, so every check fails and its 800,000 TEL can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf21e0334d97ce415c55a1712b61ab02d8791e2e4#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [The latest signed call](https://etherscan.io/tx/0x0dc8cc02fa75a8a8aa83053f7a5f687904d7b136eec11fe616719713f5f49505), in 2022, carries signatures of two stored keys and adds a third key.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, the same code as 17,653 wallets. The subroutine at 0xa2 runs STATICCALL(gas 0x0c00, address 0x01) and hits INVALID when the call fails. 0x9d55b53f (send ETH or call) hashes 0x19 0x00, the wallet address, the first 100 bytes of calldata and the data; it recovers two signatures: the first must hold a non-zero value at the storage slot named by its address, the second must hold 3. A counter in slot 0 (ten 18-bit lanes, each chosen and raised by the signer) and a deadline in the signed word are the only other guards; slot 0 still carries the wallet's prefix, so a new signed call passes them today. 0xf063042d (send tokens) uses the same subroutine twice, then a token transfer that forwards all gas. 0x7065cb48, 0x173825d9 and 0x7fb372b0 change keys and require msg.sender to be the wallet, so they run only inside a signed call. The latest signed call (block 14,148,833) recovers 0x8e10…abc6 and 0xbcad…3446, both at 3 and without code, and adds 0x1495…62c2 at 1. Under EIP-8151 a recovery costs 3,200 (warm) or 6,100 (cold), above 3,072, so every signed call fails and nothing can leave: the fallback only stops, and there is no DELEGATECALL or SELFDESTRUCT.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet itself as caller, and the runtime holds no DELEGATECALL or SELFDESTRUCT.
- Ruled out: a migration notice: the failure needs nobody to migrate; a copy's transfer fails under EIP-8151 with no signer code.
- Ruled out: a closed path: slot 0 keeps the wallet's prefix and the counters and deadline are set by the signer, and the two keys of the latest signed call are still stored at 3.
- Ruled out: ETH: the wallet holds none at the block; what it holds is 800,000 TEL, a token the registry does not price, so the value reads $0.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; no claim changed; checked again and confirmed by another model family (DeepSeek).
