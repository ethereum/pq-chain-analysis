---
id: gnosissafe-7b852ebc-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7b852ebc448b3638f971bac2c463db6578634f11#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2777448
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap the owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  fn: "getOwners()(address[])"
  is: ["0xe5ebcde141e98c23c150bc350b72c23fdcb747c1"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe5ebcde141e98c23c150bc350b72c23fdcb747c1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  fn: "nonce()(uint256)"
  is: 224
  says: "the Safe has run 224 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7407974ddbf539e552f1d051e44573090912cc3d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the contract of DeFi Saver's automation"
  for: [what, action, notes]
- id: module-executor
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys the executor that DeFi Saver's registry names"
  for: [what, action, notes]
- id: module-runs
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe.Operation.DelegateCall"
  says: "the module runs any code that executor names, as this Safe"
  for: [what, action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "DeFi Saver's owner Safe can put another executor in the registry"
  for: [what, action, notes]
- id: registry-need
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three of its owners"
  for: [what, action, notes]
- id: module-wait
  call: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  fn: "entries(bytes4)(address,uint256,uint256,bool,bool,bool)"
  args: ["0x0c1dc439"]
  is: ["0x3727c31d4d4c5270290ffb20c4c358c84c0792c9", 604800, 0, false, false, true]
  says: "a change of that executor in the registry waits 604,800 seconds, seven days"
  for: [what, notes]
- id: module-off
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7b852ebc448b3638f971bac2c463db6578634f11"]
  is: 2028071593563318861120
  says: "the Safe holds 2,028 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000036f892d894bd019ea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc3494db3639029f05477ba0f3ddad38863df93b79cb8545f04a17dd880fd10b02d840bcc7ce61606d54c2d9b0b078b2e99cb44f1cb8fd07af893e89258cab6a1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7b852ebc448b3638f971bac2c463db6578634f11":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 1,014 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000036f892d894bd019ea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc3494db3639029f05477ba0f3ddad38863df93b79cb8545f04a17dd880fd10b02d840bcc7ce61606d54c2d9b0b078b2e99cb44f1cb8fd07af893e89258cab6a1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e5ebcde141e98c23c150bc350b72c23fdcb747c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e5ebcde141e98c23c150bc350b72c23fdcb747c1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x7b852ebc448b3638f971bac2c463db6578634f11"]
  is: [345794409146842, 68391699142775, 201327939991761, 8100, 7800, 4095430804025162278]
  says: "Aave counts $3.5M of this Safe's deposits and $0.7M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5ebcde141e98c23c150bc350b72c23fdcb747c1", "0x0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f11"]
  from: 21750329
  to: 21750329
  min: 1
  has: "0000000000000000000000000000000000000000000000d8d726b7177a800000"
  says: "owner 0xe5ebcde1 paid 4,000 wstETH into the Safe"
  for: [whose, notes]
- id: liquity-1
  call: "0xb47ef60132deabc89580fd40e49c062d93070046"
  fn: "getLatestTroveData(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args: [85259298613410416080878928982128471555030013261347443149626169144743178926407]
  is: [198479594233430536825705, 302420414687533102585, 0, 0, 7163661506678859342, 198472430571923857966363, 5000000010000000, 992362154844343595551053579663630000000, 0, 1746746459]
  says: "a Liquity loan of this Safe: 198,480 BOLD owed (first value) against 302.42 wstETH (second)"
  for: [what, notes]
- id: liquity-run-1
  call: "0xf7cf4efcdaacab0c3f21931501133501fff51781"
  data: "0x23b872dd0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f1100000000000000000000000000000000000000000000000000000000000a77acbc7f0d8c339a636e1518495bd23a16750c3fbdc9684618ebd4541c32a575f947"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe can hand that loan and its collateral to a stranger"
  for: [what, notes]
- id: liquity-2
  call: "0xb2b2abeb5c357a234363ff5d180912d319e3e19e"
  fn: "getLatestTroveData(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args: [75612223830594747844811694143670180236762873742227582769905911215507573448955]
  is: [3544456471817673334327982, 5082886271639403926266, 0, 0, 667776587832553630512, 3543713597627984198621372, 26676348032038724, 94533337256192142910374880125447318009328, 75097601856582076098, 1798355111]
  says: "a Liquity loan of this Safe: 3,544,456 BOLD owed (first value) against 5,082.89 rETH (second)"
  for: [what, notes]
- id: liquity-run-2
  call: "0x7ae430e25b67f19b431e1d1dc048a5bcf24c0873"
  data: "0x23b872dd0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f1100000000000000000000000000000000000000000000000000000000000a77aca72b0088fef74588d2c94cdada50a86f8ca458463a850f70ca841216dfe220fb"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe can hand that loan and its collateral to a stranger"
  for: [what, notes]
- id: liquity-3
  call: "0xa2895d6a3bf110561dfe4b71ca539d84e1928b22"
  fn: "getLatestTroveData(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args: [75612223830594747844811694143670180236762873742227582769905911215507573448955]
  is: [4099028362935224054940301, 6187984283080768283886, 0, 0, 97704220010921803562, 4098888785478065595226909, 7000000000000001, 28692221498346463265477148478065595226909, 41873237147537909830, 1797619247]
  says: "a Liquity loan of this Safe: 4,099,028 BOLD owed (first value) against 6,187.98 wstETH (second)"
  for: [what, notes]
- id: liquity-run-3
  call: "0x857aecebf75f1012dc18e15020c97096aea31b04"
  data: "0x23b872dd0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f1100000000000000000000000000000000000000000000000000000000000a77aca72b0088fef74588d2c94cdada50a86f8ca458463a850f70ca841216dfe220fb"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe can hand that loan and its collateral to a stranger"
  for: [what, notes]
- id: liquity-other
  call: "0x857aecebf75f1012dc18e15020c97096aea31b04"
  data: "0x23b872dd0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f1100000000000000000000000000000000000000000000000000000000000a77aca72b0088fef74588d2c94cdada50a86f8ca458463a850f70ca841216dfe220fb"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ERC721: caller is not token owner or approved"
  says: "nobody else can"
  for: [notes]
- id: compound-wsteth
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  fn: "userCollateral(address,address)(uint128,uint128)"
  args: ["0x7b852ebc448b3638f971bac2c463db6578634f11", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [1650374775993733827647, 0]
  says: "Compound holds 1,650 of this Safe's wstETH as collateral"
  for: [notes]
- id: compound-debt
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  fn: "borrowBalanceOf(address)(uint256)"
  args: ["0x7b852ebc448b3638f971bac2c463db6578634f11"]
  is: 943183010271
  says: "against 943,183 USDT it owes there"
  for: [notes]
- id: compound-run
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  data: "0xc3b35a7e00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000000000000000000000000002cbbc6855a5db00000"
  from: "0x7b852ebc448b3638f971bac2c463db6578634f11"
  is: "0x"
  says: "the Safe can send 825 of that wstETH to a stranger"
  for: [notes]
- id: compound-other
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  data: "0x264413180000000000000000000000007b852ebc448b3638f971bac2c463db6578634f1100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000000000000000000000000002cbbc6855a5db00000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "nobody else can"
  for: [notes]
- id: came-from-outside
  logs: "0xa258c4606ca8206d8aa700ce2143d7db854d168c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cb16f82e5949975f9cf229c91c3a6d43e3b32a9e", "0x000000000000000000000000e5ebcde141e98c23c150bc350b72c23fdcb747c1"]
  from: 20534481
  to: 20534481
  min: 1
  has: "0000000000000000000000000000000000000000000000caf5ea3ef50e7c63b6"
  says: "0xcb16f82e paid owner 0xe5ebcde1 3,744 yvWETH"
  for: [whose, notes]
- id: passed-on
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e5ebcde141e98c23c150bc350b72c23fdcb747c1", "0x0000000000000000000000007b852ebc448b3638f971bac2c463db6578634f11"]
  from: 20534994
  to: 20534994
  min: 1
  has: "000000000000000000000000000000000000000000000022707106de1bf55902"
  says: "513 blocks later the owner paid 635 wstETH into the Safe"
  for: [whose, notes]
- id: owner-trace
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d90f104b0288d293c1f8c1ddcce83502a1c87fd9/safe-owner-payments/held-today/asset-trace-7b852ebc/one-week.txt"
  says: "the owner's account traced asset by asset: 99.8%, 99.8%, and 89.6% to 98.0% of what the Safe holds is his"
  for: [whose, notes]
- id: owner-trace-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d90f104b0288d293c1f8c1ddcce83502a1c87fd9/safe-owner-payments/held-today/asset-trace-7b852ebc/replay_owner.py"
  says: "the script, which runs from the published transfer lists"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One test owner key sends 1,014 aEthweETH at the block; the Safe can hand over its three Liquity loans, 21.7M of collateral, and nobody else can."
  claims: "74c347f039f563b5d3f27ec2ab6a23a9307042d8ef721aa7aee148b764158ed3"
- who: "skylenet:T-01a2d197-d46a-762c-bbf4-9c0a90add90e, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,738,500: the owner's share is 99.8%, 99.8% and 89.6-98.0% by the three accountings the census ruled on, so whose is mixed."
  claims: "6ffe12e16b2cf316d42deb778681bcb071f85c6e596944ff3ae5d1d526f62618"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,777,448 equals the value tool's figure at the block (was $8,302 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "385d4d5a4a7c49d3eb90a3b30d0abc9a372f1a50f7e82f9aad7e95a7aafe865c"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 6,490 wstETH and 5,083 rETH behind Liquity loans of 7.8M BOLD. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7b852ebc448b3638f971bac2c463db6578634f11#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 1,014 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x7b852ebc448b3638f971bac2c463db6578634f11) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x7b852ebc448b3638f971bac2c463db6578634f11: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $2,777,448, of it $2,769,146 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Left out of that sum: three Liquity loans, $21.7M of collateral against $7.8M of debt, and Compound, $3.2M against $0.9M (checks `liquity-*`, `compound-*`).
- Aave counts $3.5M of deposits against $0.7M of debt, so $2.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. The amount in it is what passed, not the most that can leave.
- Whose money: only the owner paid in, $159M at Aave's prices at the block over the Safe's whole life, and $133M went back out. Within a week before some of those payments he had received money from 0xac5406ae, 0xcb16f82e and 0x77ee52b2, which aren't shown to be his (came-from-outside, passed-on). Traced asset by asset through his account, the owner's share of what the Safe holds today is 99.8% if his spending takes from every source in proportion, 99.8% if the newest money goes first, and 89.6% to 98.0% if his own money goes first (owner-trace). So nearly all is his, and a small part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and rewrote the note on whose money it is. `whose` stands.
- 2026-12-31: #6709: corrected by its confirmer: it had missed the money in Liquity and Compound, the larger part of what the Safe holds. The rating stands.
- 2027-01-01: `whose` from operator to mixed: money from three other accounts passed through the owner, traced asset by asset (#7102, #6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
