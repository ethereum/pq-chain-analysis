---
id: safe-c367f7e8-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc367f7e88a5684a7712c29282fb41765281df68f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8304073
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it a post-quantum account; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  fn: "getOwners()(address[])"
  is: ["0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369", "0xda647e0c460bcceaaee4fd3f3dec38709f561189", "0x49912b66987d7ccbc0b908e0c7c0981656568b00"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xda647e0c460bcceaaee4fd3f3dec38709f561189"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x49912b66987d7ccbc0b908e0c7c0981656568b00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  fn: "nonce()(uint256)"
  is: 81
  says: "the Safe has run 81 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x686713194286381d586b0c66aa55a638065a45d4"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-member
  call: "0x686713194286381d586b0c66aa55a638065a45d4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-key
  code: "0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369"
  is: empty
  says: "that account has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0x686713194286381d586b0c66aa55a638065a45d4"
  fn: "txCooldown()(uint256)"
  is: 259200
  says: "a queued transaction waits 259,200 seconds, three days"
  for: [what, action, notes]
- id: delay-rule
  source: "0x686713194286381d586b0c66aa55a638065a45d4"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x686713194286381d586b0c66aa55a638065a45d4"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x686713194286381d586b0c66aa55a638065a45d4"
  fn: "owner()(address)"
  is: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-queue
  call: "0x686713194286381d586b0c66aa55a638065a45d4"
  data: "0x468721a70000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that account can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x686713194286381d586b0c66aa55a638065a45d4"
  data: "0x468721a70000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000686713194286381d586b0c66aa55a638065a45d4"
  from: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc367f7e88a5684a7712c29282fb41765281df68f"]
  is: 9030065667862986031753
  says: "the Safe holds 9,030 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000f4c2aae8ca9fe481440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821b74560d595517f773bbcff76d1ad0ae61ccf058c01be22e16522414d67858242bfffbf35cc16f37acca8d2e523bc90e4d85c943455857699ff911864edc3ecd1bf4d7b94a663f622e9521c1cb4c4d4e00bc0861aa0a3ccffd76838c40518326e063e0f031d2b2708722e679b17a2e4f483ddb1616e7035f5fe4e6080e31106bba1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc367f7e88a5684a7712c29282fb41765281df68f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 4,515 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000f4c2aae8ca9fe481440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821b74560d595517f773bbcff76d1ad0ae61ccf058c01be22e16522414d67858242bfffbf35cc16f37acca8d2e523bc90e4d85c943455857699ff911864edc3ecd1bf4d7b94a663f622e9521c1cb4c4d4e00bc0861aa0a3ccffd76838c40518326e063e0f031d2b2708722e679b17a2e4f483ddb1616e7035f5fe4e6080e31106bba1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000f4c2aae8ca9fe481440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821b74560d595517f773bbcff76d1ad0ae61ccf058c01be22e16522414d67858242bfffbf35cc16f37acca8d2e523bc90e4d85c943455857699ff911864edc3ecd1bf4d7b94a663f622e9521c1cb4c4d4e00bc0861aa0a3ccffd76838c40518326e063e0f031d2b2708722e679b17a2e4f483ddb1616e7035f5fe4e6080e31106bba1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc367f7e88a5684a7712c29282fb41765281df68f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cab0abba8db20c209f8b4d9c3e6cdfa07073a369000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cab0abba8db20c209f8b4d9c3e6cdfa07073a369000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc367f7e88a5684a7712c29282fb41765281df68f"]
  is: [1384957144555614, 554681436179667, 567133850910380, 8400, 8100, 2097355212460887623]
  says: "Aave counts $13.8M of this Safe's deposits and $5.5M of its debt"
  for: [what, justification, notes]
- id: payer-funded-owner
  tx: "0x551e7729ee21b57dc8064eb738943023c0db3578fa09db6eff6b9e41fca4350b"
  to: "0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369"
  ok: true
  says: "0x55f3116a sent 0.50 ETH to owner 0xcab0abba with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0x2979482d54a0c9f0344d8f149d8a7b17a92d5e23de9b7ce286278d7beeaa9b98"
  to: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  ok: true
  says: "owner 0xcab0abba ran a transaction of the Safe itself"
  for: [whose, notes]
- id: paid-by-funder-1
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 22760076
  to: 22760076
  min: 1
  has: "00000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "0x55f3116a paid 1,000 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-funder-2
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 22694817
  to: 22694817
  min: 1
  has: "00000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "0x55f3116a paid 1,000 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-funder-3
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 25271837
  to: 25271837
  min: 1
  has: "00000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "0x55f3116a paid 1,000 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-funder-4
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 25281222
  to: 25281222
  min: 1
  has: "00000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "0x55f3116a paid 1,000 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-funder-5
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 24384422
  to: 24384422
  min: 1
  has: "00000000000000000000000000000000000000000000002b5e3af16b18800000"
  says: "0x55f3116a paid 800 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-funder-6
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000055f3116af0dc45674d45fb677e48d82b752a4765"]
  from: 23062992
  to: 23062992
  min: 1
  has: "000000000000000000000000000000000000000000000024c123dfcd52d80000"
  says: "0x55f3116a paid 678 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-other
  logs: "0xc367f7e88a5684a7712c29282fb41765281df68f"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000fc36ac776c5b6d22adba2b0d6249e0469f2dc0ab"]
  from: 26561531
  to: 26561531
  min: 1
  has: "000000000000000000000000000000000000000000000030ca024f987b900000"
  says: "0xfc36ac77 paid 900 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two test owner keys send half the aEthWETH at the block and the real Safe refuses it; the Delay module's one key, three-day wait and owner are read at the block."
  claims: "736d3d7ce8f9a844e5ebe175eefe7ac49e24805290767e772521630d46f2a942"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $8,304,073 (was $6,764), equal to the file: $8,297,309 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "0e972bc31979a3458be25afc18ade68b0a6b1d70a4661b5c7637d910624b0c20"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 9,030 aEthWETH, less the $5.5M it owes Aave. One owner alone can queue any transaction in its delay module; it runs after three days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc367f7e88a5684a7712c29282fb41765281df68f#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 4,515 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xc367f7e88a5684a7712c29282fb41765281df68f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc367f7e88a5684a7712c29282fb41765281df68f: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.20 ETH + 3 priced tokens = $8,304,073, of it $8,297,309 on deposit, net of debt
- The Delay module obeys one owner alone, and keeps obeying that key when the owners change, so it has to be disabled too. Its transactions wait three days, in which the Safe can skip them. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $13.8M of deposits against $5.5M of debt, so $8.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: part is the owners' own, part isn't shown to be. 0x55f3116a paid in 5,478 ETH (checks paid-by-funder). 0x55f3116a also sent owner 0xcab0abba ETH, and that owner runs the Safe. But 0xfc36ac77 paid in 900 ETH (check paid-by-other), and it is no owner. Whose that money is was not established.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2026-12-30: `whose` corrected from `operator` to `mixed`: accounts that are no owner paid in more than 1% (#6709).
- 2026-12-30: read and confirmed for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
