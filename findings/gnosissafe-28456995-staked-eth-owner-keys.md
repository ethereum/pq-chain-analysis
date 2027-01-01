---
id: gnosissafe-28456995-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28456995b9f754dee9a32bde61d129d0c7a53f27#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 27356696
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  fn: "getOwners()(address[])"
  is: ["0xa1538fc6e1425da1ff0d4bdbc8f215d8333c557b", "0xddba872e0da7ff2addf527a895a11200ec8c540a", "0x018fe6be3201cbed603dc20d29f99779c81d5be7"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xa1538fc6e1425da1ff0d4bdbc8f215d8333c557b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xddba872e0da7ff2addf527a895a11200ec8c540a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x018fe6be3201cbed603dc20d29f99779c81d5be7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  fn: "nonce()(uint256)"
  is: 47
  says: "it has run 47 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1538fc6e1425da1ff0d4bdbc8f215d8333c557b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x28456995b9f754dee9a32bde61d129d0c7a53f27"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1538fc6e1425da1ff0d4bdbc8f215d8333c557b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/28456995.tsv"
  says: "its 34 validators with 17,844 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000028456995b9f754dee9a32bde61d129d0c7a53f2700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bf3c71fb54502b1ee48c0e1186ea33b51cebbca996a9a169aaee1b0aa73eb0ba00e5c3c90918a372a5716c5597d53b1961a720e387a4217c96265a6f67b52f601b74a4b8f21e4c20e603da462f27928ff0c8e743a31f31717c17e3f74cb5d3a08033c293b74c55fe7d698b10ef5083d7860086a1dc210c4fd9b7b8ee0a6dc332a41b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x28456995b9f754dee9a32bde61d129d0c7a53f27":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x28456995b9f754dee9a32bde61d129d0c7a53f27a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000028456995b9f754dee9a32bde61d129d0c7a53f2700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bf3c71fb54502b1ee48c0e1186ea33b51cebbca996a9a169aaee1b0aa73eb0ba00e5c3c90918a372a5716c5597d53b1961a720e387a4217c96265a6f67b52f601b74a4b8f21e4c20e603da462f27928ff0c8e743a31f31717c17e3f74cb5d3a08033c293b74c55fe7d698b10ef5083d7860086a1dc210c4fd9b7b8ee0a6dc332a41b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000028456995b9f754dee9a32bde61d129d0c7a53f2700000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bf3c71fb54502b1ee48c0e1186ea33b51cebbca996a9a169aaee1b0aa73eb0ba00e5c3c90918a372a5716c5597d53b1961a720e387a4217c96265a6f67b52f601b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x28456995b9f754dee9a32bde61d129d0c7a53f27":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000028456995b9f754dee9a32bde61d129d0c7a53f270000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082d35077cee51a0142d459b64adf64bd3f680d939e002727005b3713fcace63f6c4c1bcabc0307aefd737ce61f8805a86ebdadde4ea78731639faef9fa135d3f011bcd3f1770400c45202598832d6e4a372e8cab40fdc0d1911c3475ad0d14b0a5bb03516cb4674e54db5ae86071744cba4580155c3da7bf201b878e2b544e759db11b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x28456995b9f754dee9a32bde61d129d0c7a53f27":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x28456995b9f754dee9a32bde61d129d0c7a53f27a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000028456995b9f754dee9a32bde61d129d0c7a53f270000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a78c26b07181f001818d7e275c957a4ab29e7205c49b6216f8713e33d51d8e5b8411f2402f9f39b2ba6da76a711cd7da958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041d35077cee51a0142d459b64adf64bd3f680d939e002727005b3713fcace63f6c4c1bcabc0307aefd737ce61f8805a86ebdadde4ea78731639faef9fa135d3f011b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x28456995b9f754dee9a32bde61d129d0c7a53f27":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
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
  args: ["0x28456995b9f754dee9a32bde61d129d0c7a53f27"]
  is: 26620514539920943933
  says: "the Safe holds 26.6 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 37,337 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: service-a9d1e08c
  source: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  file: src/HotWallet.sol
  line: 9
  has: "contract HotWallet"
  says: "the payer is an exchange-type hot wallet, by its verified name"
  for: [whose, notes]
- id: paid-018fe6be-a9d1e08c
  tx: "0xd82f95a4a497f2cc654348f218c65bbb111e1d36edb74d0c49a11fca9d8583a2"
  ok: true
  says: "the largest of its payouts to the owner's own account: 5,200 ETH, block 17,865,524"
  for: [whose, notes]
- id: service-7c195d98
  nonce: "0x7c195d981abfdc3ddecd2ca0fed0958430488e34"
  min: 793000
  says: "the payer has sent more than 793,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-018fe6be-7c195d98
  tx: "0x72b03d1219be4670f4c3fce1510712cdb2de27f818d4c510d9762996d1b73ff5"
  to: "0x018fe6be3201cbed603dc20d29f99779c81d5be7"
  ok: true
  says: "the largest of its payouts to the owner's own account: 5,100 ETH, block 17,872,988"
  for: [whose, notes]
- id: service-95a9bd20
  nonce: "0x95a9bd206ae52c4ba8eecfc93d18eacdd41c88cc"
  min: 1951000
  says: "the payer has sent more than 1,951,000 transactions, so it is a service"
  for: [whose, notes]
- id: paid-018fe6be-95a9bd20
  tx: "0xecb924c72e3662ca2524e8bf6e17265ea083f6e83ea424c61ee8a8455d90218d"
  to: "0x018fe6be3201cbed603dc20d29f99779c81d5be7"
  ok: true
  says: "the largest of its payouts to the owner's own account: 1,700 ETH, block 17,881,346"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed at MEDIUM. At block 26,738,500 the Safe 0x28456995 runs Gnosis Safe behind its proxy, obeys 2 of its 3 plain ECDSA owners, has no modules or guard, and in simulation two test keys in the owners' places order a validator's exit and merge through the system contracts while one key fewer is refused. It is the withdrawal address of 34 validators with 17,844 ETH, and the beacon block root the validator record names matches. The whose reading holds: the owner 0x018fe6be paid 18,880 ETH of the stake from three service accounts: the verified HotWallet contract 0xa9d1e08c (12,080 ETH), 0x7c195d98 (793,226 transactions sent, 5,100 ETH) and 0x95a9bd20 (1,951,959 transactions sent, 1,700.5 ETH). The Safe's 18,457 ETH is the stake coming back: 577 exits brought it 20,045 ETH and only 196 ETH ever reached it by transfer, as the paid-from record shows. So whose is operator."
  claims: "3fd9b3580fc0ed5dc1f096a560d429e4c8b7fefe357a9593560ed300036d0eb7"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 17,844 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $40,812 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x28456995b9f754dee9a32bde61d129d0c7a53f27) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/28456995.tsv) lists its 34 validators with 17,844 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 17,843.87 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $40,812 at the block (26.6 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owner 0x018fe6be 18,880 ETH; the Safe itself 18,457 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owner's own. It withdrew 18,880 ETH from three services to its own account and staked it. The Safe's part is that stake coming back: exits brought it 20,045 ETH, and only 196 ETH ever reached it by transfer. All but 0.2% at most of the stake is the owner's. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open; their total was 53,337 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is operator now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: `whose: operator`: the owner's ETH came from three service accounts and the Safe's part is the stake coming back, as the paid-from record shows (#7054).
