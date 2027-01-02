---
id: gnosissafe-fa771871-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can mint the stablecoin FDUSD without limit"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys give any order, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  name: "GnosisSafe"
  project: first-digital
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 740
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
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "getOwners()(address[])"
  is: ["0x418dfc379bd6c0964d7b47f0c14fce71084811a6", "0xe1bb6d44e9e9ba5f59deaa89af0970020a9a9722", "0xd92b6fb17777a6e1bb7709250aa4e60472c77e7d", "0x82a5aad82f309d476565ef20e9768fddd7c37231", "0x1cd3586bac47e31c070fa5cdf54def0d1519daa9", "0x80eef36e9963b92373da348ce1543357cbaaac62"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x418dfc379bd6c0964d7b47f0c14fce71084811a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe1bb6d44e9e9ba5f59deaa89af0970020a9a9722"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd92b6fb17777a6e1bb7709250aa4e60472c77e7d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x82a5aad82f309d476565ef20e9768fddd7c37231"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1cd3586bac47e31c070fa5cdf54def0d1519daa9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x80eef36e9963b92373da348ce1543357cbaaac62"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-sent
  nonce: "0x418dfc379bd6c0964d7b47f0c14fce71084811a6"
  is: 6
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-3-sent
  nonce: "0xd92b6fb17777a6e1bb7709250aa4e60472c77e7d"
  is: 4
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-4-sent
  nonce: "0x82a5aad82f309d476565ef20e9768fddd7c37231"
  is: 642
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-5-sent
  nonce: "0x1cd3586bac47e31c070fa5cdf54def0d1519daa9"
  is: 1434
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-6-sent
  nonce: "0x80eef36e9963b92373da348ce1543357cbaaac62"
  is: 179
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: version
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "nonce()(uint256)"
  is: 2244
  says: "the Safe has run 2,244 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"]
  is: 480380652033096888
  says: "the Safe holds 0.48 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000006aaa7a869673cb80000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104739940bf8fd420980e73e36ca125be8b9f4a38f9b94ce3c3239148c70628af5177e28a1646f8048a09270cecad505a01e95f7bba961d99e8b7c9bb07f5b095c21cff3f8c2547712063ea2bf6ad255571de6708e55bfa6bd5381700a292b5d4fdbc22dd8273fbaf61ffb9f875770797a533aac327bf2f7e66f452a817a68568d72e1ce127aab4e633e759c6cf59e7f6b287f3642ff6c9cbdc515dec81d191adef1f7e20e665c27c8a62bfea8d1deda43d4eaa4bfa057f37b456899fe35ff3f52a8e5f1c4267fc5e5549c4791cf06d50b93a721595ae544eb620cb6773fd6169a510a4ae18eedf9174e69c982e6dc90f7d9a8f12cfd2beb1472fe6b06af991773e5f86871c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000006aaa7a869673cb80000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104739940bf8fd420980e73e36ca125be8b9f4a38f9b94ce3c3239148c70628af5177e28a1646f8048a09270cecad505a01e95f7bba961d99e8b7c9bb07f5b095c21cff3f8c2547712063ea2bf6ad255571de6708e55bfa6bd5381700a292b5d4fdbc22dd8273fbaf61ffb9f875770797a533aac327bf2f7e66f452a817a68568d72e1ce127aab4e633e759c6cf59e7f6b287f3642ff6c9cbdc515dec81d191adef1f7e20e665c27c8a62bfea8d1deda43d4eaa4bfa057f37b456899fe35ff3f52a8e5f1c4267fc5e5549c4791cf06d50b93a721595ae544eb620cb6773fd6169a510a4ae18eedf9174e69c982e6dc90f7d9a8f12cfd2beb1472fe6b06af991773e5f86871c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000006aaa7a869673cb80000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104739940bf8fd420980e73e36ca125be8b9f4a38f9b94ce3c3239148c70628af5177e28a1646f8048a09270cecad505a01e95f7bba961d99e8b7c9bb07f5b095c21cff3f8c2547712063ea2bf6ad255571de6708e55bfa6bd5381700a292b5d4fdbc22dd8273fbaf61ffb9f875770797a533aac327bf2f7e66f452a817a68568d72e1ce127aab4e633e759c6cf59e7f6b287f3642ff6c9cbdc515dec81d191adef1f7e20e665c27c8a62bfea8d1deda43d4eaa4bfa057f37b456899fe35ff3f52a8e5f1c4267fc5e5549c4791cf06d50b93a721595ae544eb620cb6773fd6169a510a4ae18eedf9174e69c982e6dc90f7d9a8f12cfd2beb1472fe6b06af991773e5f86871c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000418dfc379bd6c0964d7b47f0c14fce71084811a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000418dfc379bd6c0964d7b47f0c14fce71084811a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: token-owner
  call: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  fn: "owner()(address)"
  is: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  says: "the Safe owns FDUSD"
  for: [what, evidence-2, project, justification, notes]
- id: token-name
  call: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  fn: "name()(string)"
  is: "First Digital USD"
  says: "the token is First Digital's"
  for: [what, project]
- id: token-code
  storage: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000007378124a4977a16ecd0fba4631ad0feb7a1926b9"
  says: "the code FDUSD runs, whose source is cited"
  for: [evidence-2, notes]
- id: may-mint
  source: "0x7378124a4977a16ecd0fba4631ad0feb7a1926b9"
  file: "src/StablecoinV2.sol"
  line: 74
  has: "function mint(address to, uint256 amount) external onlyOwner notFrozen(to)"
  says: "the owner, and nobody else, may mint any amount"
  for: [what, evidence-2, notes]
- id: mint
  call: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the Safe can mint 10 billion FDUSD in one call"
  for: [what, evidence-3, justification, notes]
- id: mint-stranger
  call: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  data: "0x40c10f1900000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000204fce5e3e25026110000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: token-code-admin
  storage: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000bb812b978e41929e86ad9ea8c1025710fee85957"
  says: "this contract may replace the code of FDUSD"
  for: [evidence-3, notes]
- id: token-code-owner
  call: "0xbb812b978e41929e86ad9ea8c1025710fee85957"
  fn: "owner()(address)"
  is: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  says: "and the Safe owns that contract"
  for: [evidence-3, notes]
- id: supply
  call: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  fn: "totalSupply()(uint256)"
  is: 187442599180000000000000000
  says: "how many FDUSD there are"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c39599b59f80282f3c6f8a38dd689b0c9ccd0af9/token-controllers/code/run.txt"
  says: "the run on a fork: four keys mint 10 billion FDUSD; one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c39599b59f80282f3c6f8a38dd689b0c9ccd0af9/token-controllers/code/README.md"
  says: "the supply, its price at the block's time, and the path"
  for: [notes]
- id: eth-back
  tx: "0x7b98491158f5d8e5bd5bb25879fef9ecfc49a30e9fc04c29ac4dcf037bc860a3"
  to: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  ok: true
  says: "the largest part of the ETH, sent here by an address that forwarded FDUSD to the Safe"
  for: [notes, whose]
- id: eth-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c39599b59f80282f3c6f8a38dd689b0c9ccd0af9/token-controllers/code/fdusd-eth.tsv"
  says: "the fourteen addresses that sent the ETH, and the one account that had paid it to them for gas"
  for: [notes, whose]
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
- study: top-callers-classification
  who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "3fd04f019b7778a2126d04a27858f78fa0c7b4fd3fb1a9d8e1a4c3527d66e8b3"
related: []
---

## What happens

This Safe owns FDUSD, the stablecoin of First Digital, and obeys four of its six owners, all ECDSA keys. A quantum attacker who derives four can at once mint any amount of it and send it on. With the same keys he can pause the token or freeze any holder's FDUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66#readProxyContract) needs four of its six owners, none with code. [FDUSD](https://etherscan.io/address/0x7378124a4977a16ecd0fba4631ad0feb7a1926b9#code) lets only its owner mint, and [that is the Safe](https://etherscan.io/address/0xc5f0f7b66764f6ec8c8dff7ba683102295e16409#readProxyContract).
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c39599b59f80282f3c6f8a38dd689b0c9ccd0af9/token-controllers/code/run.txt), four test keys in the owners' places mint 10 billion FDUSD, and the attacker sends them on. With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- **The FDUSD it can mint are not held and not counted.** Holders could lose up to the supply on Ethereum, 187,442,599 FDUSD, $186.8M at DefiLlama's price for the block's time, $0.99654. That is a ceiling and not what an attacker gets.
- `value.usd` is the 0.48 ETH the Safe holds. All of it came from fourteen addresses that had forwarded FDUSD here. One account, 0xede43ef1, had paid each of them that ETH for gas, and they sent the rest here (eth-list). So it is the operator's.
- The Safe also owns the contract that may replace FDUSD's code (token-code-owner). That way was run too; minting needs no new code.
- No timelock and no second account on the path, and the Safe has no module and no guard.
- Five of the six owners have sent transactions, so their public keys are known. Four are enough.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2027-01-02: rewritten at block 26,740,000 for what the Safe runs, FDUSD (#7194). Before, the card named no token. `whose` from `users` to `operator`: who paid the ETH was traced.
