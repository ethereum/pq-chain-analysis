---
id: safe-210cfcf5-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  name: "Safe"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0x210cfcf53d1f9648c1c4dcaee677f0cb06914364#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4948194
  whose: operator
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  fn: "getOwners()(address[])"
  is: ["0xe1e0020bb8e4a4bb8ba7cc4aa743458aa08ee134", "0xc6d0aa9c0ba06bf1b0fb6a01020d9411683de75c", "0x1f9d500041f49f924bfce9b4d480821a376d0ade", "0xfa58be38fa754a4a2aa9a43a80191d20726d8cce", "0x0197b1e260c5072025016e34e77df02b3c3e56c8", "0xa2ba845c0b954cd1ea7976fa53465a57d6505ad7"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe1e0020bb8e4a4bb8ba7cc4aa743458aa08ee134"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc6d0aa9c0ba06bf1b0fb6a01020d9411683de75c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1f9d500041f49f924bfce9b4d480821a376d0ade"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfa58be38fa754a4a2aa9a43a80191d20726d8cce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x0197b1e260c5072025016e34e77df02b3c3e56c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xa2ba845c0b954cd1ea7976fa53465a57d6505ad7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  fn: "nonce()(uint256)"
  is: 44
  says: "the Safe has run 44 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x210cfcf53d1f9648c1c4dcaee677f0cb06914364", 0, 50]
  is: [["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
  is: contract
  says: "0xbe8e3e36 is a contract"
  for: [what, action, notes]
- id: allow-1-usds
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x210cfcf53d1f9648c1c4dcaee677f0cb06914364", "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb", "0xdc035d45d973e3ec169d2276ddab16f1e407384f"]
  is: [10000000000000000000000000000, 0, 0, 29354227, 1]
  says: "0xbe8e3e36 may send 10,000,000,000 USDS in all, without a reset; 0 of it is spent"
  for: [what, action, notes]
- id: allow-1-sky
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x210cfcf53d1f9648c1c4dcaee677f0cb06914364", "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb", "0x56072c95faa701256059aa122697b133aded9279"]
  is: [10000000000000000000000000000, 0, 0, 29420245, 1]
  says: "0xbe8e3e36 may send 10,000,000,000 SKY in all, without a reset; 0 of it is spent"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"]
  is: 4581951930130535375762288
  says: "the Safe holds 4,581,952 USDS"
  for: [what, evidence-3]
- id: taken
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003ca441ca1c7f6d56cf37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014557ad8781a39f8cafd9e8627afa07db4ca71bf10c4787a7ada429046dfe97a5f011f9cb3afbc033e4c5d8d3782e9b321c31eac8363b174e31f02bfd02f31095a51c35586f53bdb6fed4685895b01546602bc37da5e71a9187ecebfcc58be0f5f47101ac9b83bf920b72ad2c77be4520d2f2e185f3cac6e18e0ffa2a127b387d391f1b777c5e5f38c04f60dcf93d9e48da44d0647dd3ac35b0accbf4bde4b70c6c29bc56286584833c135430d079f151b1fd6a8413d050a04f530228dc53309c6bbff61cb02a1cfa5aab7649a9c270e20036444349fcfd90fd4bf36f58f9bc8473658345488a4720c5a5ca8bdab541d3527d131ddf54080ef83c6cfa11cb4af15af33f771b205996090b202b71f293c62560517f4d539f4f639ad11256557842809effc47e5593119eb54978b8d58c5b6bbcef57b434302a93dab2144c9e640ac87c3c0e5a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003ca441ca1c7f6d56cf37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014557ad8781a39f8cafd9e8627afa07db4ca71bf10c4787a7ada429046dfe97a5f011f9cb3afbc033e4c5d8d3782e9b321c31eac8363b174e31f02bfd02f31095a51c35586f53bdb6fed4685895b01546602bc37da5e71a9187ecebfcc58be0f5f47101ac9b83bf920b72ad2c77be4520d2f2e185f3cac6e18e0ffa2a127b387d391f1b777c5e5f38c04f60dcf93d9e48da44d0647dd3ac35b0accbf4bde4b70c6c29bc56286584833c135430d079f151b1fd6a8413d050a04f530228dc53309c6bbff61cb02a1cfa5aab7649a9c270e20036444349fcfd90fd4bf36f58f9bc8473658345488a4720c5a5ca8bdab541d3527d131ddf54080ef83c6cfa11cb4af15af33f771b205996090b202b71f293c62560517f4d539f4f639ad11256557842809effc47e5593119eb54978b8d58c5b6bbcef57b434302a93dab2144c9e640ac87c3c0e5a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003ca441ca1c7f6d56cf37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014557ad8781a39f8cafd9e8627afa07db4ca71bf10c4787a7ada429046dfe97a5f011f9cb3afbc033e4c5d8d3782e9b321c31eac8363b174e31f02bfd02f31095a51c35586f53bdb6fed4685895b01546602bc37da5e71a9187ecebfcc58be0f5f47101ac9b83bf920b72ad2c77be4520d2f2e185f3cac6e18e0ffa2a127b387d391f1b777c5e5f38c04f60dcf93d9e48da44d0647dd3ac35b0accbf4bde4b70c6c29bc56286584833c135430d079f151b1fd6a8413d050a04f530228dc53309c6bbff61cb02a1cfa5aab7649a9c270e20036444349fcfd90fd4bf36f58f9bc8473658345488a4720c5a5ca8bdab541d3527d131ddf54080ef83c6cfa11cb4af15af33f771b205996090b202b71f293c62560517f4d539f4f639ad11256557842809effc47e5593119eb54978b8d58c5b6bbcef57b434302a93dab2144c9e640ac87c3c0e5a1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1e0020bb8e4a4bb8ba7cc4aa743458aa08ee134000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x210cfcf53d1f9648c1c4dcaee677f0cb06914364"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1e0020bb8e4a4bb8ba7cc4aa743458aa08ee134000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: sky-pause-proxy
  call: "0xda0ab1e0017debcd72be8599041a2aa3ba7e740f"
  fn: "getAddress(bytes32)(address)"
  args: ["0x4d43445f50415553455f50524f58590000000000000000000000000000000000"]
  is: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
  says: "Sky's own list of contracts names that delegate its pause proxy, which acts only for its governance"
  for: [what, project, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/money-owners/project-pages/README.md"
  says: "Sky's executive vote names this exact address as its Core Council's budget Safe; and who paid in"
  for: [project, whose, notes]
- id: budget-1
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000210cfcf53d1f9648c1c4dcaee677f0cb06914364"]
  from: 24369632
  to: 24369632
  min: 1
  has: "000000000000000000000000000000000000000000057c78434a4381a8740000"
  says: "6,632,421 USDS were minted to the Safe in one payment"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-6 EOA Safe 1.4.1 (legacy selector), no guard; the module's only delegate is Sky's pause proxy per its chainlog; Sky's spell names it Core Council budget Safe; owners' share 0%, so operator."
  claims: "4bd4afae51eef8d97e22c8a34ca097352018a5036653d28a43566a74c639127c"
related: []
---

## What happens

This Safe obeys five of its six owners, all ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 4,581,952 USDS. Sky's governance contract can also take its USDS and SKY through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x210cfcf53d1f9648c1c4dcaee677f0cb06914364#readProxyContract) needs five of its six owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDS](https://etherscan.io/address/0xdc035d45d973e3ec169d2276ddab16f1e407384f?a=0x210cfcf53d1f9648c1c4dcaee677f0cb06914364) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x210cfcf53d1f9648c1c4dcaee677f0cb06914364: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.02 ETH + 3 priced tokens = $4,948,194
- Allowance Module: 0xbe8e3e36 (a contract) may send 10,000,000,000 USDS in all, without a reset; 0xbe8e3e36 (a contract) may send 10,000,000,000 SKY in all, without a reset.
- The module's only delegate is Sky's pause proxy, which runs what Sky's governance votes for (sky-pause-proxy). It adds no key. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDS $4.6M, stETH $367k; $4.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Sky's own. An executive vote of Sky pays this Safe from Sky's surplus and names it the Core Council's budget Safe (named). 55.2 million USDS were minted to it in 17 payments (budget-1 is the largest). Plain accounts paid in smaller sums (who-paid). A project's own treasury or budget counts as the operator's (the census on #6753).

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
