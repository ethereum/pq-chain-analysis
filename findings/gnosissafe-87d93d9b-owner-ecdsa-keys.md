---
id: gnosissafe-87d93d9b-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-9 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  name: "GnosisSafe"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x87d93d9b2c672bf9c9642d853a8682546a5012b5#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2042455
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
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "getOwners()(address[])"
  is: ["0x397ee87383787812fe0828ead2bcada6ae8fac6f", "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8", "0xb2578731f304cf96f1153315b84cf4cd74333d4e", "0x59d07dc34b135b17b87840a86bff7302039e7edf", "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0", "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3", "0x3528a7b761a1eac8bb95c371cc05260e465f2347", "0x1aa35ee905b481b0497c597392fc41e2da92d74b", "0x8d0855047b59a5f11262f095ee724b5a59a89710"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x397ee87383787812fe0828ead2bcada6ae8fac6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb2578731f304cf96f1153315b84cf4cd74333d4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x59d07dc34b135b17b87840a86bff7302039e7edf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x3528a7b761a1eac8bb95c371cc05260e465f2347"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x1aa35ee905b481b0497c597392fc41e2da92d74b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x8d0855047b59a5f11262f095ee724b5a59a89710"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "nonce()(uint256)"
  is: 833
  says: "the Safe has run 833 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x87d93d9b2c672bf9c9642d853a8682546a5012b5"]
  is: 1506500000000
  says: "the Safe holds 1,506,500 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000015ec265b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145569e1ad8eb2e63ca58eefa4fb6ee5c8e7da16fc6d723503ef02f82789a4f136f68e68a8c4af1472eacc88d64dae62594e0e81a4308ccd3ece2bd408b0e427a881bceb84c372a31b59d0b441dc4725e4b733375cc79bc7807434be9672c8b4c82704e01e6adf8cdf492a67f5f5be37a6f216958c07987282ab60b9fd5bcdef3277f1b66963a5de81c5b8e608ee08731a535c88d82ef2d72526c0688e757e30187fc8e11d7ecdf1e0a6c9bbe45f837bd099cfd954ca92a3664c4dd0a5df1cfeffe72fb1cd390a7316a0fdacce9933a43b69e99bb4721bd3ce9dea7f5db788fda229fbad13712e6e26433c93a61354de55bb986e723abc65f700e09eb38d459eaf2e627111b5418358c701fa6d0468dcf8efd21f34dc9307cd58b2c581cb5504aa38a10ef3c2abeab1174f6ff4bdddcbc7f5a7141ebe30d0fec28e3d9986ecc6c9b497e1ce11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x87d93d9b2c672bf9c9642d853a8682546a5012b5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000015ec265b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145569e1ad8eb2e63ca58eefa4fb6ee5c8e7da16fc6d723503ef02f82789a4f136f68e68a8c4af1472eacc88d64dae62594e0e81a4308ccd3ece2bd408b0e427a881bceb84c372a31b59d0b441dc4725e4b733375cc79bc7807434be9672c8b4c82704e01e6adf8cdf492a67f5f5be37a6f216958c07987282ab60b9fd5bcdef3277f1b66963a5de81c5b8e608ee08731a535c88d82ef2d72526c0688e757e30187fc8e11d7ecdf1e0a6c9bbe45f837bd099cfd954ca92a3664c4dd0a5df1cfeffe72fb1cd390a7316a0fdacce9933a43b69e99bb4721bd3ce9dea7f5db788fda229fbad13712e6e26433c93a61354de55bb986e723abc65f700e09eb38d459eaf2e627111b5418358c701fa6d0468dcf8efd21f34dc9307cd58b2c581cb5504aa38a10ef3c2abeab1174f6ff4bdddcbc7f5a7141ebe30d0fec28e3d9986ecc6c9b497e1ce11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000015ec265b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145569e1ad8eb2e63ca58eefa4fb6ee5c8e7da16fc6d723503ef02f82789a4f136f68e68a8c4af1472eacc88d64dae62594e0e81a4308ccd3ece2bd408b0e427a881bceb84c372a31b59d0b441dc4725e4b733375cc79bc7807434be9672c8b4c82704e01e6adf8cdf492a67f5f5be37a6f216958c07987282ab60b9fd5bcdef3277f1b66963a5de81c5b8e608ee08731a535c88d82ef2d72526c0688e757e30187fc8e11d7ecdf1e0a6c9bbe45f837bd099cfd954ca92a3664c4dd0a5df1cfeffe72fb1cd390a7316a0fdacce9933a43b69e99bb4721bd3ce9dea7f5db788fda229fbad13712e6e26433c93a61354de55bb986e723abc65f700e09eb38d459eaf2e627111b5418358c701fa6d0468dcf8efd21f34dc9307cd58b2c581cb5504aa38a10ef3c2abeab1174f6ff4bdddcbc7f5a7141ebe30d0fec28e3d9986ecc6c9b497e1ce11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x87d93d9b2c672bf9c9642d853a8682546a5012b5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000397ee87383787812fe0828ead2bcada6ae8fac6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000397ee87383787812fe0828ead2bcada6ae8fac6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "getOwners()(address[])"
  is: ["0x397ee87383787812fe0828ead2bcada6ae8fac6f", "0x1aa35ee905b481b0497c597392fc41e2da92d74b", "0x3528a7b761a1eac8bb95c371cc05260e465f2347", "0x59d07dc34b135b17b87840a86bff7302039e7edf", "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0", "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8", "0xb2578731f304cf96f1153315b84cf4cd74333d4e", "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3", "0x8d0855047b59a5f11262f095ee724b5a59a89710"]
  says: "Safe 0xf6f0732c has nine of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f634cf2f2b7880a388775c2ab7de1386511cf071/money-owners/named-safes.md"
  says: "Lido's documentation names this Safe as its liquidity committee's, funded by the DAO"
  for: [notes]
- id: lido-docs
  ref: "https://github.com/lidofinance/docs/blob/d46f1114d9f61c8db30eae60dd975ca80844f2dd/docs/multisigs/committees.md#L291-L299"
  says: "Lido's own page names 0x87d93d9b as the Liquidity Observation Lab Committee's multisig, funded through Easy Track, quorum 5/9"
  for: [project, whose, notes]
- id: lido-borg
  ref: "https://github.com/lidofinance/docs/blob/d46f1114d9f61c8db30eae60dd975ca80844f2dd/docs/multisigs/committees.md#L654-L660"
  says: "the same page names 0x95b521b4 as the Lido Labs BORG Foundation's multisig, funded from the DAO treasury through Easy Track"
  for: [whose, notes]
- id: untied-share
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cc0238653032f691b83f4432a7661e1bf3e3de82/safe-cards/whose/circle-mints.md"
  says: "the share of today's holdings that came from accounts not Lido's, by three counts"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact re-reads as stated at block 26,740,000: a 5-of-9 Safe of code-less ECDSA owners with no module or guard, holding 1,506,500 USDT. Lido's documents name it, and accounts not tied to Lido make up at most 0.47% of what it holds by all three counts, so whose: operator follows the 1% line."
  claims: "443248b70ac6ba425de92bb89232d3b9657055c81bfc3d438cdb34bd5bac8676"
related: [safe-f6f0732c-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that five of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 1,506,500 USDT. Five of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x87d93d9b2c672bf9c9642d853a8682546a5012b5#readProxyContract) needs five of its nine owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x87d93d9b2c672bf9c9642d853a8682546a5012b5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x87d93d9b2c672bf9c9642d853a8682546a5012b5: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.74 ETH + 8 priced tokens = $2,042,455
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDT $1.51M, sUSDe $506k, WETH $14k, wstETH $10k, LDO $3k, USDC $2k. `value.usd` doesn't count earnETH $58k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Shared keys: one forgery of five keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xf6f0732c (safe-f6f0732c-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 24 former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x95b521b4 ($1.5M), 0xb0de2dd8 ($99k), 0xef64f769 ($85k). Lido's own documentation names this Safe as its Liquidity Observation Lab committee's, funded through the DAO's payment process (checks named-by, lido-docs), and 0x95b521b4 as the Lido Labs BORG Foundation's (check lido-borg). Plain accounts not tied to Lido also paid in, 0xb0de2dd8 ($99k) and 0xef64f769 ($85k) the most; they account for 0.07 to 0.3% of what it holds today. With every contract that Lido doesn't name it is 0.1 to 0.5%, under 1% by each of the three counts (untied-share). So the money is Lido's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: whose left open: operator needs the untied share at 1% or less under every count (#7517).
- 2027-01-02: the untied share counted, at most 0.5%; whose is operator (#7517).
