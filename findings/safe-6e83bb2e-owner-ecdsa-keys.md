---
id: safe-6e83bb2e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6e83bb2e9271691e8b91badcd514479458c5dbe1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  fn: "getOwners()(address[])"
  is: ["0x9d323ebfdd839144ab47976eeddf3ae53f9237bf", "0x809ced6008ef531efcff9b1d5e97ca19623a18fb", "0x381d38bcf077f5c7fec826ace22d9f7be66ff4e1"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9d323ebfdd839144ab47976eeddf3ae53f9237bf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x809ced6008ef531efcff9b1d5e97ca19623a18fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x381d38bcf077f5c7fec826ace22d9f7be66ff4e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  fn: "nonce()(uint256)"
  is: 147
  says: "the Safe has run 147 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e83bb2e9271691e8b91badcd514479458c5dbe1"]
  is: 728258047542340695543
  says: "the Safe holds 728 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000013bd4e29e1b2609afb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082299446c9cc664080cb5e4bd8fcd1e27476a632854712656e935bf56456062fb4257e415db193b6c0bf7efe4b079d5ffcacb2068938743ec2086a450b77d2fe811c30f57eabfdd7ae0cc5e2c135dc02e1710b876f130716aa9c596b1895405930704f96466cb9ea417b6e0570433304ac0976b1998bbe857404c3f35c51320f8c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6e83bb2e9271691e8b91badcd514479458c5dbe1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 364 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000013bd4e29e1b2609afb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082299446c9cc664080cb5e4bd8fcd1e27476a632854712656e935bf56456062fb4257e415db193b6c0bf7efe4b079d5ffcacb2068938743ec2086a450b77d2fe811c30f57eabfdd7ae0cc5e2c135dc02e1710b876f130716aa9c596b1895405930704f96466cb9ea417b6e0570433304ac0976b1998bbe857404c3f35c51320f8c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000013bd4e29e1b2609afb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082299446c9cc664080cb5e4bd8fcd1e27476a632854712656e935bf56456062fb4257e415db193b6c0bf7efe4b079d5ffcacb2068938743ec2086a450b77d2fe811c30f57eabfdd7ae0cc5e2c135dc02e1710b876f130716aa9c596b1895405930704f96466cb9ea417b6e0570433304ac0976b1998bbe857404c3f35c51320f8c3a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6e83bb2e9271691e8b91badcd514479458c5dbe1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d323ebfdd839144ab47976eeddf3ae53f9237bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d323ebfdd839144ab47976eeddf3ae53f9237bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x6e83bb2e9271691e8b91badcd514479458c5dbe1"]
  is: [139985783811145, 52641250827663, 57947518383141, 8200, 7900, 2180577796316678258]
  says: "Aave counts $1.4M of this Safe's deposits and $0.5M of its debt"
  for: [what, justification, notes]
- id: payer-funded-owner
  tx: "0x75b0b17b6233e83342da68219b9d8b9acf3be89864ee1eee6b531a4d73da555d"
  to: "0x809ced6008ef531efcff9b1d5e97ca19623a18fb"
  ok: true
  says: "0xfbcbd419 sent 0.01 ETH to owner 0x809ced60 with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0x3fb2f9c52e6abff3d6402fe794c847bffc874c8b2b427b9ee208bdcedc31ac5a"
  to: "0x6e83bb2e9271691e8b91badcd514479458c5dbe1"
  ok: true
  says: "owner 0x809ced60 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-owner-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26564505
  to: 26564505
  min: 1
  has: "00000000000000000000000000000000000000000000000561b04cf32dae2f53"
  says: "owner 0x381d38bc paid 99.27 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26457490
  to: 26457490
  min: 1
  has: "00000000000000000000000000000000000000000000000309547f929f67b469"
  says: "owner 0x381d38bc paid 56.01 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26549654
  to: 26549654
  min: 1
  has: "00000000000000000000000000000000000000000000000308a44a4447b71b12"
  says: "owner 0x381d38bc paid 55.96 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26414533
  to: 26414533
  min: 1
  has: "0000000000000000000000000000000000000000000000022b74bfa04548b4bb"
  says: "owner 0x381d38bc paid 40.02 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26564396
  to: 26564396
  min: 1
  has: "0000000000000000000000000000000000000000000000022b1c8c1227a00000"
  says: "owner 0x381d38bc paid 40.00 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26564410
  to: 26564410
  min: 1
  has: "000000000000000000000000000000000000000000000001c29711741b9aa7a1"
  says: "owner 0x381d38bc paid 32.47 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-7
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26385879
  to: 26385879
  min: 1
  has: "000000000000000000000000000000000000000000000001bc7b0e3a9643d48c"
  says: "owner 0x381d38bc paid 32.03 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-8
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000381d38bcf077f5c7fec826ace22d9f7be66ff4e1", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 26564401
  to: 26564401
  min: 1
  has: "000000000000000000000000000000000000000000000001a055690d9db80000"
  says: "owner 0x381d38bc paid 30.00 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-funder-9
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fbcbd419ed2cc1ca396afbb233ac1d7aac7b2af9", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 24668551
  to: 24668551
  min: 1
  has: "000000000000000000000000000000000000000000000001c386f8d7a9b005c1"
  says: "0xfbcbd419 paid 32.54 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-funder-10
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fbcbd419ed2cc1ca396afbb233ac1d7aac7b2af9", "0x0000000000000000000000006e83bb2e9271691e8b91badcd514479458c5dbe1"]
  from: 24668520
  to: 24668520
  min: 1
  has: "00000000000000000000000000000000000000000000000152a539f31fc83851"
  says: "0xfbcbd419 paid 24.40 wstETH into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-16c3-73b2-89dd-15ecfb06dc61, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, three plain ECDSA owners; two test keys send 364 aEthwstETH, refused with real owners and with one key short; no modules, no guard; swapOwner is a Safe self-call, so the owners can swap in post-quantum signer contracts in place; mixed whose backed by owner and funder wstETH payments and the owner-run Safe transaction."
  claims: "d617c48986dbd8be20b5d3742f168d6521863b3cd422b8ef6f334682f9dc4c5a"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 728 aEthwstETH, less the $0.5M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6e83bb2e9271691e8b91badcd514479458c5dbe1#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 364 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x6e83bb2e9271691e8b91badcd514479458c5dbe1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x6e83bb2e9271691e8b91badcd514479458c5dbe1: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,399,858 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.4M of deposits against $0.5M of debt, so $0.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: part is the owners' own, part isn't shown to be. Owner 0x381d38bc paid in 386 wstETH and 0xfbcbd419 paid in 56.94 wstETH (checks paid-by-owner and paid-by-funder). 0xfbcbd419 also sent owner 0x809ced60 ETH, and that owner runs the Safe. At the block's prices that is worth about $841k, about 96% of the $873k the Safe holds, net of its debt. But another Safe, 0x4668296d, left about $46k, by a count of all transfers in an index of the chain, and nothing shows whose that is.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from payments by an account that funded an owner, by the census's test on #6632.
