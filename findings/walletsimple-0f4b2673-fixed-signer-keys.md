---
id: walletsimple-0f4b2673-fixed-signer-keys
format: 2
title: "Two forged keys take this wallet's stake, and its three signers can never change"
status: confirmed
severity: CRITICAL
justification: "Two forged keys take the stake over weeks and the rest at once; the signers were fixed at the start."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  name: WalletSimple
  project:
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991#code
  proxy_of: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  copies: 39659
  family: '0xb7e25106adbf849146fe95f7aef45d02620dd2bed45ef65a05529a92c46a67ae'
  upgradeable: 'no'
  admin: null
value:
  usd: 845573
  whose: mixed
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Merge the stake into validators that pay out to a post-quantum wallet, or exit them, and move the rest there, before keys can be recovered."
evidence_level: executed
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
- study: eip-8151-impact
  who: Claude (source read, one real transaction replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 45 checks hold at block 26,740,000: each of the four hops held only the payer's ETH and sent it only to the signer, who set up this wallet with it; 52.2 of 525.3 ETH paid in is the signers' own, so mixed."
  claims: "da7040d6eb64522a56b8c8015669186b021c33f36173c04f676b115d4eacc241"
- who: "siriusthemaster:reader, Grok"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed: all checks re-ran ok at block 26,740,000; the four hops each held only the payer's ETH and sent it only to the signer, so 52.2 of 525.3 ETH is the signers' own and whose: mixed stays CRITICAL; no question is open."
  claims: "3639eb1ccc797e1db3b61d0bc004a3ec7150ab319414a70183b3134912550a1b"
related:
- walletsimple-004c2681-walletsimple-ecdsa-signers
checks:
- id: recover
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 599
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: two
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 547
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xe8e847cf573fc8ed75621660a36affd18c543d7e'
  file: FlattenedWalletSimple.sol
  line: 251
  has: function init(address[] calldata allowedSigners) external onlyUninitialized {
  says: the three signers are set once, when the wallet is set up
  for:
  - what
  - justification
  - action
  - evidence-1
- id: no-second-init
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  data: '0xc6044c4600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c00000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c436f6e747261637420616c726561647920696e697469616c697a656400000000'
  says: they cannot be set again
  for:
  - justification
  - evidence-1
- id: signer-1
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  fn: isSigner(address)(bool)
  args:
  - '0x6dea518739e869ebbe0b07fc5d2fecf5d47a52d8'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-1-plain
  code: '0x6dea518739e869ebbe0b07fc5d2fecf5d47a52d8'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-2
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  fn: isSigner(address)(bool)
  args:
  - '0x39ad3266c8b3489521ab1997a547272530f8eb96'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-2-plain
  code: '0x39ad3266c8b3489521ab1997a547272530f8eb96'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-3
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  fn: isSigner(address)(bool)
  args:
  - '0xa902432647d5fbd16297c98272aa649c53181022'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-3-plain
  code: '0xa902432647d5fbd16297c98272aa649c53181022'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: two-keys
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x30deff21cfd3993d2ab3e1cc3a0c7d9542896c4683f525bce0ade6c6555ec953': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc2974d978bf146b21ab0c9a20f6eab06436f9ddf5a461abde0d9f85982389be2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'one test signer key sends and another signs: the wallet runs the call, here one that lets an attacker spend
    any USDC it holds'
  for:
  - what
  - evidence-2
  - justification
- id: one-key
  call: '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x30deff21cfd3993d2ab3e1cc3a0c7d9542896c4683f525bce0ade6c6555ec953': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e496e76616c6964207369676e6572000000000000000000000000000000000000'
  says: with one test signer key the same call is refused
  for:
  - evidence-2
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  at: 26738500
  says: "the beacon block root that the validator record names"
  for: [what, evidence-3, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/0f4b2673.tsv"
  says: "its 17 validators with 549 ETH, all of which can be ordered out"
  for: [what, evidence-3, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000f4b26730a1a39c6dee51fd0deab5cc4df7d799100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070023912521500000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000038862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004174a583580532e097e19fc4ee824da8e234ff705f76c997f050a1dbd95c48c06463a713a2b0ce549ffdf009979520ae77b176564b40bb1fb8feb7617b58fbe8871c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x65ce9354a1238628ce60944ea63b70226a13dfca0a7f0359e67317347e5b0898": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b0000000000000000"
  says: "two test keys in signers' places have the wallet order a validator to exit; the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000f4b26730a1a39c6dee51fd0deab5cc4df7d799100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070023912521500000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000038862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004174a583580532e097e19fc4ee824da8e234ff705f76c997f050a1dbd95c48c06463a713a2b0ce549ffdf009979520ae77b176564b40bb1fb8feb7617b58fbe8871c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one key it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000f4b26730a1a39c6dee51fd0deab5cc4df7d79910000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000414df3a025c2bfcbf616d885bda87de522191b15f457eb7a4d6482a79577c368f427e13b4b1e36d013f70cd31122fe9be751b9b01b261192e0bd77e8ff877c8dc61b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x65ce9354a1238628ce60944ea63b70226a13dfca0a7f0359e67317347e5b0898": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "two test keys in signers' places have the wallet order a validator to merge into a stranger's; the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000f4b26730a1a39c6dee51fd0deab5cc4df7d79910000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060862c676f2914214d41fb2476ccb90ae194e6f0ac9c8782ee86bbeb4d71ec04af319193d33a89e50db1cea72939c2de6b958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000414df3a025c2bfcbf616d885bda87de522191b15f457eb7a4d6482a79577c368f427e13b4b1e36d013f70cd31122fe9be751b9b01b261192e0bd77e8ff877c8dc61b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one key it is refused"
  for: [evidence-3, notes]
- id: signer-new
  nonce: "0xa902432647d5fbd16297c98272aa649c53181022"
  at: 14713130
  is: 0
  says: "before this, signer 0xa9024326 had never sent a transaction"
  for: [whose, notes]
- id: signer-empty
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa902432647d5fbd16297c98272aa649c53181022"]
  is: "0"
  at: 14713130
  says: "and held nothing"
  for: [whose, notes]
- id: hop-1-in
  tx: "0xb8779571fa98843bb43f89bf026c6afd38b6892b77c57f1d3da27503f0653251"
  to: "0xa166494158cf79e89c4254c5af45bb45102b3067"
  ok: true
  says: "payer 0x641da06f gives 0xa1664941 0.25 ETH"
  for: [whose, notes]
- id: hop-1-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa166494158cf79e89c4254c5af45bb45102b3067"]
  is: "250000000000000000"
  at: 14713130
  says: "just before it pays the signer, 0xa1664941 holds that 0.25 ETH and nothing more"
  for: [whose, notes]
- id: hop-1-unused
  nonce: "0xa166494158cf79e89c4254c5af45bb45102b3067"
  at: 14713130
  is: 0
  says: "and has sent nothing yet"
  for: [whose, notes]
- id: hop-1-out
  tx: "0xa0f9bcfbaba91641857ac497545505e214feb06a6e40e3fe70287961c51cbb18"
  to: "0xa902432647d5fbd16297c98272aa649c53181022"
  ok: true
  says: "0xa1664941 passes 0.1 ETH on to signer 0xa9024326"
  for: [whose, notes]
- id: hop-1-out-2
  tx: "0x1abdce62fbcafa981795b44e9ab0980deabc482adfb22dc48d892c9fe576469e"
  to: "0xa902432647d5fbd16297c98272aa649c53181022"
  ok: true
  says: "0xa1664941 passes 0.147585 ETH on to signer 0xa9024326"
  for: [whose, notes]
- id: hop-1-only
  nonce: "0xa166494158cf79e89c4254c5af45bb45102b3067"
  is: 2
  says: "those two payments are all it has ever sent"
  for: [whose, notes]
- id: hop-2-in
  tx: "0x5a677a395a1172025d1377d640a047bf23237f553765413afaa46373c5d6f710"
  to: "0xdcd47242f1ec8b102c24954b96ad9627d04da34c"
  ok: true
  says: "payer 0x641da06f gives 0xdcd47242 0.1 ETH"
  for: [whose, notes]
- id: hop-2-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdcd47242f1ec8b102c24954b96ad9627d04da34c"]
  is: "100000000000000000"
  at: 14713199
  says: "just before it pays the signer, 0xdcd47242 holds that 0.1 ETH and nothing more"
  for: [whose, notes]
- id: hop-2-unused
  nonce: "0xdcd47242f1ec8b102c24954b96ad9627d04da34c"
  at: 14713199
  is: 0
  says: "and has sent nothing yet"
  for: [whose, notes]
- id: hop-2-out
  tx: "0x3c8d87e044873d962379f4b16470c66d3032094260e3807d8501887a219dbf5b"
  to: "0xa902432647d5fbd16297c98272aa649c53181022"
  ok: true
  says: "0xdcd47242 passes 0.09916 ETH on to signer 0xa9024326"
  for: [whose, notes]
- id: hop-2-only
  nonce: "0xdcd47242f1ec8b102c24954b96ad9627d04da34c"
  is: 1
  says: "that payment is all it has ever sent"
  for: [whose, notes]
- id: hop-3-in
  tx: "0x07ca1aa8da8b5805046f623b65b99c62344496b3c27e3c480b59320f7c8e2654"
  to: "0xc08f0f802ec517311daa8ae61e3261dfbb971ed7"
  ok: true
  says: "payer 0x641da06f gives 0xc08f0f80 0.1 ETH"
  for: [whose, notes]
- id: hop-3-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc08f0f802ec517311daa8ae61e3261dfbb971ed7"]
  is: "100000000000000000"
  at: 14713215
  says: "just before it pays the signer, 0xc08f0f80 holds that 0.1 ETH and nothing more"
  for: [whose, notes]
- id: hop-3-unused
  nonce: "0xc08f0f802ec517311daa8ae61e3261dfbb971ed7"
  at: 14713215
  is: 0
  says: "and has sent nothing yet"
  for: [whose, notes]
- id: hop-3-out
  tx: "0x9689c667ce9eb49093cb62cd163fea3119c7df0f3d56b5929bae065a1f3a1349"
  to: "0xa902432647d5fbd16297c98272aa649c53181022"
  ok: true
  says: "0xc08f0f80 passes 0.098803 ETH on to signer 0xa9024326"
  for: [whose, notes]
- id: hop-3-only
  nonce: "0xc08f0f802ec517311daa8ae61e3261dfbb971ed7"
  is: 1
  says: "that payment is all it has ever sent"
  for: [whose, notes]
- id: hop-4-in
  tx: "0xf68cafb2377fb5f200ced5157f198e05c4b025ec8fdba43fac7d307356ff0fac"
  to: "0xbc670a481581addea20dbd143decb27bc43f94bb"
  ok: true
  says: "payer 0x641da06f gives 0xbc670a48 0.1 ETH"
  for: [whose, notes]
- id: hop-4-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbc670a481581addea20dbd143decb27bc43f94bb"]
  is: "100000000000000000"
  at: 14713224
  says: "just before it pays the signer, 0xbc670a48 holds that 0.1 ETH and nothing more"
  for: [whose, notes]
- id: hop-4-unused
  nonce: "0xbc670a481581addea20dbd143decb27bc43f94bb"
  at: 14713224
  is: 0
  says: "and has sent nothing yet"
  for: [whose, notes]
- id: hop-4-out
  tx: "0x387c64313cdf91faa48a5a33a1c7797ecc161c362788bce18be52ad7210b76ce"
  to: "0xa902432647d5fbd16297c98272aa649c53181022"
  ok: true
  says: "0xbc670a48 passes 0.098803 ETH on to signer 0xa9024326"
  for: [whose, notes]
- id: hop-4-only
  nonce: "0xbc670a481581addea20dbd143decb27bc43f94bb"
  is: 1
  says: "that payment is all it has ever sent"
  for: [whose, notes]
- id: signer-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa902432647d5fbd16297c98272aa649c53181022"]
  is: "544351000000000000"
  at: 14713225
  says: "the signer then holds 0.544 ETH, the sum of the five payments"
  for: [whose, notes]
- id: signer-deployed
  tx: "0x41b6605ed09bb823724184ec33e555d1020bb72132798146481a9304281163e8"
  to: "0x9a0d63911620f7fc15c3c020edbe4d7267ea3e4d"
  ok: true
  says: "with it that signer sets up this wallet, in block 14,713,291"
  for: [whose, notes]
- id: payer-paid-1
  logs: "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991"
  topic: "0x6e89d517057028190560dd200cf6bf792842861353d1173761dfa362e1c133f0"
  from: 14713351
  to: 14713351
  has: "0x641da06f096e98f14d8f3e7d99ec43c2bb8d2586"
  says: "the deposit of 50.2 ETH names 0x641da06f"
  for: [whose, notes]
- id: payer-paid-2
  logs: "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991"
  topic: "0x6e89d517057028190560dd200cf6bf792842861353d1173761dfa362e1c133f0"
  from: 14713641
  to: 14713641
  has: "0x50d2f0907c4df536694a7455e6cf9af0747ba6b0"
  says: "the deposit of 472 ETH names 0x50d2f090"
  for: [whose, notes]
- id: signer-staked
  tx: "0xdb0e544a2a8dda22a7a36056f7349923930b99ae61363de61f9c7227fb72cbc6"
  to: "0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991"
  ok: true
  says: "the signer has the wallet stake 480 ETH"
  for: [whose, notes]
---

## What happens

This wallet is the withdrawal address of validators with 549 ETH staked, and holds $8,149 itself. Two of its three ECDSA keys are enough: a quantum attacker who recovers two takes what it holds at once and has the stake merged into his own validators over weeks. No key can be replaced.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe8e847cf573fc8ed75621660a36affd18c543d7e#code) takes the sender as one signer and recovers the other from an ECDSA signature. Its three signers are set once.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991) run a call of the attacker's choice, here one that lets it spend its USDC; with one key the call is refused.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys have [the wallet](https://etherscan.io/address/0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991) order both for one of its [17 validators](https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/0f4b2673.tsv). One key is refused.

## Reviewer notes

### Mechanism

The same code family as 0x63b69ff1dd735dcc4556257e63604a7087aef640 (the same code), whose reviewed card (walletsimple-63b69ff1-fixed-signer-keys) gives the path through the code and the judgment.

The wallet is also the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the wallet, or merge into another validator (EIP-7251), which may be a stranger's. A validator's withdrawal address never changes, so the same two orders are the team's only way to bring the stake to safety.

### Checks

- `value.usd` is the stake that can be ordered out, 549.26 ETH at $1,539.49. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the wallet holds itself isn't in `value.usd`: $8,149, in ETH and tokens the tool prices. The same keys take it at once.
- How fast it goes, by the consensus spec: at block 26,738,500 exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- eth_getCode at block 26,740,000: 45 bytes
- EIP-1167 clone of 0xe8e847cf573fc8ed75621660a36affd18c543d7e (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Etherscan for 0x0f4b26730a1a39c6dee51fd0deab5cc4df7d7991: verified, name WalletSimple
- Sourcify for 0xe8e847cf573fc8ed75621660a36affd18c543d7e: verified, name WalletSimple
- value at block 26,740,000: 5.29 ETH + 1 priced token = $8,149
- The simulations add two test keys to the signers and clear the wallet's list of used sequence numbers with an override; the wallet runs its real code.
- Whose money: partly the signers' own. Of the 525.3 ETH paid in before the staking, 52.2 (10%) came from 0x641da06f. It had given four unused accounts 0.55 ETH. Each passed it on to signer 0xa9024326, less gas, and did nothing else; it was all the ETH he had, and he set the wallet up with it (signer-new to signer-deployed). The other 473 ETH came from 0x50d2f090 within the hour. Both payers had their ETH from 0x435891f5, a service's account; that doesn't tie the second to a signer.
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix. Only a tenth is shown to be the signers' own, so the rating stays.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: the validators' stake added, which two keys can order away; the rating stays (#209).
- 2027-01-01: whose money it is read from who paid in, and who paid for the signer's first run (#7037). A card of its own from here, no longer a copy.
- 2027-01-01: the census (#7186) accepts the tie through the four accounts, now checked, and keeps CRITICAL.
