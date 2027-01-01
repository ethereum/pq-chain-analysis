---
id: safe-bd03f945-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 152
  whose:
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
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  fn: "getOwners()(address[])"
  is: ["0xb96426d36a8b4c77c89ee9eb54299cf56d492265", "0xdeac68ac99aeef6eb9ce83a009f41c1b78ad83ba", "0x85869d8105b4d981857e9813b338c78e5f6d407c", "0xdd3488a8b6b8e2b973e30b412434ebc6e50b817a", "0x50f965cf0e9c6f14370cd99482451b6e5db5be3f"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb96426d36a8b4c77c89ee9eb54299cf56d492265"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdeac68ac99aeef6eb9ce83a009f41c1b78ad83ba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x85869d8105b4d981857e9813b338c78e5f6d407c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdd3488a8b6b8e2b973e30b412434ebc6e50b817a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x50f965cf0e9c6f14370cd99482451b6e5db5be3f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  fn: "nonce()(uint256)"
  is: 140
  says: "the Safe has run 140 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xce8c60fd8390efcc3fc66a3f0bd64beb969e750e"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: 545768996634618946817
  says: "the Safe holds 546 aEthLidotETH"
  for: [what, evidence-3]
- id: taken
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0x6a761202000000000000000000000000ce8c60fd8390efcc3fc66a3f0bd64beb969e750e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000fc78085c6ced6e0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297a004be33b327467da0b36e9b478ea9740d25aaa98dbe76c4113f29bb1124df59a2e8323ec8f2807268023c0ee61e180e6fb59f29b162c3058363d98f5692121b609eae815dfba42cef108bd3614f6cfa4737b55f756c19c8225a846732dbbd291371e504b22a9d38e61a3911de4aa572a0de934565396874c5fb4e080dcd3d231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 18.19 of the aEthLidotETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0x6a761202000000000000000000000000ce8c60fd8390efcc3fc66a3f0bd64beb969e750e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000fc78085c6ced6e0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297a004be33b327467da0b36e9b478ea9740d25aaa98dbe76c4113f29bb1124df59a2e8323ec8f2807268023c0ee61e180e6fb59f29b162c3058363d98f5692121b609eae815dfba42cef108bd3614f6cfa4737b55f756c19c8225a846732dbbd291371e504b22a9d38e61a3911de4aa572a0de934565396874c5fb4e080dcd3d231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0x6a761202000000000000000000000000ce8c60fd8390efcc3fc66a3f0bd64beb969e750e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000fc78085c6ced6e0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297a004be33b327467da0b36e9b478ea9740d25aaa98dbe76c4113f29bb1124df59a2e8323ec8f2807268023c0ee61e180e6fb59f29b162c3058363d98f5692121b609eae815dfba42cef108bd3614f6cfa4737b55f756c19c8225a846732dbbd291371e504b22a9d38e61a3911de4aa572a0de934565396874c5fb4e080dcd3d231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b96426d36a8b4c77c89ee9eb54299cf56d492265000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b96426d36a8b4c77c89ee9eb54299cf56d492265000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: [92044507908349, 12324123362749, 0, 7800, 0, 5825543452893334317]
  says: "Aave counts $0.9M of this Safe's deposits and $0.1M of its debt"
  for: [what, justification, notes]
- id: debt-prime
  call: "0x4e033931ad43597d96d6bcc25c280717730b58b1"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: [105818598928270, 93413319893438, 3939791120570, 9400, 9200, 1064831900911394831]
  says: "Aave Prime counts $1.1M of this Safe's deposits and $0.9M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: 1008960944470
  says: "the Safe holds 1,008,961 ciUSDCv3"
  for: [what, notes]
- id: taken-2
  call: "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"
  data: "0x6a761202000000000000000000000000207158a267cbd2598bb3d611d8cbdee2709f2f8c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000eaeac239560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821e1cb6cf6f59f7da0a14161c8a9e2d018d04b52eb2d9044f376eaf4966ba845d4c10547d000a9f27c194871ce9438d55a9fa1adb5faff9bfb93640e588e710d41bd77282556972fb1d254bcb60899eedc33650733332308a013e39f24dfaf3458661d77def9a89dc1dddc4deea7af8f67dd6417b6a510a8a462b23998fe9b8ca301c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,008,961 ciUSDCv3 to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: 921357222734
  says: "the Safe holds 921,357 aEthUSDT"
  for: [what, notes]
- id: holds-note-1
  call: "0xd11c452fc99cf405034ee446803b6f6c1f6d5ed8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: 17239104742952788938
  says: "the Safe holds 17.24 tETH"
  for: [notes]
- id: holds-note-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0"]
  is: 33196776063
  says: "the Safe holds 33,197 aEthUSDC"
  for: [notes]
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

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 546 aEthLidotETH, 1,008,961 ciUSDCv3 and 921,357 aEthUSDT, less the $1.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 18.19 [aEthLidotETH](https://etherscan.io/address/0xce8c60fd8390efcc3fc66a3f0bd64beb969e750e?a=0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xbd03f945bb0a6f12b005c6bdb6f6a4928e7e28c0: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.10 ETH + 1 priced token = $152
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 546 aEthLidotETH ($1.1M), 1,008,961 ciUSDCv3 ($1.0M), 921,357 aEthUSDT ($0.9M), 17.24 tETH ($33k), 33,197 aEthUSDC ($33k). It owes $1.1M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $0.9M of deposits against $0.1M of debt, so $0.8M there is the Safe's own.
- Aave Prime counts $1.1M of deposits against $0.9M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
