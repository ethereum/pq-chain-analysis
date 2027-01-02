---
id: gnosissafe-8e53d046-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1317083
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the roles module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  fn: "getOwners()(address[])"
  is: ["0x76810f721d05d8dc0c282871d791aae7193f6c1b", "0x5c19b72747940f360b04bcf31d4455892055e530", "0x6173085a88d4807be1e60f81634f2cf1109357ef", "0x6fc433ae338c0f570e8d9cba5a4da7fa0f6f5fd2", "0x87b2a7559d85f4653f13e6546a14189cd5455d45", "0x9063a2c78afd6c8a3510273d646111df67d6cb4b", "0x6f1a59c75a3740458b147f12a63f97675a45fd4a"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x76810f721d05d8dc0c282871d791aae7193f6c1b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5c19b72747940f360b04bcf31d4455892055e530"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6173085a88d4807be1e60f81634f2cf1109357ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6fc433ae338c0f570e8d9cba5a4da7fa0f6f5fd2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x87b2a7559d85f4653f13e6546a14189cd5455d45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x9063a2c78afd6c8a3510273d646111df67d6cb4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x6f1a59c75a3740458b147f12a63f97675a45fd4a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  fn: "nonce()(uint256)"
  is: 34
  says: "the Safe has run 34 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x767fb3adc34882152415ddeb65b1cf7cef19e8e5"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0x767fb3adc34882152415ddeb65b1cf7cef19e8e5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x283d77229d1b706bed5b0b7e21f92df0092728f1", "0x0f035e7ff8a21159f10994aa0186449fc852a9e7"], "0x0000000000000000000000000000000000000001"]
  says: "two accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  code: "0x283d77229d1b706bed5b0b7e21f92df0092728f1"
  is: contract
  says: "0x283d7722 is a contract"
  for: [what, action, notes]
- id: role-member-2
  call: "0x0f035e7ff8a21159f10994aa0186449fc852a9e7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0x0f035e7f is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: role-member-2-owners
  call: "0x0f035e7ff8a21159f10994aa0186449fc852a9e7"
  fn: "getOwners()(address[])"
  is: ["0xed9211bacb6b264bcd598a5949e5ef78ff0edd52", "0x6239ef1932828e58197e3d474bf1c98c2e530c6a", "0x76810f721d05d8dc0c282871d791aae7193f6c1b", "0xc28604261c109746c6a18d584a567b52c230d6bb", "0x1b2f7eec8e66575ec9dfbfecd67f92f5758efb40", "0x09b4bfb2ce400fa9ca93b1b785e5f9b7492bc31e"]
  says: "the six owners of that Safe"
  for: [what, notes]
- id: role-limits
  source: "0x767fb3adc34882152415ddeb65b1cf7cef19e8e5"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0x767fb3adc34882152415ddeb65b1cf7cef19e8e5"
  fn: "owner()(address)"
  is: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000767fb3adc34882152415ddeb65b1cf7cef19e8e5"
  from: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"]
  is: 958232789889308147893522
  says: "the Safe holds 958,233 KPK_USDC_Yield"
  for: [what, evidence-3]
- id: taken
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cae9e7541d6ad568c51200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010491b49876ef75661bb1ff8fd3ce42781e59f0db28e0dda5805a0fa04f2e94b3781f1ad14aabc3197b357ca777831c51b90f57f86ecad9a0492d5dcf8a5a3994261cb1c8f8c9064b9b0f1a91840efc2eae44f96e5c6813be490545d78a25c13915df07ef9f818670b32e8dbb86e60fa797e1d518634d395626dad053c7e6bb7488171c38549e5224b146ccecbc1f9296d7f22f430f67be613d97e032486188d7c89203414a703ebf74ebf0cff7af472077dfe1445f2209e8209ff067f3e478508216821b146d10e8293dbf48abf0117b96a4aa1f9526742c3fb435a14339905f580a2aec34902825484a963e7751c89a5d476ab40a29edbb8bbd2507f566c45871192ade1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the KPK_USDC_Yield to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cae9e7541d6ad568c51200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010491b49876ef75661bb1ff8fd3ce42781e59f0db28e0dda5805a0fa04f2e94b3781f1ad14aabc3197b357ca777831c51b90f57f86ecad9a0492d5dcf8a5a3994261cb1c8f8c9064b9b0f1a91840efc2eae44f96e5c6813be490545d78a25c13915df07ef9f818670b32e8dbb86e60fa797e1d518634d395626dad053c7e6bb7488171c38549e5224b146ccecbc1f9296d7f22f430f67be613d97e032486188d7c89203414a703ebf74ebf0cff7af472077dfe1445f2209e8209ff067f3e478508216821b146d10e8293dbf48abf0117b96a4aa1f9526742c3fb435a14339905f580a2aec34902825484a963e7751c89a5d476ab40a29edbb8bbd2507f566c45871192ade1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cae9e7541d6ad568c51200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010491b49876ef75661bb1ff8fd3ce42781e59f0db28e0dda5805a0fa04f2e94b3781f1ad14aabc3197b357ca777831c51b90f57f86ecad9a0492d5dcf8a5a3994261cb1c8f8c9064b9b0f1a91840efc2eae44f96e5c6813be490545d78a25c13915df07ef9f818670b32e8dbb86e60fa797e1d518634d395626dad053c7e6bb7488171c38549e5224b146ccecbc1f9296d7f22f430f67be613d97e032486188d7c89203414a703ebf74ebf0cff7af472077dfe1445f2209e8209ff067f3e478508216821b146d10e8293dbf48abf0117b96a4aa1f9526742c3fb435a14339905f580a2aec34902825484a963e7751c89a5d476ab40a29edbb8bbd2507f566c45871192ade1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076810f721d05d8dc0c282871d791aae7193f6c1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076810f721d05d8dc0c282871d791aae7193f6c1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys four of its seven owners, all ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 958,233 KPK_USDC_Yield. Another Safe (2 of 6) and a contract can each act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [KPK_USDC_Yield](https://etherscan.io/address/0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13?a=0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8e53d04644e9ab0412a8c6bd228c84da7664cfe3: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.01 ETH + 4 priced tokens = $1,317,083, of it $1,139,178 on deposit, net of debt
- Roles module 0x767fb3ad: another Safe (2 of 6) and a contract can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
