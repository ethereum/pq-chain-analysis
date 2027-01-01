---
id: safe-b9f332ab-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9f332ab5342edd6c94697acf37d8b4e845d83a7#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10247986
  whose: mixed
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
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  fn: "getOwners()(address[])"
  is: ["0x6c0adc201018d83be602143496344d7f00b74fcb", "0x70d3517d1c40f27d5264e44693f2f057f78de103", "0x772f8a3172f40fa729aadcfcf02ca85782926648"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6c0adc201018d83be602143496344d7f00b74fcb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x70d3517d1c40f27d5264e44693f2f057f78de103"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x772f8a3172f40fa729aadcfcf02ca85782926648"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  fn: "nonce()(uint256)"
  is: 17
  says: "the Safe has run 17 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"]
  is: 6684423565039527387257
  says: "the Safe holds 6,684 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000016a5d0308cf3f3de0790000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e8c07d544eae4020c97bb5803c7ab670da12ceaa76dd13a2b27a54a1cd07b652644945feddc287dcac121bc9932561470132128e360832041bbb87c0f30216ef1cb68a0b251bea0c928721a456ec3315c14b4a4aff58958cde5c138f5021ad20fc7ca107f283e90198d8a821523e1256590a9b8ed19e8375f3078b99990a209d551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000016a5d0308cf3f3de0790000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e8c07d544eae4020c97bb5803c7ab670da12ceaa76dd13a2b27a54a1cd07b652644945feddc287dcac121bc9932561470132128e360832041bbb87c0f30216ef1cb68a0b251bea0c928721a456ec3315c14b4a4aff58958cde5c138f5021ad20fc7ca107f283e90198d8a821523e1256590a9b8ed19e8375f3078b99990a209d551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000016a5d0308cf3f3de0790000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e8c07d544eae4020c97bb5803c7ab670da12ceaa76dd13a2b27a54a1cd07b652644945feddc287dcac121bc9932561470132128e360832041bbb87c0f30216ef1cb68a0b251bea0c928721a456ec3315c14b4a4aff58958cde5c138f5021ad20fc7ca107f283e90198d8a821523e1256590a9b8ed19e8375f3078b99990a209d551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006c0adc201018d83be602143496344d7f00b74fcb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006c0adc201018d83be602143496344d7f00b74fcb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: outside-pays
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e12af9a2a2490ef1dda2a38c021671c39ad36179", "0x000000000000000000000000b9f332ab5342edd6c94697acf37d8b4e845d83a7"]
  from: 21450746
  to: 21450746
  min: 1
  has: "00000000000000000000000000000000000000000009181dce650742e5cc0000"
  says: "0xe12af9a2, not an owner, paid 10,994,219 DAI into the Safe"
  for: [whose, notes]
- id: owner-takes
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b9f332ab5342edd6c94697acf37d8b4e845d83a7", "0x0000000000000000000000006c0adc201018d83be602143496344d7f00b74fcb"]
  from: 21609108
  to: 21609108
  min: 1
  has: "00000000000000000000000000000000000000000009d05899c995b5798c0000"
  says: "owner 0x6c0adc20 took out 11,864,219 DAI"
  for: [whose, notes]
- id: owner-puts-back
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006c0adc201018d83be602143496344d7f00b74fcb", "0x000000000000000000000000b9f332ab5342edd6c94697acf37d8b4e845d83a7"]
  from: 21646065
  to: 21646065
  min: 1
  has: "00000000000000000000000000000000000000000005a9d5882388372fe00000"
  says: "owner 0x6c0adc20 then paid 6,846,648 DAI into the Safe"
  for: [whose, notes]
- id: out-1
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b9f332ab5342edd6c94697acf37d8b4e845d83a7", "0x0000000000000000000000001e5e67e478789847b6e984528e09d00e2fb2eea4"]
  from: 26427129
  to: 26427129
  min: 1
  has: "0000000000000000000000000000000000000000000462519361a48508800000"
  says: "the Safe sent 0x1e5e67e4 5,300,000 DAI"
  for: [whose, notes]
- id: out-2
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b9f332ab5342edd6c94697acf37d8b4e845d83a7", "0x0000000000000000000000001e5e67e478789847b6e984528e09d00e2fb2eea4"]
  from: 26458800
  to: 26458800
  min: 1
  has: "000000000000000000000000000000000000000000054b40b1f852bda0000000"
  says: "and 6,400,000 DAI more"
  for: [whose, notes]
- id: on-a9e4
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001e5e67e478789847b6e984528e09d00e2fb2eea4", "0x000000000000000000000000a9e427c3ec4ec73007a36a6c32019e1df412eec8"]
  from: 26427129
  to: 26442700
  count: 6
  says: "0x1e5e67e4 passed 4,999,995 DAI to 0xa9e427c3 in six payments"
  for: [whose, notes]
- id: on-9cca
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001e5e67e478789847b6e984528e09d00e2fb2eea4", "0x0000000000000000000000009ccaadb039b76f46a6312fbe903397a3aa77316e"]
  from: 26458800
  to: 26459800
  count: 5
  says: "it passed 6,100,000 DAI to 0x9ccaadb0, which sent 1,800,000 back"
  for: [whose, notes]
- id: on-08be
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001e5e67e478789847b6e984528e09d00e2fb2eea4", "0x00000000000000000000000008be17a25c090ced26bba391d2d12d04268c29f2"]
  from: 26458800
  to: 26459800
  count: 4
  says: "and 2,100,000 DAI to 0x08be17a2, which passed 1,500,000 of it and ETH to 0x9ccaadb0"
  for: [whose, notes]
- id: on-9cca-too
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000008be17a25c090ced26bba391d2d12d04268c29f2", "0x0000000000000000000000009ccaadb039b76f46a6312fbe903397a3aa77316e"]
  from: 26459725
  to: 26459725
  min: 1
  has: "000000000000000000000000000000000000000000013da329b6336471800000"
  says: "0x08be17a2 passed 1,500,000 DAI to 0x9ccaadb0"
  for: [whose, notes]
- id: sale-1
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9e427c3ec4ec73007a36a6c32019e1df412eec8", "0x000000000000000000000000a8c1c98aaf99a5dfc907d61b892b2ad624901185"]
  from: 26442656
  to: 26442656
  min: 1
  has: "000000000000000000000000000000000000000000002a5a058fc295ed000000"
  says: "0xa9e427c3 sold 200,000 DAI for 113.45 ETH, one of its 47 sales"
  for: [whose, notes]
- id: sale-2
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009ccaadb039b76f46a6312fbe903397a3aa77316e", "0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90"]
  from: 26459750
  to: 26459750
  min: 1
  has: "0000000000000000000000000000000000000000000039900dc4b11c253fd358"
  says: "0x9ccaadb0 sold 271,832 DAI for 192.59 ETH, one of its 53 sales"
  for: [whose, notes]
- id: back-1
  tx: "0xd917266cbfe8259d24e1524755a8ec5462718841a5080e83e14d3e0a27409635"
  to: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  ok: true
  says: "0xa9e427c3 paid 2,196.18 ETH into the Safe, the largest of its three payments"
  for: [whose, notes]
- id: back-2
  tx: "0xfd7d1f9f2dfe57184530bbae978882a9bbc1416d44466e8cc85adac202d12be2"
  to: "0xb9f332ab5342edd6c94697acf37d8b4e845d83a7"
  ok: true
  says: "0x9ccaadb0 paid 3,887.45 ETH into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, three plain ECDSA owners; two test keys send all 6,684 ETH, refused with real owners or one key short; no modules or guard; swapOwner is a self-call; mixed whose reading in Checks."
  claims: "38dc8d32c5f2d1a0aeb73128786b98d49c32fdb3d537573a21db8cf4f8511027"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 6,684 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb9f332ab5342edd6c94697acf37d8b4e845d83a7#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xb9f332ab5342edd6c94697acf37d8b4e845d83a7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb9f332ab5342edd6c94697acf37d8b4e845d83a7: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 6,684.42 ETH + 1 priced token = $10,247,986
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: ETH worth $10,247,986.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order, not re-run here beyond the checks. The 6,684 ETH it holds is its own last 11.7M DAI, sold: out-1 and out-2, then on-a9e4 to on-9cca-too, sale-1 and sale-2, back-1 and back-2. At each account on the way, at least 99% of what moved on was this money, in proportion and with the newest first. Of those DAI, 9 to 11% were the owners' own. 0xe12af9a2 had paid in $11.8M, owner 0x6c0adc20 took it out and later paid in again (outside-pays to owner-puts-back), so that money counts as 0xe12af9a2's first. So `whose` is mixed.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` kept, now traced through the accounts that sold its DAI, with a check for each step (#6921).
