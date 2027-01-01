---
id: gnosissafe-56e60979-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x56e60979d5934a05d22606b0455d52f59f20a6a0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 372555
  whose:
  basis: held
activity:
  txs_90d: 1
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  fn: "getOwners()(address[])"
  is: ["0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f", "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0x180f8ea8e39e9ce3c30ee547b060ae5ce68f0194", "0x87e29a64c7921a46fa570c65d883581e92d46f54"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x180f8ea8e39e9ce3c30ee547b060ae5ce68f0194"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x87e29a64c7921a46fa570c65d883581e92d46f54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  fn: "nonce()(uint256)"
  is: 66
  says: "the Safe has run 66 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", 0, 50]
  is: [["0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f"], 0]
  says: "two accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3"
  is: empty
  says: "0xf9051920 has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [20000000000, 0, 10080, 29969836, 2]
  says: "0xf9051920 may send 20,000 USDT a week"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [40000000000, 0, 10080, 29968274, 1]
  says: "0xf9051920 may send 40,000 USDC a week"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 10080, 29969854, 1]
  says: "0xf9051920 may send 10 ETH a week"
  for: [what, action, notes]
- id: allow-1-ousg
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0xf9051920ff0c979bde2dc06e7a8f252f5748c9a3", "0x1b19c19393e2d034d8ff31ff34c81252fcbbee92"]
  is: [10000000000000000000000, 0, 1440, 29975526, 1]
  says: "0xf9051920 may send 10,000 OUSG a day"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f"
  is: empty
  says: "0x92b7b5bb has no code: a plain key"
  for: [what, action, notes]
- id: allow-2-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [50000000000, 0, 1440, 29975618, 6]
  says: "0x92b7b5bb may send 50,000 USDT a day"
  for: [what, action, notes]
- id: allow-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0", "0x92b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f", "0x0000000000000000000000000000000000000000"]
  is: [25000000000000000000, 0, 1440, 29975625, 3]
  says: "0x92b7b5bb may send 25 ETH a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0"]
  is: 99890010000000000000
  says: "the Safe holds 99.89 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000056a409adae437a0000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082687706335e9bc20be6943a8f32909f6877dd55e2468015ddc4e2cab82fb7572154e3f4bb56d060f5ea64ee7de883dcace9086d82ae720e8600ef255b809edbe71c99260ae81eec3b031b88e5cec988b2db1f8e0f7e6aa43537d0414e74b808e4cd33399255b87cde0433575b3dffd73693595e255bcc800728dc673cca45d913541c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x56e60979d5934a05d22606b0455d52f59f20a6a0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000056a409adae437a0000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082687706335e9bc20be6943a8f32909f6877dd55e2468015ddc4e2cab82fb7572154e3f4bb56d060f5ea64ee7de883dcace9086d82ae720e8600ef255b809edbe71c99260ae81eec3b031b88e5cec988b2db1f8e0f7e6aa43537d0414e74b808e4cd33399255b87cde0433575b3dffd73693595e255bcc800728dc673cca45d913541c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000056a409adae437a0000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082687706335e9bc20be6943a8f32909f6877dd55e2468015ddc4e2cab82fb7572154e3f4bb56d060f5ea64ee7de883dcace9086d82ae720e8600ef255b809edbe71c99260ae81eec3b031b88e5cec988b2db1f8e0f7e6aa43537d0414e74b808e4cd33399255b87cde0433575b3dffd73693595e255bcc800728dc673cca45d913541c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x56e60979d5934a05d22606b0455d52f59f20a6a0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000092b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000092b7b5bb5af30b5ac5cc8f49bfa96a3fdb10a44f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x1b19c19393e2d034d8ff31ff34c81252fcbbee92"
  fn: "balanceOf(address)(uint256)"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0"]
  is: 187133335682205728946431
  says: "the Safe holds 187,133 OUSG"
  for: [what, notes]
- id: issuer-refuses
  call: "0x1b19c19393e2d034d8ff31ff34c81252fcbbee92"
  fn: "transfer(address,uint256)(bool)"
  args: ["0x9999999999999999999999999999999999999999", 1000000000000000000]
  from: "0x56e60979d5934a05d22606b0455d52f59f20a6a0"
  reverts_with: "must be KYC'd to receive tokens"
  says: "OUSG refuses to move from the Safe to an account its issuer hasn't registered"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0"]
  is: 99890010000000000000
  says: "the Safe holds 99.89 ETH"
  for: [what, notes]
- id: holds-3
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x56e60979d5934a05d22606b0455d52f59f20a6a0"]
  is: 13058334255706740476872
  says: "the Safe holds 13,058 LINK"
  for: [what, notes]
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
  claims: "d2b64530d5617a7d1f5d68c33a064c0d2bf3a5897141963b574a41920e19f4ac"
related: []
---

## What happens

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 99.89 ETH. Two of the owners can also each send set sums alone through its Allowance Module. It also holds 187,133 OUSG, which moves only to accounts the issuer allows.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x56e60979d5934a05d22606b0455d52f59f20a6a0#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x56e60979d5934a05d22606b0455d52f59f20a6a0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x56e60979d5934a05d22606b0455d52f59f20a6a0: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 99.89 ETH + 5 priced tokens = $372,555
- Allowance Module: 0xf9051920 (a key) may send 20,000 USDT a week; 0xf9051920 (a key) may send 40,000 USDC a week; 0xf9051920 (a key) may send 10 ETH a week; 0xf9051920 (a key) may send 10,000 OUSG a day; 0x92b7b5bb (a key) may send 50,000 USDT a day; 0x92b7b5bb (a key) may send 25 ETH a day.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 187,133 OUSG ($22.0M), 99.89 ETH ($0.2M), 13,058 LINK ($96k), 963 AAVE ($88k), 370,621 ENA ($43k), 35,452 USDC ($35k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. No owner paid in. Others left $42.8M: 0x28c6c062 $13.9M and 0x21a31ee1 $10.7M the most. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: `project` emptied (#6921).
- 2026-12-31: a check shows that OUSG refuses an account its issuer hasn't registered (#6964).
