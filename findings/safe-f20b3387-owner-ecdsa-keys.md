---
id: safe-f20b3387-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf20b338752976878754518183873602902360704"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf20b338752976878754518183873602902360704#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 82911855
  whose: mixed
  basis: held
activity:
  txs_90d: 220
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xf20b338752976878754518183873602902360704"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf20b338752976878754518183873602902360704"
  fn: "getOwners()(address[])"
  is: ["0xf42bcfd3dd5fcdd984d24fd2787383195c7f2b51", "0xd5b443e22f71c36456b75528d7605614d610ab8e", "0xdd964ff80aede0f4408cf8102e7d8cc626e04d7e", "0xd007058e9b58e74c33c6bf6fbcd38baab813cbb6"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf42bcfd3dd5fcdd984d24fd2787383195c7f2b51"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd5b443e22f71c36456b75528d7605614d610ab8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xdd964ff80aede0f4408cf8102e7d8cc626e04d7e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd007058e9b58e74c33c6bf6fbcd38baab813cbb6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf20b338752976878754518183873602902360704"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xf20b338752976878754518183873602902360704"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf20b338752976878754518183873602902360704"
  fn: "nonce()(uint256)"
  is: 1780
  says: "the Safe has run 1,780 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf20b338752976878754518183873602902360704"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf20b338752976878754518183873602902360704"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf20b338752976878754518183873602902360704"]
  is: 39885000000000000000000
  says: "the Safe holds 39,885 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf20b338752976878754518183873602902360704"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000021c8ae4450da5c500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3411474c323dcfc0392438cb2e4b447480146671a5d75b365f3399c8791a815884c5a1ee12707d815215c34a41005e713d567945f3867b9f9d8911546dbfba1db1be164d52e72720e3b437bf067a1120ee710bf3c872f91aba0beb23d97baa912f27bc4b7f1b661b6f28508e35318e8b39d4ab7c920b0d7a733964e8d6bea1bae561c17f78c596eacd645a06ce408341f41c688d61f19c957b29afbb0e00b7df0647a6bdea80cb619704ccbfa7b4f10352d12768691dbe982e3bfef6902a46220ff331b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf20b338752976878754518183873602902360704":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 9,971 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf20b338752976878754518183873602902360704"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000021c8ae4450da5c500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3411474c323dcfc0392438cb2e4b447480146671a5d75b365f3399c8791a815884c5a1ee12707d815215c34a41005e713d567945f3867b9f9d8911546dbfba1db1be164d52e72720e3b437bf067a1120ee710bf3c872f91aba0beb23d97baa912f27bc4b7f1b661b6f28508e35318e8b39d4ab7c920b0d7a733964e8d6bea1bae561c17f78c596eacd645a06ce408341f41c688d61f19c957b29afbb0e00b7df0647a6bdea80cb619704ccbfa7b4f10352d12768691dbe982e3bfef6902a46220ff331b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf20b338752976878754518183873602902360704"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000021c8ae4450da5c500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3411474c323dcfc0392438cb2e4b447480146671a5d75b365f3399c8791a815884c5a1ee12707d815215c34a41005e713d567945f3867b9f9d8911546dbfba1db1be164d52e72720e3b437bf067a1120ee710bf3c872f91aba0beb23d97baa912f27bc4b7f1b661b6f28508e35318e8b39d4ab7c920b0d7a733964e8d6bea1bae561c17f78c596eacd645a06ce408341f41c688d61f19c957b29afbb0e00b7df0647a6bdea80cb619704ccbfa7b4f10352d12768691dbe982e3bfef6902a46220ff331b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf20b338752976878754518183873602902360704":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf20b338752976878754518183873602902360704"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f42bcfd3dd5fcdd984d24fd2787383195c7f2b51000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf20b338752976878754518183873602902360704"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf20b338752976878754518183873602902360704"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f42bcfd3dd5fcdd984d24fd2787383195c7f2b51000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf20b338752976878754518183873602902360704"]
  is: 39884999828336949268930
  says: "the Safe holds 39,885 spwstETH"
  for: [what, notes]
- id: taken-2
  call: "0xf20b338752976878754518183873602902360704"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000021c8ae41e058afac4700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c323efbcc096fbf58c9721365a5d9ee66c8f28d2e7660ffe51a7147c8165cc802b186a6f098ada50081ac0e6b81cbc8f4240b8bb41bc2d5e194b20bf9776aa0e541bbe30f804e8e89a72515dce0048907814cdc04209313ed231e9e6e3b4af4d766b5be3c90fb7b1fe7d307477a9ade19c08777a466b0f64f91776c6df04edfd4efb1b1404176153fdfc60cf5d1ea9582ee0295b6958f9e0601b715dd2ea85e2c0860554b6e1c91247f2be0a3adfc3034752d5a9a69998869217133ec9a2d7d2f1f2261b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf20b338752976878754518183873602902360704":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 9,971 spwstETH to a stranger"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xf20b338752976878754518183873602902360704"]
  is: [7666695900099765, 3455966278598166, 2600723482480648, 8200, 7900, 1819083327581500638]
  says: "Aave counts $76.7M of this Safe's deposits and $34.6M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xf20b338752976878754518183873602902360704"]
  is: [7663679813391574, 3541201243445828, 2819653001669178, 8400, 8300, 1817883424491517572]
  says: "Spark counts $76.6M of this Safe's deposits and $35.4M of its debt"
  for: [what, justification, notes]
- id: paid-by-1
  logs: "0xbc65ad17c5c0a2a4d159fa5a503f4992c7b545fe"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000d007058e9b58e74c33c6bf6fbcd38baab813cbb6", "0x000000000000000000000000f20b338752976878754518183873602902360704"]
  from: 23558517
  to: 23558517
  min: 1
  has: "0000000000000000000000000000000000000000005415398aaa1227c7400000"
  says: "owner 0xd007058e paid 101,650,000 sUSDC into the Safe"
  for: [whose, notes]
- id: paid-by-2
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f42bcfd3dd5fcdd984d24fd2787383195c7f2b51", "0x000000000000000000000000f20b338752976878754518183873602902360704"]
  from: 25840354
  to: 25840354
  min: 1
  has: "0000000000000000000000000000000000000000000000000000002098a67800"
  says: "owner 0xf42bcfd3 paid 1,400 WBTC into the Safe"
  for: [whose, notes]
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
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "3813ea7bd472626d2eea0f901ccd6b842ac875a28aa9ae5581597f13668cb939"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe 1.5.0 (bytes32 isValidSignature, legacy absent), four plain ECDSA owners; three test keys move aEthwstETH and spwstETH; no modules or guard; swapOwner is a self-call; Spark ($35.4M) and Aave ($34.6M) debts match the front; mixed whose reading in Checks ($2,244.9M in and $2,183.8M out by owners against $798.6M others), owner payments checked; the reading's funder sentence has no separate check and mixed holds without it; project emptied."
  claims: "2321484a50c509a2dd8293e05a4515ce66b4af1c53b620166a7f42262316cef4"
- who: "skylenet:T-01a2d47c-40ff-7619-aa03-ffc3249fc7a6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $82,911,855 matches the tool and an independent read at block 26,738,500: aEthwstETH and spwstETH less their Aave and Spark debts, with $0 held outside deposits; every check re-ran ok."
  claims: "8368dbb756b552ed2e9ad759f55b69b2192164838f0d6299e7e2aa575f5c8f04"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 39,885 aEthwstETH and 39,885 spwstETH, less the $35.4M it owes Spark and $34.6M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf20b338752976878754518183873602902360704#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 9,971 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xf20b338752976878754518183873602902360704) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf20b338752976878754518183873602902360704: verified, name Proxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $82,911,855, of it $82,911,855 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 39,885 aEthwstETH ($76.7M), 39,885 spwstETH ($76.6M). It owes $35.4M to Spark and $34.6M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $2,244.9M and took out $2,183.8M. 0x1fc75ad0 left $31.1M, and it had sent ETH to an owner who then ran the Safe. Others left $798.6M: 0xee7ae85f $193.9M and 0x46565eed $150.7M the most. So part is the owners' own and part isn't shown to be.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, now with a reading of who paid in (#6921).
- 2026-12-31: `project` emptied: Safe wrote the code and doesn't hold these keys (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
