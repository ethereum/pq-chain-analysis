---
id: gnosissafel2-a08a0dc4-vault-owner-keys
format: 2
title: "Three forged keys can take what Nest's LiquidStone vault holds"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take what the vault holds after two days; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa08a0dc480bd60d1d56c8eec6c722125eafea982#code
  proxy_of: "0xfb1bffc9d739b8d520daf37df666da4c687191ea"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 904160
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
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3-live
  nonce: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  min: 41
  says: "this key has sent 41 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  min: 13
  says: "this key has sent 13 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "nonce()(uint256)"
  is: 410
  says: "the Safe has run 410 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  slot: "0x0"
  is: "0x000000000000000000000000fb1bffc9d739b8d520daf37df666da4c687191ea"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-name
  call: "0x119dd7daff816f29d7ee47596ae5e4bdc4299165"
  fn: "name()(string)"
  is: "Nest BlackOpal LiquidStone II Vault"
  says: "the vault's own name"
  for: [what]
- id: vault-roles
  call: "0x119dd7daff816f29d7ee47596ae5e4bdc4299165"
  fn: "authority()(address)"
  is: "0x4e9be1e46366e0f255ca7578467e3e0bbe7514de"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: roles-owner
  call: "0x4e9be1e46366e0f255ca7578467e3e0bbe7514de"
  fn: "owner()(address)"
  is: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  says: "the timelock owns the role list"
  for: [what, evidence-2, notes]
- id: timelock-wait
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "an order waits 48 hours in the timelock"
  for: [what, evidence-2, justification, notes]
- id: timelock-order
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-run
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "this Safe may run changes in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-cancel
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "this Safe may cancel changes in the timelock"
  for: [what, evidence-2, notes]
- id: second-canceller
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xa042a627a75a3d1c5baf13500dc5cb00bd59eff4"]
  is: true
  says: "a second Safe may cancel changes too"
  for: [what, notes]
- id: second-need
  call: "0xa042a627a75a3d1c5baf13500dc5cb00bd59eff4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it acts on two approvals"
  for: [what, notes]
- id: second-1
  code: "0xcf52952eab895abc2576df732a5a71b128734c8d"
  is: empty
  says: "an owner of the second Safe without code: a plain ECDSA key"
  for: [what, notes]
- id: second-2
  code: "0x89289931348c050c7030fce5e798c5cfbe725e14"
  is: empty
  says: "an owner of the second Safe without code: a plain ECDSA key"
  for: [what, notes]
- id: second-3
  code: "0x62a0abb7fa5498f2fbaaca7d0bc52f8836204e8b"
  is: empty
  says: "an owner of the second Safe without code: a plain ECDSA key"
  for: [what, notes]
- id: held
  call: "0xe594bb8368c553698e2a781914ab1fba10315008"
  fn: "balanceOf(address)(uint256)"
  args: ["0x119dd7daff816f29d7ee47596ae5e4bdc4299165"]
  is: 33891546699931292663329561
  says: "the vault holds 33,891,547 OALS2T, a token named Opal Access - LiquidStone 2"
  for: [what, whose, evidence-3, notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x119dd7daff816f29d7ee47596ae5e4bdc4299165"]
  is: 790667097960
  says: "and 790,667 USDC"
  for: [what, whose, evidence-3, notes]
- id: shares
  call: "0x119dd7daff816f29d7ee47596ae5e4bdc4299165"
  fn: "totalSupply()(uint256)"
  is: 30680597746029
  says: "holders have 30,680,598 shares of the vault"
  for: [whose, notes]
- id: timelock-2
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "the Safe also orders changes in the timelock of more Nest vaults"
  for: [evidence-3, notes]
- id: timelock-2-wait
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the same wait there"
  for: [notes]
- id: run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/acf25abbc968010bbda443cc7d02cda0d2526fae/vault-owners/run-boring-nest-2.txt"
  says: "the run on three more vaults"
  for: [evidence-3, notes]
- id: taken-over
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  data: "0x6a76120200000000000000000000000034e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c0620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a0000000000000000000000004e9be1e46366e0f255ca7578467e3e0bbe7514de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000119dd7daff816f29d7ee47596ae5e4bdc4299165f6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33ceb84bb12f4a6c6fdd59e8dc48ad259317e6baa9229fbecb509fdf7e6f20796114a62f65cd8590581b9f888d0c0a667c93c9d7e79b218f868968c39a29f54591c6a98ddcaf2a56d6707395100e20d20183432201b83dfa67bd940c8bd2e629ec158d5dee1ab38b9f7ed1df8550800af5a8b3e5b7a46e8a4a7fd77f7fc9519efd21bfa8ac277f6ff704eae802c19fd40b3e96c718969d5156020da146b0323ccee3203af634517bae2e3413fc42bebb1889c8b78f5a5fd68187a08c97037f20694051b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa08a0dc480bd60d1d56c8eec6c722125eafea982":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it orders the vault opened to anyone"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  data: "0x6a76120200000000000000000000000034e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c0620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a0000000000000000000000004e9be1e46366e0f255ca7578467e3e0bbe7514de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000119dd7daff816f29d7ee47596ae5e4bdc4299165f6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33ceb84bb12f4a6c6fdd59e8dc48ad259317e6baa9229fbecb509fdf7e6f20796114a62f65cd8590581b9f888d0c0a667c93c9d7e79b218f868968c39a29f54591c6a98ddcaf2a56d6707395100e20d20183432201b83dfa67bd940c8bd2e629ec158d5dee1ab38b9f7ed1df8550800af5a8b3e5b7a46e8a4a7fd77f7fc9519efd21bfa8ac277f6ff704eae802c19fd40b3e96c718969d5156020da146b0323ccee3203af634517bae2e3413fc42bebb1889c8b78f5a5fd68187a08c97037f20694051b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  data: "0x6a76120200000000000000000000000034e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c0620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a0000000000000000000000004e9be1e46366e0f255ca7578467e3e0bbe7514de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000119dd7daff816f29d7ee47596ae5e4bdc4299165f6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33ceb84bb12f4a6c6fdd59e8dc48ad259317e6baa9229fbecb509fdf7e6f20796114a62f65cd8590581b9f888d0c0a667c93c9d7e79b218f868968c39a29f54591c6a98ddcaf2a56d6707395100e20d20183432201b83dfa67bd940c8bd2e629ec158d5dee1ab38b9f7ed1df8550800af5a8b3e5b7a46e8a4a7fd77f7fc9519efd21bfa8ac277f6ff704eae802c19fd40b3e96c718969d5156020da146b0323ccee3203af634517bae2e3413fc42bebb1889c8b78f5a5fd68187a08c97037f20694051b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa08a0dc480bd60d1d56c8eec6c722125eafea982":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/acf25abbc968010bbda443cc7d02cda0d2526fae/vault-owners/run-boring-nest.txt"
  says: "the run on a fork: three test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/acf25abbc968010bbda443cc7d02cda0d2526fae/vault-owners/BoringOwners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e57f85ddf8923ebf787d09e4d20968d266731199000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e57f85ddf8923ebf787d09e4d20968d266731199000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: timelock-admin
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x442fc59547ec00018a395c7416ed12d88a9082e6"]
  is: true
  says: "another timelock is the admin of this one"
  for: [notes]
- id: timelock-admin-wait
  call: "0x442fc59547ec00018a395c7416ed12d88a9082e6"
  fn: "getMinDelay()(uint256)"
  is: 1209600
  says: "it waits 14 days, in seconds"
  for: [notes]
- id: timelock-admin-order
  call: "0x442fc59547ec00018a395c7416ed12d88a9082e6"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x65c595ee5df3c91deb44343a7ebd99dc857c9482"]
  is: true
  says: "another Safe orders there"
  for: [notes]
- id: timelock-admin-need
  call: "0x65c595ee5df3c91deb44343a7ebd99dc857c9482"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe acts on three approvals"
  for: [notes]
- id: owner-1-live
  nonce: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: 0
  says: "this key has sent 0 transactions"
  for: [notes]
- id: owner-2-live
  nonce: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: 0
  says: "this key has sent 0 transactions"
  for: [notes]
- id: owner-5-live
  nonce: "0x635123a42549896177612eaa6f8218f752b03783"
  is: 0
  says: "this key has sent 0 transactions"
  for: [notes]
- id: owner-6-live
  nonce: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: 0
  says: "this key has sent 0 transactions"
  for: [notes]
- id: owner-1-seen
  tx: "0x32bb82fffd370c31dbd83dbd608285cf753bdcb51bb18f07ad7c9e5b830bff6c"
  to: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [notes]
- id: owner-5-seen
  tx: "0x8c6682a1b422cc31ccbe2a129125d2cb5be441d452500f6f3c431377dba38255"
  to: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [notes]
- id: owner-6-seen
  tx: "0x4e070fa177b7a2febea15b887129f9b88a9f04f7b0e8fc6905219f176921a250"
  to: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [notes]
- id: timelock-admin-owners
  call: "0x65c595ee5df3c91deb44343a7ebd99dc857c9482"
  fn: "getOwners()(address[])"
  is: ["0x6ea2a40a95f9f059e816c69c5644f9f15407df6d", "0x1c3dcb2304faf7442d0edd5d3aca8a8397a275f5", "0x63f1efdbefdb03d0ca80fdae9b744ec998eb377f", "0xc2318a9b81e51ce1848e87f40921a9b641e376d6", "0x797e471be2afc083cdb84e0040de3a0d23711853", "0xb6d5b00b79c5daa1f01d104b26120d6ff289ba64", "0xcd75216a03fea4b8438f4047055a967ee425b76f"]
  says: "and it has seven owners"
  for: [notes]
- id: other-stays
  call: "0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062"
  data: "0xd547741ffd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783000000000000000000000000a042a627a75a3d1c5baf13500dc5cb00bd59eff4"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  reverts: true
  says: "this Safe can't take the right to cancel from that account"
  for: [notes]
- id: owners-replaced
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/34f9a3952ff39c0edb694968c5234769f20ce993/multisig-power/fork/replaced-owners.txt"
  says: "on a fork, as many forged keys as the Safe needs replace all its owners in one block; the old owners' next order is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: 3-of-6 plain-key Safe, no module, no guard; it orders, runs and cancels in the 48h timelock that owns the vault's roles; a second 2-of-3 Safe also cancels (plain keys, nonce 0)."
  claims: "b9824cc204b2b5bb294e349144c29fd2a3ac7e09ceda611b0c157e4b3cac0e6a"
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: the 3-of-6 plain-key Safe orders and runs in the 48-hour timelock, the 14-day admin timelock takes orders from the 3-of-7 Safe, and the run shows 33.9M OALS2T and about $0.8M USDC leaving."
  claims: "7d5a999b26931ca7a8275fd8463807691272d8202e9e686db33cf735cf954e3e"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Singleton 0xfb1bffc9 is Safe L2 1.3.0, asks legacy isValidSignature(bytes,bytes) (0x20c13b0b; no 0x1626ba7e); all 12 code checks read it. Value $904,160 matches the node at the block; MEDIUM holds."
  claims: "cf7d9c19a855b8f770489b261c973b432bafed6a85eb1fc44abd5e7e77609f50"
- who: "skylenet:T-01a2d084-3c82-74be-8746-3da7378b690f, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The second run's timelock 0x8faacdc6 waits 48h and only this Safe cancels there; its admin 0x8a8f1c32 is a 7-day timelock, too slow, and the pinned run replaces this Safe's six owners in one block with three keys."
  claims: "7433d48ce31b68d01ae3bf04bb725cc9785cd126f4e41528cc8188c10b627f8e"
related: [safe-65c595ee-admin-owner-keys]
---

## What happens

This Safe runs the timelock behind Nest's BlackOpal LiquidStone II vault. It obeys three of its six ECDSA keys. A quantum attacker who derives them has the vault send its tokens away after 48 hours. A second Safe can cancel in time, if its owners notice.

## Evidence

- [This Safe](https://etherscan.io/address/0xa08a0dc480bd60d1d56c8eec6c722125eafea982#readProxyContract) needs three of its six owners, all ECDSA keys.
- [The timelock](https://etherscan.io/address/0x34e8bb9e0fa50d63bfca1d8e83ddba0d9fd5c062#readContract) that owns the vault's role list takes its orders from this Safe and waits 48 hours.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/acf25abbc968010bbda443cc7d02cda0d2526fae/vault-owners/run-boring-nest.txt), three test keys take 33.9 million OALS2T tokens and about $0.8 million in USDC. [Three more vaults](https://github.com/ethereum/pq-chain-analysis/blob/acf25abbc968010bbda443cc7d02cda0d2526fae/vault-owners/run-boring-nest-2.txt) lose their tokens too.

## Reviewer notes

### Mechanism

The vault sends any call its role list allows. The forged owners order the timelock to open the vault's manage function to everyone, wait, and run the order. Then any account has the vault transfer its tokens..

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xfb1bffc9d739b8d520daf37df666da4c687191ea
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa08a0dc480bd60d1d56c8eec6c722125eafea982: verified, name GnosisSafeProxy
- Sourcify for 0xfb1bffc9d739b8d520daf37df666da4c687191ea: verified, name GnosisSafeL2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` counts only the USDC and USDT the runs took from five vaults. OALS2T has no price on chain; the vault counts 30.7 million shares against it, so it stands for about $30 million if a share is worth a dollar. Its issuer may be able to block transfers; that was not looked for.
- The second run is through another timelock, 0x8faacdc6, with the same wait. Nobody can stop it there: only this Safe can cancel, and with no wait the forged keys put new owners in the real ones' places first (owners-replaced). It takes 7.4 million nPRIME, shares of another Nest vault, 0.1 million nAPRIME and $111,710.
- Nobody reacts in the runs.
- The timelock's admin role belongs to another timelock, 0x442fc595, which waits 14 days and takes orders from the 3-of-7 Safe 0x65c595ee. Three forged keys of that Safe take the same vault's USDC after sixteen days; it has a card of its own.
- The vault held 790,667 USDC at the card's block (held-usdc); the run is of another block and took 792,450.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Two of the six owner keys have sent transactions of their own. Owners 1, 5 and 6 show their public keys in signatures for this Safe (checks owner-1-seen, owner-5-seen, owner-6-seen). No signature of owner 2 was found.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
- 2026-12-31: the USDC amount in Evidence rounded, because run and card are of different blocks; the 14-day admin timelock checked (#6803).
- 2026-12-31: three keys' signatures named, the fourth narrowed; the other Safe's owners checked (#6815)
- 2026-12-31: the checks of the Safe's code read the code it runs, 0xfb1bffc9 (#6876).
- 2027-01-01: this Safe's real owners can't cancel or undo an order made with their forged keys, which can replace them first (#6869).
