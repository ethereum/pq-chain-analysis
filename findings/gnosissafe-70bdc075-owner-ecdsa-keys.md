---
id: gnosissafe-70bdc075-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70bdc075d5955f57fb026ba462e632a4f99a0059#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9943103
  whose: mixed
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
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getOwners()(address[])"
  is: ["0x0149fd02e80f48d9778c1085002e7b3a3b01519e", "0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b", "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d", "0x88a791d98aef9aa5952f4fa06823a8034682fec6", "0xbf9227db70d8693ce655d4be97d25385c014afbf", "0xd6c990f5f4f1d775bbb2bf1978b994d0411bcb1e", "0x86785c273db926a263f2f95bff0417031d5a8a66"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0149fd02e80f48d9778c1085002e7b3a3b01519e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x88a791d98aef9aa5952f4fa06823a8034682fec6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbf9227db70d8693ce655d4be97d25385c014afbf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xd6c990f5f4f1d775bbb2bf1978b994d0411bcb1e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x86785c273db926a263f2f95bff0417031d5a8a66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x70bdc075d5955f57fb026ba462e632a4f99a0059"]
  is: 9945679838831
  says: "the Safe holds 9,945,680 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000090ba8b6be6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c369922c5cc5b86e9e46a3f51b6ed6b25d238e8adcac005df823b60ade90c0a44c0debbfe59aacaeba6642570e8b32bff79622862e74502024b13da98aea55f5731c6bc3f1d2e5f841d88b1279a02ce89d668dd911317c75e3042286317a719ea8d17574be5ba744dc4ef0d6eba3433c58661f36a3b133f1626541ecf5054b1f84f61b19b2bc0cc74b7d576cff4b2ecb99aea5695bf6ce41f611d87dfb8f55d0b4334073981a9c0685d895dd949de3e04c6cceca7d11ab30d02af648d1a29bb13010171b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x70bdc075d5955f57fb026ba462e632a4f99a0059":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000090ba8b6be6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c369922c5cc5b86e9e46a3f51b6ed6b25d238e8adcac005df823b60ade90c0a44c0debbfe59aacaeba6642570e8b32bff79622862e74502024b13da98aea55f5731c6bc3f1d2e5f841d88b1279a02ce89d668dd911317c75e3042286317a719ea8d17574be5ba744dc4ef0d6eba3433c58661f36a3b133f1626541ecf5054b1f84f61b19b2bc0cc74b7d576cff4b2ecb99aea5695bf6ce41f611d87dfb8f55d0b4334073981a9c0685d895dd949de3e04c6cceca7d11ab30d02af648d1a29bb13010171b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000090ba8b6be6f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c369922c5cc5b86e9e46a3f51b6ed6b25d238e8adcac005df823b60ade90c0a44c0debbfe59aacaeba6642570e8b32bff79622862e74502024b13da98aea55f5731c6bc3f1d2e5f841d88b1279a02ce89d668dd911317c75e3042286317a719ea8d17574be5ba744dc4ef0d6eba3433c58661f36a3b133f1626541ecf5054b1f84f61b19b2bc0cc74b7d576cff4b2ecb99aea5695bf6ce41f611d87dfb8f55d0b4334073981a9c0685d895dd949de3e04c6cceca7d11ab30d02af648d1a29bb13010171b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x70bdc075d5955f57fb026ba462e632a4f99a0059":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000149fd02e80f48d9778c1085002e7b3a3b01519e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000149fd02e80f48d9778c1085002e7b3a3b01519e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out"
  for: [notes]
- id: whose-hop
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/70bdc075.txt"
  says: "Safe 0x395426ce's USDC, minted to it or to Safe 0x7a2fd912, followed into this Safe: 48.1% / 38.5% / 48.1%"
  for: [whose, notes]
- id: whose-reading
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/holdings.txt"
  says: "what it holds today by source: 0xcd531ae9 50.6%, Safe 0x395426ce 48.1% proportionally"
  for: [whose, notes]
- id: pay-p
  tx: "0xf3b3904da57855cb89bc76415ae4124c9f6d2aec32b7f4e260e25bf9132694a0"
  to: "0x395426ce9081ae5cea3f9fba3078b00f16e7ae21"
  ok: true
  says: "Safe 0x395426ce runs its payment of 5,768,976 USDC to this Safe, block 23,267,385"
  for: [whose, notes]
- id: mint-p
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000395426ce9081ae5cea3f9fba3078b00f16e7ae21"]
  from: 23121741
  to: 23121741
  count: 2
  has: "000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "the USDC contract mints 1,000,000 and 93,594 USDC straight to Safe 0x395426ce, block 23,121,741"
  for: [whose, notes]
- id: mint-q
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000007a2fd91288c36af8b4d5bd52a5bcc93b725ee2cc"]
  from: 23224502
  to: 23224502
  count: 1
  has: "0000000000000000000000000000000000000000000000000000006dcd5f2540"
  says: "the USDC contract mints 471,597 USDC straight to Safe 0x7a2fd912, block 23,224,502"
  for: [whose, notes]
- id: pay-q
  tx: "0xdd11fb13ea010736a183cca25db4f6a2e1ef5a2ba6086352ae62f57e38a59a91"
  to: "0x7a2fd91288c36af8b4d5bd52a5bcc93b725ee2cc"
  ok: true
  says: "Safe 0x7a2fd912 runs its payment of those 471,597 USDC on to Safe 0x395426ce, block 23,233,575"
  for: [whose, notes]
- id: owners-p
  call: "0x395426ce9081ae5cea3f9fba3078b00f16e7ae21"
  fn: "getOwners()(address[])"
  at: 23267385
  is: ["0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b", "0x23e773eef44963788328a6015482687b6d1f7596", "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d", "0x88a791d98aef9aa5952f4fa06823a8034682fec6", "0xbf9227db70d8693ce655d4be97d25385c014afbf", "0x17156a9d8388a3b158d57b29912380336324947c"]
  says: "Safe 0x395426ce's six owners at its payment, four of them owners here"
  for: [whose, notes]
- id: threshold-p
  call: "0x395426ce9081ae5cea3f9fba3078b00f16e7ae21"
  fn: "getThreshold()(uint256)"
  at: 23267385
  is: 2
  says: "two of them act for Safe 0x395426ce"
  for: [whose, notes]
- id: owners-a
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getOwners()(address[])"
  at: 23267385
  is: ["0x0149fd02e80f48d9778c1085002e7b3a3b01519e", "0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b", "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d", "0x88a791d98aef9aa5952f4fa06823a8034682fec6", "0xbf9227db70d8693ce655d4be97d25385c014afbf", "0xd6c990f5f4f1d775bbb2bf1978b994d0411bcb1e", "0x87300be9b8909fb62597d2e7f7b9b1d1f5e743df"]
  says: "this Safe's seven owners at that payment"
  for: [whose, notes]
- id: threshold-a
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getThreshold()(uint256)"
  at: 23267385
  is: 3
  says: "three of them act for this Safe then"
  for: [whose, notes]
- id: owners-a-q
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getOwners()(address[])"
  at: 23233575
  is: ["0x0149fd02e80f48d9778c1085002e7b3a3b01519e", "0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b", "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d", "0x88a791d98aef9aa5952f4fa06823a8034682fec6", "0xbf9227db70d8693ce655d4be97d25385c014afbf", "0xd6c990f5f4f1d775bbb2bf1978b994d0411bcb1e", "0x87300be9b8909fb62597d2e7f7b9b1d1f5e743df"]
  says: "this Safe's seven owners at Safe 0x7a2fd912's payment"
  for: [whose, notes]
- id: threshold-a-q
  call: "0x70bdc075d5955f57fb026ba462e632a4f99a0059"
  fn: "getThreshold()(uint256)"
  at: 23233575
  is: 3
  says: "three of them act for this Safe then"
  for: [whose, notes]
- id: owners-q
  call: "0x7a2fd91288c36af8b4d5bd52a5bcc93b725ee2cc"
  fn: "getOwners()(address[])"
  at: 23233575
  is: ["0xf694b9bad559cf1d2b3419abf454b1f16b91db5d", "0x23e773eef44963788328a6015482687b6d1f7596", "0x96e3ba41b97fd9a7ec59640cd72d9b985b01ef8b", "0x88a791d98aef9aa5952f4fa06823a8034682fec6", "0x0149fd02e80f48d9778c1085002e7b3a3b01519e"]
  says: "Safe 0x7a2fd912's five owners at its payment, four of them owners here"
  for: [whose, notes]
- id: threshold-q
  call: "0x7a2fd91288c36af8b4d5bd52a5bcc93b725ee2cc"
  fn: "getThreshold()(uint256)"
  at: 23233575
  is: 2
  says: "two of them act for Safe 0x7a2fd912"
  for: [whose, notes]
- id: untied-nonce
  nonce: "0xcd531ae9efcce479654c4926dec5f6209531ca7b"
  is: 382735
  says: "0xcd531ae9 has sent 382,735 transactions: a paying service, not an owner's account"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check ok (7 owners no code, 3-of-7, taken/refused/one-short, swap-run); whose mixed: the whose-7292 records give the owners' side 48.1/38.5/48.1% via same-operator Safes, 0xcd531ae9 50.6% untied"
  claims: "002ef10436177ebab579de7d9444987f9db7ef62a9d42d37ca20d42272de1e0e"
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 9,945,680 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x70bdc075d5955f57fb026ba462e632a4f99a0059#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x70bdc075d5955f57fb026ba462e632a4f99a0059) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x70bdc075d5955f57fb026ba462e632a4f99a0059: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $9,943,103
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $9.9M; $9.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money (who-paid, whose-hop, whose-reading): no owner paid in. Safe 0x395426ce paid 5,768,976 USDC at block 23,267,385 (pay-p); it then shared four owners with this Safe, enough to act on both (owners-p, threshold-p, owners-a, threshold-a). Under both accountings that USDC was minted by Circle straight to it (mint-p) or to Safe 0x7a2fd912, which also shares four owners and paid it on (mint-q, pay-q, owners-q, threshold-q, owners-a-q, threshold-a-q). By the census's ruling, minted USDC is the owners' money as far as it passes, and nothing names either Safe an exchange, OTC desk or custodian. Of the 9,945,680 USDC held, the owners' side is 48.1% proportional, 38.5% newest first and 48.1% owners' withdrawals first. The rest came from 0xcd531ae9, a paying service (untied-nonce), and 1.2% from USDC minted straight to this Safe, which the ruling would add to the owners' side: `mixed`.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: confirmed; `whose` is `mixed`: USDC minted to two Safes of the same operator, followed hop by hop (#7292).
