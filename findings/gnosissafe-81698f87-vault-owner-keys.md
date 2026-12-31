---
id: gnosissafe-81698f87-vault-owner-keys
format: 2
title: "Five forged keys can take the money in Mellow's vaults"
status: confirmed
severity: MEDIUM
justification: "Five forged keys replace the vaults' code at once; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 76589253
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
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  fn: "getOwners()(address[])"
  is: ["0xea685f0af4a0bf5e7d6729b2c63edf574d3ee27f", "0x9777af8c6727d57f74f7d381ad47eb4a65f042ff", "0xfb864c1127ff77215d0a8e652bb632f526a4a89f", "0x59f8d74fe49d5ebeac069e3baf07eb4b614bd5a7", "0x185111c113d9b19ea4c424d3cd8628a1ee09be6a", "0x06c3992a6067bea8fb3af7f004edebc13656761f", "0x44a388bbd782ae1d7f4542aeb6c3569e2cfdf5a1", "0x0c61c2a0ddd48c499e2732fe9d91ce56c195dbc3"]
  says: "the eight owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xea685f0af4a0bf5e7d6729b2c63edf574d3ee27f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x9777af8c6727d57f74f7d381ad47eb4a65f042ff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xfb864c1127ff77215d0a8e652bb632f526a4a89f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x59f8d74fe49d5ebeac069e3baf07eb4b614bd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x185111c113d9b19ea4c424d3cd8628a1ee09be6a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x06c3992a6067bea8fb3af7f004edebc13656761f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x44a388bbd782ae1d7f4542aeb6c3569e2cfdf5a1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x0c61c2a0ddd48c499e2732fe9d91ce56c195dbc3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2-live
  nonce: "0x9777af8c6727d57f74f7d381ad47eb4a65f042ff"
  min: 28
  says: "this key has sent 28 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0xfb864c1127ff77215d0a8e652bb632f526a4a89f"
  min: 5
  says: "this key has sent 5 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x59f8d74fe49d5ebeac069e3baf07eb4b614bd5a7"
  min: 16
  says: "this key has sent 16 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x185111c113d9b19ea4c424d3cd8628a1ee09be6a"
  min: 24
  says: "this key has sent 24 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0x06c3992a6067bea8fb3af7f004edebc13656761f"
  min: 362
  says: "this key has sent 362 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0x44a388bbd782ae1d7f4542aeb6c3569e2cfdf5a1"
  min: 61
  says: "this key has sent 61 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  fn: "nonce()(uint256)"
  is: 24
  says: "the Safe has run 24 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-admin
  storage: "0x277c6a642564a91ff78b008022d65683cee5ccc5"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000094abdf2b59c6495071f32eb8fb4a0f4d2465a2f2"
  says: "the account that may change the code of the stRATEGY vault"
  for: [what, evidence-2, notes]
- id: vault-admin-owner
  call: "0x94abdf2b59c6495071f32eb8fb4a0f4d2465a2f2"
  fn: "owner()(address)"
  is: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  says: "this Safe owns it"
  for: [what, evidence-2, justification, notes]
- id: shares-name
  call: "0xcd3c0f51798d1daa92fb192e57844ae6cee8a6c7"
  fn: "name()(string)"
  is: "Mellow stRATEGY"
  says: "the vault's share token calls itself Mellow stRATEGY"
  for: [what, evidence-2]
- id: shares-of
  call: "0x277c6a642564a91ff78b008022d65683cee5ccc5"
  fn: "shareManager()(address)"
  is: "0xcd3c0f51798d1daa92fb192e57844ae6cee8a6c7"
  says: "the vault counts its depositors' shares there"
  for: [what, whose, evidence-2]
- id: shares
  call: "0xcd3c0f51798d1daa92fb192e57844ae6cee8a6c7"
  fn: "totalSupply()(uint256)"
  is: 83813406452892615193892
  says: "depositors hold 83,813 shares of that vault"
  for: [what, whose]
- id: part
  call: "0x277c6a642564a91ff78b008022d65683cee5ccc5"
  fn: "hasSubvault(address)(bool)"
  args: ["0x893aa69fbaa1ee81b536f0fbe3a3453e86290080"]
  is: true
  says: "this contract holds money for the stRATEGY vault"
  for: [what, evidence-3, notes]
- id: part-admin
  storage: "0x893aa69fbaa1ee81b536f0fbe3a3453e86290080"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d0a5294798b9d75062022535683afa06d13399af"
  says: "the account that may change its code"
  for: [what, evidence-2, evidence-3, notes]
- id: part-admin-owner
  call: "0xd0a5294798b9d75062022535683afa06d13399af"
  fn: "owner()(address)"
  is: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  says: "this Safe owns that one too"
  for: [what, evidence-2, evidence-3, justification, notes]
- id: part-holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x893aa69fbaa1ee81b536f0fbe3a3453e86290080"]
  is: 146750436722747721057648
  says: "it has 146,750 wstETH in Aave, against a debt in WETH"
  for: [whose, notes]
- id: part-holds-2
  call: "0xc035a7cf15375ce2706766804551791ad035e0c2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x893aa69fbaa1ee81b536f0fbe3a3453e86290080"]
  is: 7418285101542797708708
  says: "and 7,418 wstETH in Aave's Lido market, without debt"
  for: [whose, notes]
- id: taken-over
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  data: "0x6a761202000000000000000000000000d0a5294798b9d75062022535683afa06d13399af00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000893aa69fbaa1ee81b536f0fbe3a3453e86290080000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001454c71db3b0ea568c0082c5f49a24a95374dcdacc724b2f1452d105d9773be8ef24a89787152b8f0b485a28a9ce6b15edc9e782d791e6ea03907a22c7edae1731d1cde802b25f870d767f9d403b394a7ef53dcad8250004c4e26add41e52050f167575b6aed64570413892eda2e5784a6ed4cf79b86a3400b2a46513d03677a4aacc1b2b029ad4544e31a21de2f41832d2e7af5579a080d34cfb719ea5ab15fe60c7f731ca103012c1c8c62ed1046fd81da60f6ce63552715fce55cdaf953093f6cc361b41a91d812584b1087773872386453da1bc97c2630e335cd8a4a3e76d4100f3ea55a6cd9a0b1cb3a0a49d73e7a113e195f44328b7c6219b89b0cfacc36fc283bc1cbbcdc2f3ad906d2a5975924cb9d24808eeb21bdcdb7a4120db2d8a1baf18c2f033ddcbb6c90d55302518e351f05eaa6b44c9bfc29aa67fe9c6d256b3977ead3d1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, it gives a vault contract other code"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  data: "0x6a761202000000000000000000000000d0a5294798b9d75062022535683afa06d13399af00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000893aa69fbaa1ee81b536f0fbe3a3453e86290080000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001454c71db3b0ea568c0082c5f49a24a95374dcdacc724b2f1452d105d9773be8ef24a89787152b8f0b485a28a9ce6b15edc9e782d791e6ea03907a22c7edae1731d1cde802b25f870d767f9d403b394a7ef53dcad8250004c4e26add41e52050f167575b6aed64570413892eda2e5784a6ed4cf79b86a3400b2a46513d03677a4aacc1b2b029ad4544e31a21de2f41832d2e7af5579a080d34cfb719ea5ab15fe60c7f731ca103012c1c8c62ed1046fd81da60f6ce63552715fce55cdaf953093f6cc361b41a91d812584b1087773872386453da1bc97c2630e335cd8a4a3e76d4100f3ea55a6cd9a0b1cb3a0a49d73e7a113e195f44328b7c6219b89b0cfacc36fc283bc1cbbcdc2f3ad906d2a5975924cb9d24808eeb21bdcdb7a4120db2d8a1baf18c2f033ddcbb6c90d55302518e351f05eaa6b44c9bfc29aa67fe9c6d256b3977ead3d1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  data: "0x6a761202000000000000000000000000d0a5294798b9d75062022535683afa06d13399af00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000893aa69fbaa1ee81b536f0fbe3a3453e86290080000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001454c71db3b0ea568c0082c5f49a24a95374dcdacc724b2f1452d105d9773be8ef24a89787152b8f0b485a28a9ce6b15edc9e782d791e6ea03907a22c7edae1731d1cde802b25f870d767f9d403b394a7ef53dcad8250004c4e26add41e52050f167575b6aed64570413892eda2e5784a6ed4cf79b86a3400b2a46513d03677a4aacc1b2b029ad4544e31a21de2f41832d2e7af5579a080d34cfb719ea5ab15fe60c7f731ca103012c1c8c62ed1046fd81da60f6ce63552715fce55cdaf953093f6cc361b41a91d812584b1087773872386453da1bc97c2630e335cd8a4a3e76d4100f3ea55a6cd9a0b1cb3a0a49d73e7a113e195f44328b7c6219b89b0cfacc36fc283bc1cbbcdc2f3ad906d2a5975924cb9d24808eeb21bdcdb7a4120db2d8a1baf18c2f033ddcbb6c90d55302518e351f05eaa6b44c9bfc29aa67fe9c6d256b3977ead3d1c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e3a9e046caa1e6644fd0393419f01d1cc1c29d14/vault-owners/run-mellow.txt"
  says: "the run on a fork: five test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e3a9e046caa1e6644fd0393419f01d1cc1c29d14/vault-owners/ProxyOwner.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ea685f0af4a0bf5e7d6729b2c63edf574d3ee27f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ea685f0af4a0bf5e7d6729b2c63edf574d3ee27f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-8 plain-key Safe, no module or guard, owns the proxy admins directly; upgrade runs at once, refused with real owners or one short; swap-run ok; MEDIUM fits."
  claims: "2cd75b1a71e336b575caa166643bc25174ee3bfc8b2e26498ba5eb3112c2c7a6"
related: []
---

## What happens

This Safe can replace the code of Mellow's vaults, among them stRATEGY and the vaults behind Lido Earn. It obeys five of its eight ECDSA keys. A quantum attacker who derives them installs code of their own, with no wait, and takes about $76 million of depositors' money.

## Evidence

- [This Safe](https://etherscan.io/address/0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0#readProxyContract) needs five of its eight owners, all ECDSA keys.
- This Safe owns the accounts that may change the code of [the stRATEGY vault](https://etherscan.io/address/0x277c6a642564a91ff78b008022d65683cee5ccc5#readProxyContract) and of the contracts that hold its money.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/e3a9e046caa1e6644fd0393419f01d1cc1c29d14/vault-owners/run-mellow.txt), five test keys give 19 of these contracts new code and take about $76 million at once.

## Reviewer notes

### Mechanism

Each vault and each contract that holds its money is a proxy with an upgrade admin of its own. This Safe owns those admins directly, with no timelock between. The forged owners give each proxy new code that sends its tokens out. Several of them borrow in Aave or Spark; from those the run takes only what Aave and Spark let go while the debt stands.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, at the prices of Aave's oracle at the block: 27,025 wstETH (most of it in Aave and Spark), 4,411 rsETH, 9.4 million sUSDe, 3.5 million USDe, 1,074 ETH and small amounts of others. An attacker who repays the debts first could take more; the run doesn't try.
- The 19 contracts are those with the largest holdings among the proxies whose admin this Safe owns, found in an index of ownership events. Their vaults: stRATEGY, Lido Earn ETH, two vaults behind Lido Earn USD, and older ones.
- What the vaults hold of each other's shares isn't counted.
- Not looked at: what the vaults' own role holders can do.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
