---
id: gnosissafe-4e59e778-admin-owner-keys
format: 2
title: "Six forged keys can send away the ETH staked for mETH after three days"
status: candidate
severity: MEDIUM
justification: "Six forged keys replace the code after three days; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  name: "GnosisSafe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e59e778a0fb77fbb305637435c62faed9aed40f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 338191188
  whose: users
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
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "getOwners()(address[])"
  is: ["0xc77e153e3c7ab09e9216a21bd3fa2e1f4c24118d", "0xf73546da2f971bd0ed1b3c5f9c01092180db5089", "0xa081e53597173e4e405ef907c630585c22ef089b", "0x50dcf0b40e593301aa75dcb54f36f379607595ce", "0xa3c8f55be8af7402d5192b343e8bfe4bb9795c2f", "0xdc3644e172813adbf6d130262e2416975ac48af3", "0x4a42577bf6e51127c490f3639f5c8b90ec53f5b1", "0x4b6cfeca60f8bdf8abcee10f033f17cb2a928498", "0xe6a04e34d329f912aca478df7fdbe378e30eb0e5", "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070", "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93", "0x63a7e8abd9a3771af5ac0bfdef04769c2f9e2916"]
  says: "its fourteen owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xc77e153e3c7ab09e9216a21bd3fa2e1f4c24118d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xf73546da2f971bd0ed1b3c5f9c01092180db5089"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa081e53597173e4e405ef907c630585c22ef089b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x50dcf0b40e593301aa75dcb54f36f379607595ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xa3c8f55be8af7402d5192b343e8bfe4bb9795c2f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xdc3644e172813adbf6d130262e2416975ac48af3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x4a42577bf6e51127c490f3639f5c8b90ec53f5b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x4b6cfeca60f8bdf8abcee10f033f17cb2a928498"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0xe6a04e34d329f912aca478df7fdbe378e30eb0e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-10
  code: "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-11
  code: "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-12
  code: "0x3000be80ad204d327990eb403654acd1eaa8eceb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-13
  code: "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-14
  code: "0x63a7e8abd9a3771af5ac0bfdef04769c2f9e2916"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "nonce()(uint256)"
  is: 98
  says: "it has run 98 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c77e153e3c7ab09e9216a21bd3fa2e1f4c24118d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c77e153e3c7ab09e9216a21bd3fa2e1f4c24118d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: wait
  call: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "an order waits three days in the timelock, in seconds"
  for: [what, evidence-2, notes]
- id: may-order
  call: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x4e59e778a0fb77fbb305637435c62faed9aed40f"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [what, evidence-2, notes]
- id: may-run
  call: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x4e59e778a0fb77fbb305637435c62faed9aed40f"]
  is: true
  says: "and run them after the wait"
  for: [what, evidence-2, notes]
- id: may-cancel
  call: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0x4e59e778a0fb77fbb305637435c62faed9aed40f"]
  is: true
  says: "and cancel them"
  for: [what, evidence-2, notes]
- id: pool-1
  call: "0x1766be66fbb0a1883d41b4cfb0a533c5249d3b82"
  fn: "consensusLayerReceiver()(address)"
  is: "0xd4e11c28e04c0c2bf370b7a9989498b7ea02493f"
  says: "the staking pool collects its validators' ETH from the contract"
  for: [what, notes]
- id: pool-2
  call: "0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f"
  fn: "returnsAggregator()(address)"
  is: "0x1766be66fbb0a1883d41b4cfb0a533c5249d3b82"
  says: "the pool's staking contract names that collector"
  for: [what, notes]
- id: pool-3
  call: "0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f"
  fn: "mETH()(address)"
  is: "0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa"
  says: "and its token"
  for: [what, notes]
- id: pool-4
  call: "0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa"
  fn: "symbol()(string)"
  is: "mETH"
  says: "which is mETH"
  for: [what, notes]
- id: power-1
  call: "0xd4e11c28e04c0c2bf370b7a9989498b7ea02493f"
  data: "0x3659cfe60000000000000000000000002d6a67a5fa23b2c4fd0243142694a6f046f1791d"
  from: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
  is: "0x"
  says: "the timelock can replace the contract's code (here with the code it has)"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0xd4e11c28e04c0c2bf370b7a9989498b7ea02493f"
  data: "0x3659cfe60000000000000000000000002d6a67a5fa23b2c4fd0243142694a6f046f1791d"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  at: 26738500
  says: "the beacon block root that the validator record names"
  for: [what, evidence-3, notes]
- id: stake-1
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/validators/d4e11c28.tsv"
  says: "each of the pool's 6,864 validators with its balance: 219,678 ETH together"
  for: [what, evidence-3, notes]
- id: taken-over
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  data: "0x6a761202000000000000000000000000c26016f1166be7b6c5611aab104122e0f6c2ace20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000d4e11c28e04c0c2bf370b7a9989498b7ea02493f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f48000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000002d6a67a5fa23b2c4fd0243142694a6f046f1791d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186bf8642249db6b270eb5629fa7bdfb6578f26595a1af28f25480f07b061f19e6b5f3cfa91dbf66d94ee700419df1ff843dbc1d1b1da9b1c117c0b290f3c01bd241b527cdcdbb66a1e330adc9567e4ce7d6f389779efd5d673c7a69385569fe85cdb39a7b65bb0670588da6860f697ebc41c1b7c0ea7c8c69f16e1d6444ac63ce2ee1c7974561874b3161286744c7fe3a391abfd1471f62c779282d16145123ff26827576b74e1ced5584825eb9752531f8e8c1d344d67298c4dc5ebe104ad5a8ba5261cb81be88c1cde579e69be6170eb6f0c60aa505cf4ae4897f6875428337c18bf6274005c3625309fb85a901e30fa0da1a3fb03eef2efff043267c2ed05a055e37a1b74e99e52858b392790c579e888152027498591f20f246fcb6676c845d531fac9183d92ef70cca7fc2cdf5cd426d4fa081f546a304f217a255334e2233fd199691b5db740fdc0a3cc84ec42f027da4f11aa828fb5189d87a280f89b4194199666ee7222a5e363ea06233bc2bc8684873a7d9afdece92ef13d8a0eb87a4bef66d5111b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4e59e778a0fb77fbb305637435c62faed9aed40f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x53cb6b33a1ada965bf1ce45c68907ce2379934234f8b9ad0f8ecb2abbbd6fe0a": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  data: "0x6a761202000000000000000000000000c26016f1166be7b6c5611aab104122e0f6c2ace20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000d4e11c28e04c0c2bf370b7a9989498b7ea02493f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f48000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000002d6a67a5fa23b2c4fd0243142694a6f046f1791d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186bf8642249db6b270eb5629fa7bdfb6578f26595a1af28f25480f07b061f19e6b5f3cfa91dbf66d94ee700419df1ff843dbc1d1b1da9b1c117c0b290f3c01bd241b527cdcdbb66a1e330adc9567e4ce7d6f389779efd5d673c7a69385569fe85cdb39a7b65bb0670588da6860f697ebc41c1b7c0ea7c8c69f16e1d6444ac63ce2ee1c7974561874b3161286744c7fe3a391abfd1471f62c779282d16145123ff26827576b74e1ced5584825eb9752531f8e8c1d344d67298c4dc5ebe104ad5a8ba5261cb81be88c1cde579e69be6170eb6f0c60aa505cf4ae4897f6875428337c18bf6274005c3625309fb85a901e30fa0da1a3fb03eef2efff043267c2ed05a055e37a1b74e99e52858b392790c579e888152027498591f20f246fcb6676c845d531fac9183d92ef70cca7fc2cdf5cd426d4fa081f546a304f217a255334e2233fd199691b5db740fdc0a3cc84ec42f027da4f11aa828fb5189d87a280f89b4194199666ee7222a5e363ea06233bc2bc8684873a7d9afdece92ef13d8a0eb87a4bef66d5111b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  data: "0x6a761202000000000000000000000000c26016f1166be7b6c5611aab104122e0f6c2ace20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000d4e11c28e04c0c2bf370b7a9989498b7ea02493f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f48000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000002d6a67a5fa23b2c4fd0243142694a6f046f1791d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145bf8642249db6b270eb5629fa7bdfb6578f26595a1af28f25480f07b061f19e6b5f3cfa91dbf66d94ee700419df1ff843dbc1d1b1da9b1c117c0b290f3c01bd241b527cdcdbb66a1e330adc9567e4ce7d6f389779efd5d673c7a69385569fe85cdb39a7b65bb0670588da6860f697ebc41c1b7c0ea7c8c69f16e1d6444ac63ce2ee1c7974561874b3161286744c7fe3a391abfd1471f62c779282d16145123ff26827576b74e1ced5584825eb9752531f8e8c1d344d67298c4dc5ebe104ad5a8ba5261cb81be88c1cde579e69be6170eb6f0c60aa505cf4ae4897f6875428337c18bf6274005c3625309fb85a901e30fa0da1a3fb03eef2efff043267c2ed05a055e37a1b74e99e52858b392790c579e888152027498591f20f246fcb6676c845d531fac9183d92ef70cca7fc2cdf5cd426d4fa081f546a304f217a255334e2233fd199691b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4e59e778a0fb77fbb305637435c62faed9aed40f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x64af8659aaab6824c965491a44063e50ec3a2b54e701c8f05da096c7e6e2f904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt"
  says: "on a fork, six keys give the contract new code, which asks for an exit and a merge; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-4e59-1-seen
  tx: "0x58706e3737b19eaebec97a4ee718f29f568c769eb441526304331ca73e168420"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-4e59-2-seen
  tx: "0x58706e3737b19eaebec97a4ee718f29f568c769eb441526304331ca73e168420"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-4e59-3-seen
  tx: "0x58706e3737b19eaebec97a4ee718f29f568c769eb441526304331ca73e168420"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-4e59-4-seen
  tx: "0x58706e3737b19eaebec97a4ee718f29f568c769eb441526304331ca73e168420"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-4e59-5-seen
  tx: "0x58706e3737b19eaebec97a4ee718f29f568c769eb441526304331ca73e168420"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-4e59-6-seen
  tx: "0x317abee428e1c2859b91e428a63231f50432995db937885f7a3d9289d243d375"
  to: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs the timelock that can replace the code of the contract to which mETH's validators pay out, with 219,678 ETH staked. It obeys six of its fourteen ECDSA keys. A quantum attacker who derives six orders the stake into his own validators, starting after three days.

## Evidence

- [This Safe](https://etherscan.io/address/0x4e59e778a0fb77fbb305637435c62faed9aed40f) needs six of its fourteen owners, all ECDSA keys. It has no guard or module.
- It orders and runs [a timelock](https://etherscan.io/address/0xc26016f1166be7b6c5611aab104122e0f6c2ace2) of three days, the proxy admin of [the withdrawal contract](https://etherscan.io/address/0xd4e11c28e04c0c2bf370b7a9989498b7ea02493f).
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt), six forged keys make [the contract](https://etherscan.io/address/0xd4e11c28e04c0c2bf370b7a9989498b7ea02493f) ask for a validator's exit and for a merge into a stranger's. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The contract is the withdrawal address of the pool's validators. New code in it can ask the beacon chain to exit them, and the ETH then arrives in the contract. Or it asks for a merge into any other validator, the attacker's included, and then the ETH never arrives there.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the staked ETH of the 6,864 validators at block 26,738,500, at the tool's ETH price. The run asks for one of them; the new code works for all.
- How fast it goes, by the consensus spec, since a fork can't run the beacon chain: at block 26,738,500 exits had a queue of about 20 days and merges one of about 17. This stake needs one to four days more, after the three days. An accepted request can't be taken back. While the owners hold their keys they can put the old code back, which saves what hasn't been requested yet and what still arrives.
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- Who can stop it in the three days: only this Safe may cancel an order.
- Other contracts of mETH obey other Safes, which have cards of their own.
- Each key-seen check names a transaction whose signatures show an owner's public key.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
