---
id: gnosissafe-83e36aaa-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  name: "GnosisSafe"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1676376
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  fn: "getOwners()(address[])"
  is: ["0x317f6b2493ced7f104cd026cacd71146ed4b098a", "0x70787b789d2f8b77dddf45de31fa05ad68330ba0", "0x00a8456aa38c1529902895f049c489a5136dee2f", "0xe3a76328ede8fd61d5fa7840b878dd69cdfd67d8", "0xeef3026ef864c9398c008195e65d16d9cb42a512"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x317f6b2493ced7f104cd026cacd71146ed4b098a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x70787b789d2f8b77dddf45de31fa05ad68330ba0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x00a8456aa38c1529902895f049c489a5136dee2f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe3a76328ede8fd61d5fa7840b878dd69cdfd67d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xeef3026ef864c9398c008195e65d16d9cb42a512"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  is: 1150478198338
  says: "the Safe holds 1,150,478 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010bddd826420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3dc37bae2db21856b7e7b5fc5edb555f984ef8b33947e7410043fde79fa265242217e1aa707843c1dc03de3f35a4326fdc456e85bb238218b3c5640e3ea4dae491cd08ee9771b29d33835b35bf5c777b2790da945fac92e001fc7b800a95c5c80c865b824ff90b32a38a4cfabf98bf1e0ed36e716614c10528d02138ea87d81fbb41c4c9eb44ddff5e1238e64326a7ebf4aa4a0bbbc8c4fb5092de3cd6e26e85f18445ba5bd5367154958a065c1f7a24b7040b59edc186cd01c13fcfd13c1d43a8fb41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010bddd826420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3dc37bae2db21856b7e7b5fc5edb555f984ef8b33947e7410043fde79fa265242217e1aa707843c1dc03de3f35a4326fdc456e85bb238218b3c5640e3ea4dae491cd08ee9771b29d33835b35bf5c777b2790da945fac92e001fc7b800a95c5c80c865b824ff90b32a38a4cfabf98bf1e0ed36e716614c10528d02138ea87d81fbb41c4c9eb44ddff5e1238e64326a7ebf4aa4a0bbbc8c4fb5092de3cd6e26e85f18445ba5bd5367154958a065c1f7a24b7040b59edc186cd01c13fcfd13c1d43a8fb41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010bddd826420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3dc37bae2db21856b7e7b5fc5edb555f984ef8b33947e7410043fde79fa265242217e1aa707843c1dc03de3f35a4326fdc456e85bb238218b3c5640e3ea4dae491cd08ee9771b29d33835b35bf5c777b2790da945fac92e001fc7b800a95c5c80c865b824ff90b32a38a4cfabf98bf1e0ed36e716614c10528d02138ea87d81fbb41c4c9eb44ddff5e1238e64326a7ebf4aa4a0bbbc8c4fb5092de3cd6e26e85f18445ba5bd5367154958a065c1f7a24b7040b59edc186cd01c13fcfd13c1d43a8fb41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000317f6b2493ced7f104cd026cacd71146ed4b098a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000317f6b2493ced7f104cd026cacd71146ed4b098a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  is: 341799649503654246451
  says: "and 342 ETH"
  for: [what, notes]
- id: named
  ref: "https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/archive/2021-04-26-DssSpell/DssSpell.sol#L33-L40"
  says: "Sky's executive spell of 26 April 2021 names this Safe the Continuous Operation Multisig and 0xe2c16c30 the Protocol Engineering Multisig"
  for: [project, whose, notes]
- id: payer-1
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 12337255
  to: 12337255
  min: 1
  has: "000000000000000000000000000000000000000000011349242670ce84800000"
  says: "Sky's vote minted 1,300,000 DAI to this Safe"
  for: [whose, notes]
- id: pe-mint
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000e2c16c308b843ed02b09156388cb240ced58c01c"]
  from: 12337255
  to: 12337255
  has: "000000000000000000000000000000000000000000006bff27c8303182c00000"
  says: "Sky's vote minted 510,000 DAI to the Protocol Engineering multisig"
  for: [whose, notes]
- id: payer-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e2c16c308b843ed02b09156388cb240ced58c01c", "0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 15035917
  to: 15035917
  has: "0000000000000000000000000000000000000000000000000000005d3dd70e9d"
  says: "the Protocol Engineering multisig paid 400,469 USDC"
  for: [whose, notes]
- id: payer-3
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e2c16c308b843ed02b09156388cb240ced58c01c", "0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 13018144
  to: 13018144
  has: "000000000000000000000000000000000000000000002a5a058fc295ed000000"
  says: "the Protocol Engineering multisig paid 200,000 DAI"
  for: [whose, notes]
- id: payer-4
  logs: "0x8e870d67f660d95d5be530380d0ec0bd388289e1"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e2c16c308b843ed02b09156388cb240ced58c01c", "0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 14713119
  to: 14713119
  has: "0000000000000000000000000000000000000000000054b6732f691ff625f3f1"
  says: "the Protocol Engineering multisig paid 400,044 USDP"
  for: [whose, notes]
- id: uni-dai
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e", "0x0000000000000000000000006c6bc977e13df9b0de53b251522280bb72383700"]
  from: 13134538
  to: 13134538
  has: "0000000000000000000000000000000000000000000069e10de76676d0800000"
  says: "the Safe paid 500,000 DAI to a Uniswap pool"
  for: [whose, notes]
- id: uni-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006c6bc977e13df9b0de53b251522280bb72383700", "0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 13134538
  to: 13134538
  has: "000000000000000000000000000000000000000000000000000000746a7f7bbb"
  says: "the pool paid 500,003 USDC for it"
  for: [whose, notes]
- id: cow-trades
  logs: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  topic: "0xa07a543ab8a018198e99ca0184c93fe9050a79400a0a723441f84de1d972cc17"
  topics: ["0x00000000000000000000000083e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"]
  from: 20177600
  to: 20177746
  count: 7
  says: "the Safe made seven CoW Swap trades"
  for: [whose, notes]
- id: removed-1
  logs: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  topic: "0xf8d49fc529812e9a7c5c50e69c20f0dccc0db8fa95c98bc58cc9a4f1c1299eaf"
  from: 19911610
  to: 19911628
  count: 2
  says: "two former owners were removed"
  for: [whose, notes]
- id: removed-2
  logs: "0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e"
  topic: "0xf8d49fc529812e9a7c5c50e69c20f0dccc0db8fa95c98bc58cc9a4f1c1299eaf"
  from: 20177823
  to: 20177938
  count: 4
  says: "four more former owners were removed"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d340-076a-741a-91db-e61f99e9db0d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners, threshold 3 of 5, 1.3.0 selectors, no module or guard, and the simulation hold; Sky's vote, the PE multisig payments and its own trades back operator."
  claims: "dc7c59f50f3a1591e68e30a907d60c696661615edcc0af688ed35dc4b9ff57db"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,150,478 USDC and 342 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 341.80 ETH + 2 priced tokens = $1,676,376
- No module and no guard at the block: there is no canceller, guardian or pause to remove, and no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.2M, ETH $526k; $1.7M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: Sky's executive vote of 26 April 2021 pays this Safe 1,300,000 DAI from the surplus buffer and names it the Continuous Operation Multisig of Protocol Engineering; the same vote names 0xe2c16c30 the Protocol Engineering Multisig, which paid in 200,000 DAI, 400,469 USDC and 400,044 USDP. Later flows are trades of this money: 500,000 DAI for 500,003 USDC in a Uniswap pool at block 13,134,538, and seven CoW Swap trades at blocks 20,177,600 to 20,177,746 that turned 1,000,000 DAI and 400,044 USDP into 250,006 USDC and 342 ETH. Six former owners were removed at blocks 19,911,610 to 20,177,938 and none paid in; no owner paid in. All of it is Sky's own budget and what its trades made of it, so it is the operator's (the census on #6753).
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: the project names this Safe as its own (#6610).
