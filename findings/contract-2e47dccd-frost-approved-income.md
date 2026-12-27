---
id: contract-2e47dccd-frost-approved-income
format: 2
title: Forged signing-group and custodian keys take a Bitcoin pool's fee income
status: confirmed
severity: MEDIUM
justification: Forged group and custodian keys take later fees; the group and custodians can install post-quantum custodians.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace both custodians in the registry with accounts that check post-quantum signatures.
evidence_level: executed
checks:
- id: approver
  bytecode: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  has: "4e677e6d523981d7c810a0af008dc4aeda64787c"
  says: "the approval contract is a constant of this code"
  for: [what, evidence-1, notes]
- id: group
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: threshold()(uint256)
  is: 2
  says: "two participants sign as one key"
  for: [what, notes]
- id: sent
  tx: "0xaa7cc1df4d7c4763896b5000c7efb6e9ebbe2d0b4ed391827de959edef88b092"
  to: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  ok: true
  says: "the operation went through"
  for: [evidence-2]
- id: approved
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xd27a05f9000000000000000000000000e0257a443f0f5c6faf4c7ebfbb36382a969e29b5d34508f66c6e493b4342c9258f3941f1b60fde28b844d0fcc5c1d30808ef89df"
  from: "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
  at: 26603264
  is: "0x"
  says: "the operation passes one block before it was sent, with the group's approval recorded"
  for: [what, evidence-2, notes]
- id: not-approved
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xd27a05f9000000000000000000000000e0257a443f0f5c6faf4c7ebfbb36382a969e29b5d34508f66c6e493b4342c9258f3941f1b60fde28b844d0fcc5c1d30808ef89df"
  from: "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
  at: 26603264
  override:
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x72db732903e81eca881c2740ccc241d7e6069e5c76329f974105f17d8a6d9fbd": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf354d336"
  says: "the same call is refused once that approval is taken out of the approval contract"
  for: [what, evidence-2, notes]
- id: holds
  call: "0xf94e45d79384df125c8b33118188be9a754364c4"
  fn: balanceOf(address)(uint256)
  args: ["0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"]
  is: 340550000000
  says: "the vault holds pool shares worth 34 satoshi at 18 decimals"
  for: [what, notes]
- id: custodians
  call: "0x7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e"
  data: "0xa5a378f4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the custodian registry counts two custodians, both of whom must acknowledge an operation"
  for: [what, evidence-1]
- id: custodian-a
  code: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  is: empty
  says: "the first custodian, who sent its acknowledgements itself, is a plain account"
  for: [evidence-2, notes]
- id: custodian-a-sent
  nonce: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  min: 119
  says: "it has sent 119 transactions, so its public key is on chain"
  for: [evidence-2, notes]
- id: custodian-b
  code: "0x200e2e1cefd40708a43fa4ec88d6c9c3fcbebc58"
  is: empty
  says: "the second custodian is a plain account too"
  for: [evidence-2, notes]
- id: custodian-b-sent
  nonce: "0x200e2e1cefd40708a43fa4ec88d6c9c3fcbebc58"
  min: 96
  says: "it has sent 96 transactions"
  for: [evidence-2, notes]
- id: acks-needed
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xf7324dad000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeb66d8bd7ba2aafdbf13e765832e17b7961537d5a215e6b7d8f3553c2fec755df"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee":
      code: "0x60003560e01c806367e828bf1461006157806361d027b314610089578063647846a5146100b15780633817c86c146100d95780633a5381b514610101578063e9cbd82214610129578063e12d888714610151578063fdc4e27114610179575f5ffd5b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f000000000000000000000000f94e45d79384df125c8b33118188be9a754364c45f5260205ff35b7f0000000000000000000000004e677e6d523981d7c810a0af008dc4aeda64787c5f5260205ff35b7f0000000000000000000000007c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e5f5260205ff35b7f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000000015f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000027105f5260205ff3"
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x849e8ce2015e7f81dd297b277619cd3bc8c1af35a83de77a4d7ae364ea7e9286": "0x0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
        "0x7062c3782f5632df6fec8a7c0ad8924a1f20bf457cf3cbb17c3966cf5e9de1f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x2ce87eeb"
  says: "registering a contract with a forged group approval alone is refused: both custodians' acknowledgements are missing"
  for: [what, evidence-1, notes]
- id: register
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xf7324dad000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeb66d8bd7ba2aafdbf13e765832e17b7961537d5a215e6b7d8f3553c2fec755df"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee":
      code: "0x60003560e01c806367e828bf1461006157806361d027b314610089578063647846a5146100b15780633817c86c146100d95780633a5381b514610101578063e9cbd82214610129578063e12d888714610151578063fdc4e27114610179575f5ffd5b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f000000000000000000000000f94e45d79384df125c8b33118188be9a754364c45f5260205ff35b7f0000000000000000000000004e677e6d523981d7c810a0af008dc4aeda64787c5f5260205ff35b7f0000000000000000000000007c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e5f5260205ff35b7f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000000015f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000027105f5260205ff3"
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x849e8ce2015e7f81dd297b277619cd3bc8c1af35a83de77a4d7ae364ea7e9286": "0x0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
        "0x7062c3782f5632df6fec8a7c0ad8924a1f20bf457cf3cbb17c3966cf5e9de1f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e":
      stateDiff:
        "0x69240a8e199a9f8d804b47f271cbb5b9277566d6dc8cf6d6c8d69a0fa77279d5": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x524a1b807cb70dc4e69fea20228d56684823ed7cceb6ca185fc57fcca8543e09": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "the same call goes through once both custodians have acknowledged it from their own accounts"
  for: [what, evidence-3, justification, notes]
- id: fee-taken
  call: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  data: "0x00000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee":
      code: "0x60003560e01c806367e828bf1461006157806361d027b314610089578063647846a5146100b15780633817c86c146100d95780633a5381b514610101578063e9cbd82214610129578063e12d888714610151578063fdc4e27114610179575f5ffd5b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f000000000000000000000000f94e45d79384df125c8b33118188be9a754364c45f5260205ff35b7f0000000000000000000000004e677e6d523981d7c810a0af008dc4aeda64787c5f5260205ff35b7f0000000000000000000000007c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e5f5260205ff35b7f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000000015f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000027105f5260205ff3"
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x849e8ce2015e7f81dd297b277619cd3bc8c1af35a83de77a4d7ae364ea7e9286": "0x0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
        "0x7062c3782f5632df6fec8a7c0ad8924a1f20bf457cf3cbb17c3966cf5e9de1f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6a3ae9867153a08a41a2279897442a1f45077c7817e7a7cedb4c0dde2ef74220": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x455292f8022c0f079d2587e24048a0b499172bb7d5702de86d322a33bccf33e7": "0x0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
        "0xdc9d6446ffdd342c57e87dc0d2898c2d1f3bee6b8c31996ecc158b543c3f85a2": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x971e155a4d4e0e17fec867a6dc21cbe93e84d6b6f796cc2a756adfafa6704b15": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e":
      stateDiff:
        "0x69240a8e199a9f8d804b47f271cbb5b9277566d6dc8cf6d6c8d69a0fa77279d5": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x524a1b807cb70dc4e69fea20228d56684823ed7cceb6ca185fc57fcca8543e09": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x33d13b2bf31172b8868e15771151adbde9757763547d5ef63e108b6477233c90": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x860646c3fa039c1c867bf17dbd1ad4e8516da36234acea2700f6f66a14d85094": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000003"
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000004"
        "0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad0": "0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee"
        "0x40c35f83c179e47de306c9fe55fdc60064f11dd52adb51ab61b5643ee626f98d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee"
    "0xad0833199dd7592da8ad066ba66a706353b453e7":
      code: "0x7f40c10f190000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a610000527f67c49cad000000000000000000000000000000000000000000000000000000e8610020527fd4a5100000000000000000000000000000000000000000000000000000000000610040525f5f6100445f5f73f94e45d79384df125c8b33118188be9a754364c45af11561018d577f9f0ba38600000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000000000000000000000000000000000e8610020527fd4a5100000000000000000000000000000000000000000000000000000000000610040525f5f6100445f5f732e47dccdeb2b28dc7a2671db3fd2238a67c49cad5af11561018d577f70a08231000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee5f527feeeeeeee0000000000000000000000000000000000000000000000000000000060205260205f60245f73f94e45d79384df125c8b33118188be9a754364c45afa5060205ff35b5f5ffd"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "after the forged registration and naming, a fee the pool mints to the vault goes whole to the forger's distributor"
  for: [what, evidence-3, justification, notes]
- id: fee-control
  call: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  data: "0x00000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee":
      code: "0x60003560e01c806367e828bf1461006157806361d027b314610089578063647846a5146100b15780633817c86c146100d95780633a5381b514610101578063e9cbd82214610129578063e12d888714610151578063fdc4e27114610179575f5ffd5b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f0000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a67c49cad5f5260205ff35b7f000000000000000000000000f94e45d79384df125c8b33118188be9a754364c45f5260205ff35b7f0000000000000000000000004e677e6d523981d7c810a0af008dc4aeda64787c5f5260205ff35b7f0000000000000000000000007c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e5f5260205ff35b7f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000000015f5260205ff35b7f00000000000000000000000000000000000000000000000000000000000027105f5260205ff3"
    "0xad0833199dd7592da8ad066ba66a706353b453e7":
      code: "0x7f40c10f190000000000000000000000002e47dccdeb2b28dc7a2671db3fd2238a610000527f67c49cad000000000000000000000000000000000000000000000000000000e8610020527fd4a5100000000000000000000000000000000000000000000000000000000000610040525f5f6100445f5f73f94e45d79384df125c8b33118188be9a754364c45af11561018d577f9f0ba38600000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000000000000000000000000000000000e8610020527fd4a5100000000000000000000000000000000000000000000000000000000000610040525f5f6100445f5f732e47dccdeb2b28dc7a2671db3fd2238a67c49cad5af11561018d577f70a08231000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee5f527feeeeeeee0000000000000000000000000000000000000000000000000000000060205260205f60245f73f94e45d79384df125c8b33118188be9a754364c45afa5060205ff35b5f5ffd"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same fee without the forged setters pays the forger's contract nothing"
  for: [evidence-3, justification]
- id: no-upgrade
  selector: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the vault has no upgrade function"
  for: [justification, action]
- id: registry-approval
  bytecode: "0x7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e"
  has: "4e677e6d523981d7c810a0af008dc4aeda64787c"
  says: "the custodian registry's own setters use the same approval contract"
  for: [notes]
- id: switch-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d0a9933d5064d74835c63ec404560475ed62079d/frost-income/switch-output.txt"
  says: "approved by the group and both custodians, contract accounts replace them; the forged payout then fails and a staker is paid"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-run check passes at block 26,720,000. The vault's setters need the approval contract's record and both custodians' acknowledgements: with a forged approval alone the registration is refused (0x2ce87eeb); with both acknowledgements, sent from the two plain custodian accounts whose public keys are on chain, it goes through, and after the distributor is named a fee the pool mints to the vault goes whole to the forger's contract, while without those writes it pays nothing. The vault has no upgrade function. The fix rests on the finder's switch run, a written record pinned at d0a9933d and re-run by this reader with identical output: the registry's own setters, approved by the group and acknowledged by the custodians, install contract accounts as custodians, after which the forged payout is refused and a staker is paid. A fix by the system's own few parties is MEDIUM by the quantum-exposure rubric."
  claims: "c730a30dadb105671140aefca583e967ba86bcba29b766adead59be8fc5c5a91"
related: [contract-4e677e6d-frost-approved-withdrawal]
---

## What happens

This vault collects a Bitcoin pool's fees for its stakers. Its settings need a 2-of-2 signing group's Schnorr approval and both custodians' acknowledgements, sent from their own accounts. A quantum attacker who recovers those three keys names its own contract as distributor and takes later fees.

## Evidence

- The [vault](https://etherscan.io/address/0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad#code) uses up an approval of the [approval contract](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code) and asks the [custodian registry](https://etherscan.io/address/0x7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e#code) for both acknowledgements.
- Both custodians, [0xba3d6088](https://etherscan.io/address/0xba3d60883b35eb8836b38af0d4780833805bf5be) and [0x200e2e1c](https://etherscan.io/address/0x200e2e1cefd40708a43fa4ec88d6c9c3fcbebc58), are plain accounts that have sent transactions.
- With both forged, a contract named as the [vault](https://etherscan.io/address/0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad)'s distributor receives the whole of a later fee; without them, nothing.

## Reviewer notes

### Mechanism

Part of the Bitcoin custody system whose approval contract, 0x4e677e6d, is a card of its own (contract-4e677e6d-frost-approved-withdrawal). The coordinator 0x1e7aaacb checks the group's one secp256k1 Schnorr signature over an operation and 0x4e677e6d records it for one named contract to use once. Every setter here also needs the registry 0x7c399e6c to count both custodians' acknowledgements (0xb49c4d26, sent from their accounts). 0xf7324dad adds a contract to the vault's list and 0xa8860209 names the distributor once; when the pool mints a fee to the vault (0x9f0ba386), the vault pays the distributor the share it reports, up to all of it, and calls it back. The registry's own setters need the same approval and acknowledgements, and it asks only who sends an acknowledgement, so it can take contract accounts as custodians; once two such accounts replace the present ones, the forged payout is refused and stakers are still paid. The vault holds 340,550,000,000 share units at the block.

### Checks

- eth_getCode at block 26,720,000: 16,492 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; no upgrade selector; owner() and admin() answer nothing; Sourcify and Etherscan: not verified.
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0.
- The finder's anvil runs (run.py, switch.py at d0a9933d) were re-run on a fork at block 26,720,000 with identical output.
- Runs at block 26,720,000 with debug_traceCall and eth_call state overrides. A forged approval is the approval contract's executor (mapping slot 4) and approved (slot 5) entries for the operation hash the vault computes; each acknowledgement is the custodian's own 0xb49c4d26 call, its storage writes carried forward. The forger's distributor is a stub answering the getters the vault reads; the fee inflow is the pool minting 10^12 shares to the vault and reporting them, as in its transaction of block 26,665,111.
- Custodians from the registry's logs since its creation (block 26,574,117): both set in its first call; each of the 20 acknowledgements came from one of them.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported for #5792: this contract began to use the group's approvals after the block #247 was scanned to.
- 2026-12-27: for #5828 by skylenet: question answered. A forged approval with both custodians' acknowledgements hands later fees to the forger (runs here) and pays it a day's income (the finder's run, re-run by skylenet with the same result); replacing the two custodians ends it (the finder's switch run, re-run likewise). MEDIUM: the group and the custodians can fix it.
