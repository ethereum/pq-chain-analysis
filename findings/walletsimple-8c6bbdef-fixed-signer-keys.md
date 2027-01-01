---
id: walletsimple-8c6bbdef-fixed-signer-keys
format: 2
title: "Two forged keys take this wallet's stake, and its three signers can never change"
status: candidate
severity: CRITICAL
justification: "Two forged keys take the stake over weeks and the rest at once; the signers were fixed at the start."
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  name: WalletSimple
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60#code
  proxy_of: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  copies: 4415
  family: '0xc3155d0082ab3efe91a75f7d99b0163c09ca274501ebb62b48bddd7af0e844bd'
  upgradeable: 'no'
  admin: null
value:
  usd: 64245026
  whose: null
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Merge the stake into validators that pay out to a post-quantum wallet, or exit them, and move the rest there, before keys can be recovered."
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Accepted as a candidate. The card's claims hold at block 26,740,000: the wallet runs WalletSimple at 0xe5dcdc13..., takes the sender as one signer and recovers a second with ecrecover, requires the two to differ, and its three signers (0x322da1f9, 0x87bf6815, 0x0c3b2812) are plain accounts set once by init, which reverts when called again. In simulation, two test signer keys run a USDC approve through the wallet, and one key is refused; two test keys also make the wallet order a validator's exit and merge through the system contracts, and one key is refused. It is the withdrawal address of 21 validators holding 41,731.48 ETH, and the beacon block root the validator record names matches. The open question is whose money the wallet holds and whose stake it is: over its whole life 42,014 of 42,067 ETH came from 0x1157a207, a plain account that at least 926 accounts paid, and the wallet then staked 40,992 ETH, which does not show whose money it is. Status stays candidate with whose open; CRITICAL by #6482 while whose is open."
  claims: "5123667196f8b02638b7b16238158fa8e8a0ccc95484def3914dc7f2b9dff11c"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Accepted as a candidate. The card's claims hold at block 26,740,000: the wallet runs WalletSimple at 0xe5dcdc13..., takes the sender as one signer and recovers a second with ecrecover, requires the two to differ, and its three signers (0x322da1f9, 0x87bf6815, 0x0c3b2812) are plain accounts set once by init, which reverts when called again. In simulation, two test signer keys run a USDC approve through the wallet, and one key is refused; two test keys also make the wallet order a validator's exit and merge through the system contracts, and one key is refused. It is the withdrawal address of 21 validators holding 41,731.48 ETH, and the beacon block root the validator record names matches. The wallet itself holds 1,091.63 ETH at the block, its largest holding, which backs the $1.7 million the card says it holds. The open question is whose money the wallet holds and whose stake it is: over its whole life 42,014 of 42,067 ETH came from 0x1157a207, a plain account that at least 926 accounts paid, and the wallet then staked 40,992 ETH, which does not show whose money it is. Status stays candidate with whose open; CRITICAL by #6482 while whose is open."
  claims: "e46ff01b6ebbd683653ec9625ac6cdf2fd17757d9f5f554a81c72e9e2000ada5"
related:
- walletsimple-a6c3a9ab-fixed-signer-keys
checks:
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  is: 1091626288919582554003
  says: "the wallet itself holds 1,092 ETH at the block, its largest holding"
  for:
  - what
  - notes
- id: recover
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: two
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 451
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 77
  has: function init(address[] calldata allowedSigners) external onlyUninitialized {
  says: the three signers are set once, when the wallet is set up
  for:
  - what
  - justification
  - action
  - evidence-1
- id: no-second-init
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  data: '0xc6044c4600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c00000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c436f6e747261637420616c726561647920696e697469616c697a656400000000'
  says: they cannot be set again
  for:
  - justification
  - evidence-1
- id: signer-1
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  fn: isSigner(address)(bool)
  args:
  - '0x322da1f9776588049131e23d298b5b6d25f50f4f'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-1-plain
  code: '0x322da1f9776588049131e23d298b5b6d25f50f4f'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-2
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  fn: isSigner(address)(bool)
  args:
  - '0x87bf68153adbb499be78b54722211aea3a80a324'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-2-plain
  code: '0x87bf68153adbb499be78b54722211aea3a80a324'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-3
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  fn: isSigner(address)(bool)
  args:
  - '0x0c3b2812364cbef85b821796da7a606ce7aed40e'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-3-plain
  code: '0x0c3b2812364cbef85b821796da7a606ce7aed40e'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: two-keys
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60':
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
  call: '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60':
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/8c6bbdef.tsv"
  says: "its 21 validators with 41,731 ETH, all of which can be ordered out"
  for: [what, evidence-3, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008c6bbdeffbe8fc7c58e920934667c5b74debdc6000000000000000000000000000000961ef480eb55e80d19ad83579a64c0070023912521500000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000003100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000038b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5563a0f28d8f81f61868cc8d67c7d4e39e3f031f8442f0f37925737578e4813438f5da44556fe978edbf38a8a564101f75c152d6c7d0754172ff6fb08ef5f6f1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x65ce9354a1238628ce60944ea63b70226a13dfca0a7f0359e67317347e5b0898": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe0000000000000000"
  says: "two test keys in signers' places have the wallet order a validator to exit; the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008c6bbdeffbe8fc7c58e920934667c5b74debdc6000000000000000000000000000000961ef480eb55e80d19ad83579a64c0070023912521500000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000003100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000038b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5563a0f28d8f81f61868cc8d67c7d4e39e3f031f8442f0f37925737578e4813438f5da44556fe978edbf38a8a564101f75c152d6c7d0754172ff6fb08ef5f6f1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one key it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008c6bbdeffbe8fc7c58e920934667c5b74debdc600000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000003100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004153944954dc5f4e3df07fffa5d8fc90c9e3209ff6036bc7d449a4277dbbe4def90ea99b56c38e9474b7981035e22a2f52f1a151cdbb492a969b5ae16334edad321c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x65ce9354a1238628ce60944ea63b70226a13dfca0a7f0359e67317347e5b0898": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "two test keys in signers' places have the wallet order a validator to merge into a stranger's; the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000008c6bbdeffbe8fc7c58e920934667c5b74debdc600000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000003100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060b66caa66a85fff321e4e3a20dc656d6b1d6c5d89cd60c8c044474a6b9c0e133bdefa0568c4106e6b0edb313b5a1027fe958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004153944954dc5f4e3df07fffa5d8fc90c9e3209ff6036bc7d449a4277dbbe4def90ea99b56c38e9474b7981035e22a2f52f1a151cdbb492a969b5ae16334edad321c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60":
      stateDiff:
        "0xb4dd06da9446615486798a7a5daafbee068b0cda60948265fa3b1eddf3a2b502": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one key it is refused"
  for: [evidence-3, notes]
- id: payers
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/45cfc89a654c98c78e89f69ee1cedbdf4166f091/money-owners/deposit-addresses.md'
  says: "who paid in: 42,014 of 42,067 ETH from one busy account that shows no owner"
  for: [notes]
---

## What happens

This wallet is the withdrawal address of validators with 41,731 ETH staked, and holds $1.7 million itself. Two of its three ECDSA keys are enough: a quantum attacker who recovers two takes what it holds at once and has the stake merged into his own validators over weeks. No key can be replaced.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) takes the sender as one signer and recovers the other from an ECDSA signature. Its three signers are set once.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60) run a call of the attacker's choice, here one that lets it spend its USDC; with one key the call is refused.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys have [the wallet](https://etherscan.io/address/0x8c6bbdeffbe8fc7c58e920934667c5b74debdc60) order both for one of its [21 validators](https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/8c6bbdef.tsv). One key is refused.

## Reviewer notes

### Mechanism

The same code family as 0xa6c3a9abca3b67b51efb860fdc60a15467a15c46 (the same code), whose reviewed card (walletsimple-a6c3a9ab-fixed-signer-keys) gives the path through the code and the judgment.

The wallet is also the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the wallet, or merge into another validator (EIP-7251), which may be a stranger's. A validator's withdrawal address never changes, so the same two orders are the team's only way to bring the stake to safety.

### Checks

- `value.usd` is the stake that can be ordered out, 41,731.48 ETH at $1,539.49. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the wallet holds itself isn't in `value.usd`: $1,680,543, in ETH and tokens the tool prices. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at block 26,738,500 exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- One of the three signers, 0x0c3b2812, also signs for 17 other wallets of this kind that are withdrawal addresses, 524,841 ETH with this one. With that key, each of them needs one more.
- Every other check of that card was asked here at block 26,740,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Who paid in, over its whole life: 42,014 of 42,067 ETH came from 0x1157a207, a plain account that at least 926 accounts paid; the wallet then staked 40,992 ETH. That doesn't show whose money it is.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Given to the script for this address and asked through the card's checks that name them: its three signers, from the factory's WalletCreated event.
- Left out here: check all-ether and what rests on it (notes), because it gives FAIL: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Call execu.

### History

- 2026-12-30: first written by script from another wallet's card (walletsimple-a6c3a9ab-fixed-signer-keys), with its own reads and runs.
- 2026-12-31: a card of its own: the wallets on this code that are withdrawal addresses follow it.
- 2026-12-31: the validators' stake added, which two keys can order away; the rating stays (#209).
- 2026-12-31: moved to findings/ as a candidate, as the parent of its copies; who paid in read, and the open question listed (#7037).
- 2027-01-01: a check added for the wallet's largest holding (#209).

### Questions

- Whose money does this wallet hold, and whose stake is it?
