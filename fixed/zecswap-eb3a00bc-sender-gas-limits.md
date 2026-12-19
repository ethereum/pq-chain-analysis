---
id: zecswap-eb3a00bc-sender-gas-limits
format: 2
title: ZecSwap readyWithSig calls relayed with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 2 of 6 signed calls found had under 400 gas to spare, below the 3,100 more; the relayer can raise
  its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  name: ZecSwap
  code: verified
  code_url: https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 138
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Have relayer 0xc175f598 re-estimate readyWithSig gas limits under EIP-8151 rules before sending.
evidence_level: onchain
checks:
- id: rws
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  lines:
  - 315
  - 323
  has: function readyWithSig(bytes32 id, Terms calldata terms, uint64 deadline, bytes calldata signature)
  says: readyWithSig marks a reverse escrow ready on a signature
  for:
  - evidence-3
  - what
- id: rws-check
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 321
  has: _checkSignature(terms.maker, keccak256(abi.encode(READY_TYPEHASH, id, deadline)), signature);
  says: the signature must be terms.maker's, the escrowing user's key in a reverse escrow
  for:
  - evidence-3
  - what
- id: ecr
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  lines:
  - 534
  - 536
  has: if (recovered == address(0) || recovered != signer) revert BadSignature();
  says: the signature is recovered with ecrecover and must match the named signer
  for:
  - evidence-3
  - what
- id: gas-all
  bytecode: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  has: 80840390855afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: tx-r1
  tx: '0xa43cffd29954477cc410ce55892891f59542c5492f0fce21b6356997c2205a65'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: 'readyWithSig from 0xc175f598, block 26,270,616: limit 45,160, least that passes 44,780 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-r2
  tx: '0x6b477676bc90f6e64b83a55e34865bbd34f929a148c13e1690a3fc433aedf93d'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: 'readyWithSig from 0xc175f598, block 26,386,764: limit 45,123, least that passes 44,744 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-p1
  tx: '0x593936270e771bc32e353e20f16823140ee7adc06c22da48decb2a13a6bcbe51'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: 'a payout, block 26,333,016: limit 954,838, least that passes 944,710 (eth_call bisect)'
  for:
  - justification
  - what
- id: tx-p2
  tx: '0x01481d8c72d0cde3c26200f61a43e22d5a15bb98839f83f141d50a40483551a5'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: 'a payout, block 26,373,395: limit 949,183, least that passes 939,023 (eth_call bisect)'
  for:
  - justification
  - what
- id: key1
  code: '0x0d405cc2b42c7e61e1e2e0c036f3c6a72039a911'
  is: empty
  says: the key that signed the first readyWithSig has no code
  for:
  - evidence-2
  - what
- id: key2
  code: '0xcbf3e63d28d70ff5765cfbe682ab377536e810cf'
  is: empty
  says: the key that signed the last readyWithSig has no code
  for:
  - evidence-1
  - what
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  is: '137839301'
  says: ZecSwap holds 137.84 USDC at the block
  for:
  - whose
- id: maker-bal
  call: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x4370eeaa6becf1daef21deeb0379eb7f6caef7ef'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '137839301'
  says: all of it is the inventory of 0x4370eeaa, which deployed the contract
  for:
  - whose
- id: deploy
  tx: '0x9a1f10e785f6bed8c9e3dbe17d85adc9e70844ee8694468b991d688518bea7ee'
  ok: true
  says: 0x4370eeaa's transaction that created this contract, block 26,250,774
  for:
  - whose
- id: deposit
  tx: '0x118fee82cdb2f439860008563ce6224652e7a5553419dab1624ff4ca070217fa'
  to: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  ok: true
  says: the deployer 0x4370eeaa deposited its inventory, block 26,250,810
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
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
- who: r-eb3a00bc, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''2 of its 4 signed calls'' is false: relayer 0xc175f598 sent only the two readyWithSig
    calls; the two direct payouts came from 0xcbcb5f57. Fix: ''Relayer 0xc175f598 sent both readyWithSig calls found,
    with limits 380 and 379 above the least that passes; a cold recovery costs 3,100 more.''; justification: ''2
    of 4 signed calls found'' omits the 2 openReverse recoveries relayed through 0xac9f360a (over 2.4M gas spare).
    Fix: ''2 of 6 signed calls found had under 400 gas to spare, below the 3,100  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ZecSwap: readyWithSig recovers a per-escrow key (cold, +3,100) with no fixed gas; both readyWithSig
    calls found (relayer 0xc175f598) had limits 380 and 379 above the least that passes (both bisected); 2 of 6
    signed calls; path open. LOW PQ-18, liveness, candidate, whose operator (deployer''s inventory). Refuter''s
    sender and count fixes applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

ZecSwap marks a reverse escrow ready on its escrowing user's signature, recovered with ecrecover at no fixed gas amount. Relayer 0xc175f598 sent both readyWithSig calls found, with limits 380 and 379 above the least that passes; a cold recovery costs 3,100 more.

## Evidence

- [The last readyWithSig found](https://etherscan.io/tx/0x6b477676bc90f6e64b83a55e34865bbd34f929a148c13e1690a3fc433aedf93d), on 2026-11-10, set a limit 379 above the least that passes.
- [The first one](https://etherscan.io/tx/0xa43cffd29954477cc410ce55892891f59542c5492f0fce21b6356997c2205a65), on 2026-10-25, also from relayer 0xc175f598, set a limit 380 above the least that passes.
- [readyWithSig](https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code) checks the escrowing user's ecrecover signature before marking the escrow ready.

## Reviewer notes

### Mechanism

readyWithSig (ZecSwap.sol 315-323) loads the swap from its terms, requires a reverse escrow (320) and calls _checkSignature on terms.maker (321), which builds the EIP-712 digest and calls ecrecover (534-536); the STATICCALL to the precompile takes GAS (bytes 80840390855afa), so no fixed gas amount. In a reverse escrow terms.maker is the escrowing user's per-escrow key (openReverse 293-305), an account without code that never sends; a relayer sends its calls. The key is touched nowhere else in the call, so its recovery is cold: 3,100 more under EIP-8151. Logs from deployment (block 26,250,774, 2026-10-22) to block 26,538,999 show 16 transactions: 2 readyWithSig, 2 payout and 2 openReverse (through Railgun's relay contract 0xac9f360a) recover a signature. Receipts and eth_call bisects (block before, original sender, same calldata, value 0): readyWithSig 0xa43cffd2 (block 26,270,616) limit 45,160, least that passes 44,780; 0x6b477676 (block 26,386,764) limit 45,123, least 44,744. Both from relayer 0xc175f598. Payouts 0x59393627 (954,838 vs 944,710) and 0x01481d8c (949,183 vs 939,023) are about 10,100 above, more than one recovery's 3,100.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery's STATICCALL takes GAS; the shortfall is the relayer's limit.
- Ruled out: the two payouts by 0xcbcb5f57: 10,128 and 10,160 above the least that passes, above 3,100 for their one recovery; the replay of 0x01481d8c passes under EIP-8151.
- Ruled out: the two openReverse calls: sent to Railgun's relay contract 0xac9f360a with limits about 2,400,000 above gas used; not this contract's senders, and not tight.
- Ruled out: a closed path: at the block RAILGUN is set and the maker holds 137.84 USDC; after the block, on 2026-11-30, it withdrew it all (0 at block 26,538,999), but anyone can still deposit and open swaps.
- Ruled out: the escrowing users' own notice (a key that takes real code stops counting) is not folded here.

### Questions

- The dossier lists no eip8151_more_gas run for 0x6b477676, so that a higher limit lets readyWithSig pass rests on the code giving the recovery all but 1/64 of the remaining gas (GAS before the STATICCALL) and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
