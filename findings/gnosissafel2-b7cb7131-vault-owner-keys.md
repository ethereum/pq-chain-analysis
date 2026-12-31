---
id: gnosissafel2-b7cb7131-vault-owner-keys
format: 2
title: "Four forged keys can take the shares Lombard's BTC vault holds"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take what the vault holds after two days; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7cb7131ffc18f87eec66991becd18f2ff70d2af#code
  proxy_of: "0xfb1bffc9d739b8d520daf37df666da4c687191ea"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 28212887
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
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  fn: "getOwners()(address[])"
  is: ["0x6bc52995ff265e2d6f3e572b6098a196f061d9c3", "0xfae9319eca505fc9c87d2d9a7216422ff658660d", "0x88afcba98e81c2be193d9753b406f576794ecf9c", "0x98e5b768474f3addec9849f6fdab86f58c15a548", "0x116744098070508c080b120a555b5453422b66ef", "0xd7b78bf124eb327f23f75f5c49de0c3fa5d2265a"]
  says: "the six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x6bc52995ff265e2d6f3e572b6098a196f061d9c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xfae9319eca505fc9c87d2d9a7216422ff658660d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x88afcba98e81c2be193d9753b406f576794ecf9c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x98e5b768474f3addec9849f6fdab86f58c15a548"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x116744098070508c080b120a555b5453422b66ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xd7b78bf124eb327f23f75f5c49de0c3fa5d2265a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x6bc52995ff265e2d6f3e572b6098a196f061d9c3"
  min: 86
  says: "this key has sent 86 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xfae9319eca505fc9c87d2d9a7216422ff658660d"
  min: 26
  says: "this key has sent 26 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x88afcba98e81c2be193d9753b406f576794ecf9c"
  min: 35
  says: "this key has sent 35 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x98e5b768474f3addec9849f6fdab86f58c15a548"
  min: 134
  says: "this key has sent 134 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x116744098070508c080b120a555b5453422b66ef"
  min: 106
  says: "this key has sent 106 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xd7b78bf124eb327f23f75f5c49de0c3fa5d2265a"
  min: 78
  says: "this key has sent 78 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  fn: "nonce()(uint256)"
  is: 75
  says: "the Safe has run 75 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  slot: "0x0"
  is: "0x000000000000000000000000fb1bffc9d739b8d520daf37df666da4c687191ea"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-name
  call: "0x5401b8620e5fb570064ca9114fd1e135fd77d57c"
  fn: "name()(string)"
  is: "Lombard BTC Vault"
  says: "the vault calls itself Lombard BTC Vault"
  for: [what]
- id: vault-roles
  call: "0x5401b8620e5fb570064ca9114fd1e135fd77d57c"
  fn: "authority()(address)"
  is: "0xf3e03ef7df97511a52f31ea7a22329619db2bdf4"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: roles-owner
  call: "0xf3e03ef7df97511a52f31ea7a22329619db2bdf4"
  fn: "owner()(address)"
  is: "0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3"
  says: "the timelock owns the role list"
  for: [what, evidence-2, notes]
- id: timelock-wait
  call: "0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "an order waits 48 hours in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-order
  call: "0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-run
  call: "0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"]
  is: true
  says: "this Safe may run changes in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-cancel
  call: "0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"]
  is: true
  says: "this Safe may cancel changes in the timelock"
  for: [what, evidence-2, notes]
- id: held
  call: "0xf14f678d9c05798ba61652a950a05d74ad2e0a6c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5401b8620e5fb570064ca9114fd1e135fd77d57c"]
  is: 58023586341
  says: "the vault holds 580.2 shares of a Bitcoin credit strategy, BTCoc"
  for: [what, whose, notes]
- id: held-rate
  call: "0xf14f678d9c05798ba61652a950a05d74ad2e0a6c"
  fn: "pricePerShare()(uint256)"
  is: 101218396
  says: "one share counts as 1.0122 BTC.b by its own rate"
  for: [notes]
- id: taken-over
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  data: "0x6a7612020000000000000000000000001e510790f5ec8631c6432f9767d6710d4aeb6bf30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a000000000000000000000000f3e03ef7df97511a52f31ea7a22329619db2bdf4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e0000000000000000000000005401b8620e5fb570064ca9114fd1e135fd77d57cf6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044d39552a74ef5de2f992a30f9cf5335e8afd128c5b5976cd11b0d1ebbdfaad7566f71dbad4274de4957fad0b169de6ade70198f0a063633529bdaa7d28c240f21c2d73cc0387f6fa1c2a0649e02eb358d04151eb2407ac2c3c24d43919910656f956181104a1a62be22578a29a95f5dfa4af319a13a17a35634350c8d6de1108e81b9341df066e99340680d1e5cba29dbe08580c53436bcb0f9263db6a94b37819ed1379679d9cb8a9b547b18a72eb8c6af2cdf20ef54500921f10607fc117e986171cad5adf7686e261a3feecdf1c9460b951ca327fce63330297bc2d81a858cf629b198cd4fe63dc7d603ee837ef67c6d927b682ce87dddb7f84772ac420205d32141c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, it orders the vault opened to anyone"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  data: "0x6a7612020000000000000000000000001e510790f5ec8631c6432f9767d6710d4aeb6bf30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a000000000000000000000000f3e03ef7df97511a52f31ea7a22329619db2bdf4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e0000000000000000000000005401b8620e5fb570064ca9114fd1e135fd77d57cf6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044d39552a74ef5de2f992a30f9cf5335e8afd128c5b5976cd11b0d1ebbdfaad7566f71dbad4274de4957fad0b169de6ade70198f0a063633529bdaa7d28c240f21c2d73cc0387f6fa1c2a0649e02eb358d04151eb2407ac2c3c24d43919910656f956181104a1a62be22578a29a95f5dfa4af319a13a17a35634350c8d6de1108e81b9341df066e99340680d1e5cba29dbe08580c53436bcb0f9263db6a94b37819ed1379679d9cb8a9b547b18a72eb8c6af2cdf20ef54500921f10607fc117e986171cad5adf7686e261a3feecdf1c9460b951ca327fce63330297bc2d81a858cf629b198cd4fe63dc7d603ee837ef67c6d927b682ce87dddb7f84772ac420205d32141c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  data: "0x6a7612020000000000000000000000001e510790f5ec8631c6432f9767d6710d4aeb6bf30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a000000000000000000000000f3e03ef7df97511a52f31ea7a22329619db2bdf4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000064c6b0263e0000000000000000000000005401b8620e5fb570064ca9114fd1e135fd77d57cf6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044d39552a74ef5de2f992a30f9cf5335e8afd128c5b5976cd11b0d1ebbdfaad7566f71dbad4274de4957fad0b169de6ade70198f0a063633529bdaa7d28c240f21c2d73cc0387f6fa1c2a0649e02eb358d04151eb2407ac2c3c24d43919910656f956181104a1a62be22578a29a95f5dfa4af319a13a17a35634350c8d6de1108e81b9341df066e99340680d1e5cba29dbe08580c53436bcb0f9263db6a94b37819ed1379679d9cb8a9b547b18a72eb8c6af2cdf20ef54500921f10607fc117e986171cad5adf7686e261a3feecdf1c9460b951ca327fce63330297bc2d81a858cf629b198cd4fe63dc7d603ee837ef67c6d927b682ce87dddb7f84772ac420205d32141c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-boring-lombard.txt"
  says: "the run on a fork: four test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/BoringOwners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006bc52995ff265e2d6f3e572b6098a196f061d9c3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xb7cb7131ffc18f87eec66991becd18f2ff70d2af"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006bc52995ff265e2d6f3e572b6098a196f061d9c3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-6 Safe, six plain live keys, no module/guard; it runs the 48h timelock that owns the vault's roles (orders, runs, cancels); refused with real owners and one key short; swap-run works. MEDIUM."
  claims: "8013002c697d352b024ce3afc958fb25b91298d124eae98ef5c437a753f2d373"
- who: "skylenet:T-01a2cad3-e7c1-7475-b41c-3c6a5ea25a39, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the Safe needs 4 of 6 ECDSA owners, has no module or guard, and runs the 48-hour timelock that owns the vault's role list (orders, runs, cancels); the run takes about $28.2M. Slot 0 names singleton 0xfb1bffc9, whose code holds the legacy selector 0x20c13b0b and not 0x1626ba7e, so the action's isValidSignature(bytes,bytes) fits; owners can swap in place."
  claims: "ad44a59fc7f6674f836cf6f2f91fcd4a93aadf4cb74345225180b4ae49a18bcb"
related: []
---

## What happens

This Safe runs the timelock behind Lombard BTC Vault, which holds depositors' Bitcoin tokens. It obeys four of its six ECDSA keys. A quantum attacker who derives them has the vault send its tokens to itself after a 48-hour wait. No other account can cancel.

## Evidence

- [This Safe](https://etherscan.io/address/0xb7cb7131ffc18f87eec66991becd18f2ff70d2af#readProxyContract) needs four of its six owners, all ECDSA keys.
- [The timelock](https://etherscan.io/address/0x1e510790f5ec8631c6432f9767d6710d4aeb6bf3#readContract) that owns the vault's role list takes its orders from this Safe and waits 48 hours.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-boring-lombard.txt), four test keys take 580 shares of a Bitcoin credit strategy and 1.5 BTC in tokens, about $28.2 million.

## Reviewer notes

### Mechanism

The vault sends any call its role list allows. The forged owners order the timelock to open the vault's manage function to everyone, wait, and run the order. Then any account has the vault transfer its tokens.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xfb1bffc9d739b8d520daf37df666da4c687191ea
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb7cb7131ffc18f87eec66991becd18f2ff70d2af: verified, name GnosisSafeProxy
- Sourcify for 0xfb1bffc9d739b8d520daf37df666da4c687191ea: verified, name GnosisSafeL2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took: 580.2 BTCoc at that token's own rate in BTC.b, 1.0 LBTC and 0.4 cbBTC, with BTC at $47,919 by Chainlink. No market price for BTCoc was found on chain. It stands for loans, so turning it into money may take longer or bring less.
- Nobody can cancel but this Safe: an index of the timelock's role events up to the block shows no other proposer, executor or canceller.
- Nobody reacts in the run. The vault counts 831 shares; what isn't in this contract was not looked for.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
- 2026-12-31: the checks of the Safe's code read the code it runs (#6876).
