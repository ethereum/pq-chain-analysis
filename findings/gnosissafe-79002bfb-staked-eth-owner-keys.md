---
id: gnosissafe-79002bfb-staked-eth-owner-keys
format: 2
title: "One forged key can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "One forged key orders the stake away over weeks; the owner can swap to a post-quantum signer in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x79002bfb29585995573c4fd2473f77def7363001"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79002bfb29585995573c4fd2473f77def7363001#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1472120
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  fn: "getOwners()(address[])"
  is: ["0x3ee4361b72c7ecac056f2dfb32449b142d937675"]
  says: "its one owner"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x3ee4361b72c7ecac056f2dfb32449b142d937675"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  fn: "nonce()(uint256)"
  is: 4
  says: "it has run 4 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x79002bfb29585995573c4fd2473f77def7363001"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x79002bfb29585995573c4fd2473f77def7363001"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ee4361b72c7ecac056f2dfb32449b142d937675000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x79002bfb29585995573c4fd2473f77def7363001"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x79002bfb29585995573c4fd2473f77def7363001"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ee4361b72c7ecac056f2dfb32449b142d937675000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/79002bfb.tsv"
  says: "its 30 validators with 960 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000079002bfb29585995573c4fd2473f77def736300100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a995a1b8d87b3c11bb500aed893ed954390510f6e1784a2c2202d55eb63bac7f10ee1a3f3576bb7bbb71256f216a8da9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041685119196620f103e34d66eda17041163fad9dbd5d3aa897abe83b84429a1d3675669674642d43c75ec647ff261c7461ddd1d94b5ecbd8a8cb6b5fff763d64421c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x79002bfb29585995573c4fd2473f77def7363001":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x79002bfb29585995573c4fd2473f77def7363001a995a1b8d87b3c11bb500aed893ed954390510f6e1784a2c2202d55eb63bac7f10ee1a3f3576bb7bbb71256f216a8da90000000000000000"
  says: "with one test key as owner, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000079002bfb29585995573c4fd2473f77def736300100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a995a1b8d87b3c11bb500aed893ed954390510f6e1784a2c2202d55eb63bac7f10ee1a3f3576bb7bbb71256f216a8da9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041685119196620f103e34d66eda17041163fad9dbd5d3aa897abe83b84429a1d3675669674642d43c75ec647ff261c7461ddd1d94b5ecbd8a8cb6b5fff763d64421c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000079002bfb29585995573c4fd2473f77def73630010000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a995a1b8d87b3c11bb500aed893ed954390510f6e1784a2c2202d55eb63bac7f10ee1a3f3576bb7bbb71256f216a8da9958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041681778eaa67cbcc86463006993866c7855ed7d2c8c1c6cf894146d4f234411ee182a98902312e400a738be2dd4290247d65ca660b3334e60017081e45c5933cd1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x79002bfb29585995573c4fd2473f77def7363001":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x79002bfb29585995573c4fd2473f77def7363001a995a1b8d87b3c11bb500aed893ed954390510f6e1784a2c2202d55eb63bac7f10ee1a3f3576bb7bbb71256f216a8da9958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with one test key as owner, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x79002bfb29585995573c4fd2473f77def7363001"]
  is: 85858129892426659273
  says: "the Safe holds 85.9 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 960 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f99fd94fc43c3b96f7ece48513d7844dbbae118/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: payer-code
  code: "0x3971d17b62b825b151760e2451f818bfb64489a7"
  is: empty
  says: "the payer 0x3971d17b is a plain account, not a contract"
  for: [whose, notes]
- id: pay-2017
  tx: "0xa944053c9b7047b885df6e31efccafa541cdb81c39b9f82bf3ce11d163c3204a"
  to: "0x3ee4361b72c7ecac056f2dfb32449b142d937675"
  ok: true
  says: "0x3971d17b paid the owner 9,014.98 ETH in April 2017"
  for: [whose, notes]
- id: stake-2021
  tx: "0x5ddbc1611bdc83438f89d3a6663a1257ce35b571d69be39bea7c39e6e4d5b464"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the owner staked 32 ETH in a validator of its own in July 2021, one of 20 such deposits"
  for: [whose, notes]
- id: sale-2022-1
  tx: "0x763c94868a6a952907de02303d82daa16a257af5fcbc1144e402897b9fc7db6c"
  to: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  ok: true
  says: "the owner sold 1,000 ETH on 1inch in June 2022"
  for: [whose, notes]
- id: sale-2022-2
  tx: "0xff96f688152506324a3dc2398456c251af56c6d1ec3dd8f0be771742a74fcdb6"
  to: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  ok: true
  says: "the owner sold 1,000 ETH on 1inch in June 2022"
  for: [whose, notes]
- id: sale-2022-3
  tx: "0xd1694e300aaf62f1a3c8c38471f07e951d5e8c8de6e1ab9b230c74b064ed347c"
  to: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  ok: true
  says: "the owner sold 2,000 ETH on 1inch in June 2022"
  for: [whose, notes]
- id: src-1inch-v4
  source: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  file: "AggregationRouterV4.sol"
  line: 2276
  has: "contract AggregationRouterV4 is Ownable, EthReceiver, Permitable, UnoswapRouter, UnoswapV3Router, LimitOrderProtocolRFQ, ClipperRouter {"
  says: "the router that took the owner's 4,000 ETH is 1inch's verified AggregationRouterV4"
  for: [whose, notes]
- id: deposit-2024
  tx: "0x015eab7552ef4fed4b8a3967de2e4b7c843afc3d48acdba1e54733c55393f96c"
  to: "0x00000000219ab540356cbb839cbe05303d7705fa"
  ok: true
  says: "the owner paid 32 ETH into the deposit contract for this Safe in February 2024, one of 30 deposits"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the owner's forged key can order exit or merge, and whose is operator: the owner had held the paying ETH since April 2017 and used it before staking here."
  claims: "42f879ed289d77c782f1802e8fd17d5198fa876e18c1216c6df8acbfbeb2e08d"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; one forged owner key can order the Safe's 30 validators to exit or merge, and whose is operator: the owner held the payer's 9,015 ETH since April 2017 and used it before staking here in February 2024."
  claims: "cae42399dab46ae71db09324ca5b6df26e5a1284d64cfe79c2ebb3875a35b25f"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 960 ETH staked. It obeys one ECDSA key. A quantum attacker who derives it has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $131,630 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x79002bfb29585995573c4fd2473f77def7363001) has one owner, an ECDSA key. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/79002bfb.tsv) lists its 30 validators with 960 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, one test key in the owners' place order both for one validator.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 960.22 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $131,630 at the block (85.9 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owner 0x3ee4361b 960 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owners' own. `0x3971d17b` sent the owner that paid 9,015 of its 9,298 ETH, but in April 2017, almost seven years before it staked here in February 2024. In between it used the ETH itself: 640 ETH staked elsewhere in 2021 and 4,000 ETH sold on 1inch in June 2022. Read for the stake, not for what the Safe holds. Checks: `pay-2017` is the April 2017 payment, `stake-2021` and `sale-2022-1` to `sale-2022-3` are its use in 2021–2022, `src-1inch-v4` shows the router is 1inch's verified AggregationRouterV4, and `deposit-2024` is one of the owner's February 2024 deposits.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid read from the ETH itself, not from who sent the deposits; `whose` stands (#7049).
