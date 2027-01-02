---
id: gnosissafe-5be9a495-safe-owner-ecdsa-keys
format: 2
title: Three forged owner keys empty this Safe and the WLFI contracts it controls
status: confirmed
severity: MEDIUM
justification: 'Fixable without a protocol change, but only if the owners act: 3 of 5 sign to swap each key for
  a post-quantum signer.'
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 470326637
  whose: mixed
  basis: escrow
activity: {}
impact: funds-loss
action: Swap each owner via swapOwner for a post-quantum contract signer that answers the legacy isValidSignature(bytes,bytes).
evidence_level: executed
checks:
- id: singleton
  storage: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  slot: '0x0'
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: slot 0 of the proxy holds the Safe 1.3.0 singleton, the code every call runs
  for:
  - upgradeable
- id: proxycode
  source: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  file: GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy forwards every call to the singleton in slot 0
  for:
  - upgradeable
- id: version
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe answers version 1.3.0
  for:
  - notes
- id: threshold
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getThreshold()(uint256)
  is: 3
  says: three owner approvals are needed
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getOwners()(address[])
  is:
  - '0x0cb30cc659e9cfa2a4bea140eb3577a51aa2f661'
  - '0xc0670953bc75aaa28f93464bb6907154a035b576'
  - '0x2adacc76089b26b03189d999991134052458e515'
  - '0x2652067bc90dd89bb67ae6f08a723d58b05e543b'
  - '0x407f66afb4f9876637accc3246099a2f9705c178'
  says: the Safe has five owners
  for:
  - evidence-2
  - what
- id: code1
  code: '0x0cb30cc659e9cfa2a4bea140eb3577a51aa2f661'
  is: empty
  says: 'owner 1 has no code: an ordinary ECDSA account, no EIP-7702 delegation'
  for:
  - evidence-2
  - what
- id: code2
  code: '0xc0670953bc75aaa28f93464bb6907154a035b576'
  is: empty
  says: 'owner 2 has no code: an ordinary ECDSA account, no EIP-7702 delegation'
  for:
  - evidence-2
  - what
- id: code3
  code: '0x2adacc76089b26b03189d999991134052458e515'
  is: empty
  says: 'owner 3 has no code: an ordinary ECDSA account, no EIP-7702 delegation'
  for:
  - evidence-2
  - what
- id: code4
  code: '0x2652067bc90dd89bb67ae6f08a723d58b05e543b'
  is: empty
  says: 'owner 4 has no code: an ordinary ECDSA account, no EIP-7702 delegation'
  for:
  - evidence-2
  - what
- id: code5
  code: '0x407f66afb4f9876637accc3246099a2f9705c178'
  is: empty
  says: 'owner 5 has no code: an ordinary ECDSA account, no EIP-7702 delegation'
  for:
  - evidence-2
  - what
- id: nonce1
  nonce: '0x0cb30cc659e9cfa2a4bea140eb3577a51aa2f661'
  min: 1
  says: owner 1 has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: nonce2
  nonce: '0xc0670953bc75aaa28f93464bb6907154a035b576'
  min: 1
  says: owner 2 has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: nonce3
  nonce: '0x2adacc76089b26b03189d999991134052458e515'
  min: 1
  says: owner 3 has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: nonce4
  nonce: '0x2652067bc90dd89bb67ae6f08a723d58b05e543b'
  min: 1
  says: owner 4 has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: nonce5
  nonce: '0x407f66afb4f9876637accc3246099a2f9705c178'
  min: 1
  says: owner 5 has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: intx
  tx: '0x8cf0a7fc3b32193bc45277a3ed907fab286d10675d83833fc2c92de1d13b9584'
  to: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  ok: true
  says: the Safe executed a signed transaction at block 26,437,049, so it is in use
  for:
  - what
- id: checksig
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks threshold-many signatures over the transaction hash
  for:
  - evidence-1
  - what
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: 'success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);'
  says: after the signature check, execTransaction runs the call the owners signed
  for:
  - evidence-1
  - upgradeable
  - what
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  lines:
  - 292
  - 300
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: a signature slot with v other than 0 or 1 is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: isowner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: each recovered or named address must be a distinct owner
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  lines:
  - 257
  - 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: 'v == 0: a contract owner is asked through legacy ERC-1271 with a signature of any length'
  for:
  - action
  - evidence-1
  - justification
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  lines:
  - 286
  - 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: 'v == 1: an owner that is the sender or approved the hash on-chain counts'
  for:
  - evidence-1
- id: anycall
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/Executor.sol
  line: 23
  has: success := call(txGas, to, value, add(data, 0x20), mload(data), 0, 0)
  says: the signed transaction is any call with any value
  for:
  - what
- id: delegate
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/Executor.sol
  line: 18
  has: success := delegatecall(txGas, to, add(data, 0x20), mload(data), 0, 0)
  says: a signed delegatecall can rewrite any storage, including the singleton in slot 0
  for:
  - upgradeable
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 111
  has: owners[newOwner] = owners[oldOwner];
  says: swapOwner replaces one owner with another address
  for:
  - action
  - justification
- id: self
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: owner changes run only as a call from the Safe itself, that is a signed execTransaction
  for:
  - action
  - justification
- id: noguard
  storage: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no guard is set
  for:
  - what
- id: nomodules
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so nothing executes without owner signatures
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  is: 27483816256661
  says: the Safe holds 0.00003 ETH
  for:
  - notes
- id: wlfi
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  is: 17638158289412375733934658203
  says: the Safe itself holds 17.64 billion WLFI
  for:
  - what
  - whose
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the Safe expects the legacy isValidSignature(bytes,bytes) magic value 0x20c13b0b, not the final ERC-1271
    0x1626ba7e
  for:
  - action
  - evidence-1
  - justification
- id: tokenowner
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: owner()(address)
  is: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  says: this Safe is the owner of the WLFI token
  for:
  - evidence-3
  - whose
- id: adminslot
  storage: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
  says: the WLFI token proxy's EIP-1967 admin is the ProxyAdmin 0x7f533afa
  for:
  - evidence-3
  - what
  - whose
- id: paowner
  call: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
  fn: owner()(address)
  is: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  says: this Safe owns the ProxyAdmin of the WLFI token
  for:
  - evidence-3
  - what
  - whose
- id: paupgrade
  call: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
  data: '0x9623609d000000000000000000000000da5e1988097297dcdc1f90d4dfe7909e847cbef600000000000000000000000073fe14ff5a25e4363a72828cccd8444f0748fde700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  is: 0x
  says: called by this Safe, the ProxyAdmin's upgradeAndCall on the WLFI token proxy succeeds
  for:
  - evidence-3
  - what
  - whose
- id: panotother
  call: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
  data: '0x9623609d000000000000000000000000da5e1988097297dcdc1f90d4dfe7909e847cbef600000000000000000000000073fe14ff5a25e4363a72828cccd8444f0748fde700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000bad'
  says: called by any other address, upgradeAndCall reverts with OwnableUnauthorizedAccount
  for:
  - evidence-3
  - what
- id: usd1
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  is: 10039915000100000000000000
  says: "the Safe itself holds 10.04 million USD1"
  for: [what, notes]
- id: sub-1
  call: "0x9e8f9a6ea64cbba627749de83c32d2096ba0c787"
  fn: "getOwners()(address[])"
  is: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  says: "this Safe's one owner is the Safe of this card"
  for: [what, notes]
- id: sub-1-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9e8f9a6ea64cbba627749de83c32d2096ba0c787"]
  is: 500000000000000000000000000
  says: "and it holds 500 million WLFI"
  for: [what, notes]
- id: sub-2
  call: "0x284cf133aa570f29da0961be897dbbb2a37962f8"
  fn: "getOwners()(address[])"
  is: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  says: "this Safe's one owner is the Safe of this card"
  for: [what, notes]
- id: sub-2-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x284cf133aa570f29da0961be897dbbb2a37962f8"]
  is: 401963354269959328399435985
  says: "and it holds 402 million WLFI"
  for: [what, notes]
- id: sub-3
  call: "0xfef30c262676de9af5e5e9ba999cf774000b14b4"
  fn: "getOwners()(address[])"
  is: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  says: "this Safe's one owner is the Safe of this card"
  for: [what, notes]
- id: sub-3-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfef30c262676de9af5e5e9ba999cf774000b14b4"]
  is: 7154970754230000000000000000
  says: "and it holds 7.15 billion WLFI"
  for: [what, notes]
- id: sub-4
  call: "0xebf7497f4276610e57b7382c3b41e565e08bf394"
  fn: "getOwners()(address[])"
  is: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  says: "this Safe's one owner is the Safe of this card"
  for: [what, notes]
- id: sub-4-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0xebf7497f4276610e57b7382c3b41e565e08bf394"]
  is: 378310214430000000000000000
  says: "and it holds 378 million WLFI"
  for: [what, notes]
- id: sub-5
  call: "0x75ea96e5f51feb4dbb8460c602a5aa3ef8f4ef14"
  fn: "getOwners()(address[])"
  is: ["0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"]
  says: "this Safe's one owner is the Safe of this card"
  for: [what, notes]
- id: sub-5-holds
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x75ea96e5f51feb4dbb8460c602a5aa3ef8f4ef14"]
  is: 365481160000000000000000
  says: "and it holds 365,481 USD1"
  for: [what, notes]
- id: vest-admin
  storage: "0x74b4f6a2e579d730aacb9dd23cfbbaeb95029583"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x9340cf5e3712a2e697bd4501c28ca05a31e954bf"
  says: "the vesting contract's code is changed by this ProxyAdmin"
  for: [what, notes]
- id: vest-admin-owner
  call: "0x9340cf5e3712a2e697bd4501c28ca05a31e954bf"
  fn: "owner()(address)"
  is: "0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"
  says: "which this Safe owns"
  for: [what, notes]
- id: vest-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x74b4f6a2e579d730aacb9dd23cfbbaeb95029583"]
  is: 46114208802289975643983224649
  says: "the vesting contract holds 46.1 billion WLFI"
  for: [what, whose, notes]
- id: vest-owed
  call: "0x74b4f6a2e579d730aacb9dd23cfbbaeb95029583"
  fn: "totalUnclaimed()(uint256)"
  is: 46114208692807197540572203798
  says: "what it still owes the people whose WLFI is vesting"
  for: [whose, notes]
- id: stake-admin
  storage: "0x196fee96efeaad585483a6d950e70286b6851923"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x638820b90a9352295d75efbf80001bfdd2d6c504"
  says: "the staking contract's code is changed by this ProxyAdmin"
  for: [what, notes]
- id: stake-admin-owner
  call: "0x638820b90a9352295d75efbf80001bfdd2d6c504"
  fn: "owner()(address)"
  is: "0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"
  says: "which this Safe owns"
  for: [what, notes]
- id: stake-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x196fee96efeaad585483a6d950e70286b6851923"]
  is: 498186276578049166835708695
  says: "the staking contract holds 498 million WLFI"
  for: [what, whose, notes]
- id: stake-usd1
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x196fee96efeaad585483a6d950e70286b6851923"]
  is: 1425000000000000000000000
  says: "and 1.425 million USD1"
  for: [what, notes]
- id: pool-owner
  call: "0xc785d05961b3c537cac11f1d496876a255f6d650"
  fn: "owner()(address)"
  is: "0x5be9a4959308a0d0c7bc0870e319314d8d957dbb"
  says: "this Safe owns the bridge's WLFI pool, and can name who withdraws from it"
  for: [what, notes]
- id: pool-holds
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc785d05961b3c537cac11f1d496876a255f6d650"]
  is: 1269060342827915599246099871
  says: "the pool holds 1.27 billion WLFI"
  for: [what, whose, notes]
- id: wlfi-price
  call: "0x14e5fc91ddb3f97c33013cc9fa74f54062ad1aa1"
  fn: "latestAnswer()(int256)"
  is: 619979
  says: "the price feed gives WLFI as $0.0062"
  for: [notes]
- id: vest-largest
  call: "0x74b4f6a2e579d730aacb9dd23cfbbaeb95029583"
  fn: "unclaimed(address)(uint256)"
  args: ["0x1246e490308db61dca45ead613f47430de3830ad"]
  is: 14175000000000000000000000000
  says: "one account alone is owed 14.2 billion of it"
  for: [whose, notes]
- id: vest-holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ffed5cbf02b07d4c36879161cf98a0099a64adaf/multisig-power/three-wallets/wlfi-vesting.md"
  says: "who the vesting contract owes: 15 accounts 31.4 billion, about 64,600 others the rest"
  for: [whose, notes]
- id: staked
  call: "0x196fee96efeaad585483a6d950e70286b6851923"
  fn: "totalActiveWlfi()(uint256)"
  is: 498185949999477846835708695
  says: "people have locked 498 million WLFI in the staking contract"
  for: [whose, notes]
- id: wlfi-price-then
  call: "0x14e5fc91ddb3f97c33013cc9fa74f54062ad1aa1"
  fn: "latestAnswer()(int256)"
  is: 4606874
  at: 26438999
  says: "at the earlier block the same feed gave WLFI as $0.0461"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1aa3c751dd68a6376343c2f80b0e8760c3eb3973/multisig-power/three-wallets/world-liberty.txt"
  says: "the run on a fork: three test keys, one transaction, and what it takes"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1aa3c751dd68a6376343c2f80b0e8760c3eb3973/multisig-power/three-wallets/Wlfi.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-5be9a495, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 3-of-5 Safe 1.3.0 whose five owners are plain ECDSA
    keys with exposed public keys; it holds about $581.6M (mostly WLFI) and owns the WLFI token and its ProxyAdmin,
    so three forged keys can also upgrade WLFI and reach every holder (whose: mixed). Fix: swapOwner to post-quantum
    signer contracts answering Safe 1.3.0''s legacy isValidSignature(bytes,bytes). Second version after a return;
    two refuters agree; Claude read the sheet.'
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 3, five code-less owners with nonces, no guard or module, the ProxyAdmin and pool owner reads and the fork run whose take equals the nine balances settle it"
  claims: "d7034e41b6b7346bb5e7b1745c9c0e7bfcc89b0972bb59fc583fe2cd0749d1e4"
related: []
---

## What happens

This Safe obeys three of its five owners, all ECDSA keys. In one transaction, a quantum attacker who derives three empties it and the Safes and contracts it controls: 74 billion WLFI, the project's own token, and 11.8 million USD1. They can also upgrade WLFI and take any holder's tokens.

## Evidence

- [The Safe's code](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) counts owners' ECDSA signatures, legacy ERC-1271 answers or approved hashes, then runs the signed call.
- [This Safe](https://etherscan.io/address/0x5be9a4959308a0d0c7bc0870e319314d8d957dbb#readProxyContract) needs 3 of 5 owners; all five are accounts without code that have sent transactions.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/1aa3c751dd68a6376343c2f80b0e8760c3eb3973/multisig-power/three-wallets/world-liberty.txt), three test keys in the owners' places take it all; two are refused. The Safe also owns [WLFI's ProxyAdmin](https://etherscan.io/address/0x7f533afa9e994b7e44673188034f9ce52886a0c0#readContract).

## Reviewer notes

### Mechanism

execTransaction asks checkSignatures for three distinct owners, then runs any call or delegatecall. A slot with v of 27 or more is recovered with ecrecover. With v of 0 a contract owner is asked through the legacy isValidSignature(bytes,bytes). With v of 1 the sender or an approved hash counts. swapOwner runs only as a call of the Safe itself.

What three keys reach (the run, in one Safe transaction):
- the Safe's own 17.64 billion WLFI and 10.04 million USD1;
- five Safes whose one owner it is (sub-1 to sub-5): 8.44 billion WLFI and 365,481 USD1;
- the vesting contract, by an upgrade: 46.11 billion WLFI;
- the staking contract, by an upgrade: 498 million WLFI and 1.425 million USD1;
- the WLFI pool of Chainlink's bridge, by naming itself as the one who withdraws: 1.27 billion WLFI.

Nothing stands in the way: no timelock, no guard, no module. It is one transaction, so nobody has time to react.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- `value.usd` is all that the run takes, at the price feeds: 73,954,858,034 WLFI at $0.0062 (wlfi-price) is $458.5 million, and 11,830,396 USD1 is $11.8 million. The Safe's own part is $119.4 million.
- `value.usd` was $581.6 million before. It is lower now because WLFI's price fell from $0.0461 at block 26,438,999 to $0.0062 at block 26,740,000 (wlfi-price-then, wlfi-price), although the count is wider. 97% of the value is WLFI.
- The count leaves out the WLFI that holders keep in their own wallets, which an upgrade of the token would also reach.
- Two other cards count part of this money: lockreleasetokenpool-c785d059-ccip-commit-signers (the pool) and wlfistaking-196fee96-rotate-signer-before-migrating (the staking contract).
- Whose money, in WLFI: 46.11 billion in the vesting contract belong to the accounts whose WLFI is vesting. Fifteen of them have 31.41 billion, and who they are isn't established (vest-holders, vest-largest); about 64,600 others have 14.70 billion. 498 million are stakers' (staked), 1.27 billion are owed to holders on other chains (pool-holds), and 26.07 billion, with 10.41 million USD1, are in the six Safes, not traced to who paid them in. The staking contract's 1.425 million USD1 are rewards. So the value is mixed.
- The owners' keys are exposed: all five accounts have sent transactions.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2027-01-02: read again at a later block. The value now counts what the Safe controls, from a run on a fork; before, $581.6 million was what the Safe itself held (#7194).
