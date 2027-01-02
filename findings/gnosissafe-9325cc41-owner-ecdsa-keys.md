---
id: gnosissafe-9325cc41-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1438881
  whose: mixed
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
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  fn: "getOwners()(address[])"
  is: ["0xa329a9d879552cb82fce57940350e3e25bf6ea15", "0x35c72072d24a0a6918e47cc3da2fe25c6d2da033", "0x55853cec973fd987108270c081288b38e4999999"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa329a9d879552cb82fce57940350e3e25bf6ea15"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x35c72072d24a0a6918e47cc3da2fe25c6d2da033"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x55853cec973fd987108270c081288b38e4999999"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  fn: "nonce()(uint256)"
  is: 47
  says: "the Safe has run 47 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xd6f7430c6753823cc1dfdbe86d7dca94876fe628"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xd6f7430c6753823cc1dfdbe86d7dca94876fe628"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xbb91c81d100e1b375500ffeb9603354fdf7af4a8"], "0x0000000000000000000000000000000000000001"]
  says: "one account may act through it"
  for: [what, action, notes]
- id: role-member-is
  code: "0xbb91c81d100e1b375500ffeb9603354fdf7af4a8"
  is: empty
  says: "0xbb91c81d has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0xd6f7430c6753823cc1dfdbe86d7dca94876fe628"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xd6f7430c6753823cc1dfdbe86d7dca94876fe628"
  fn: "owner()(address)"
  is: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d6f7430c6753823cc1dfdbe86d7dca94876fe628"
  from: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"]
  is: 836125747260
  says: "the Safe holds 836,126 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000c2acfa683c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008227b5c299925d5ecb1de57c60c14e867d236855df559b070a8cb1772433b7ac1008226b9eafa35fc703b1018736c8777b4f21a53cda64ca1f286415ea3fbf0a251b634a1525bf58e77d9a680fc49f671ffaf043db73ef69719bac8ce106125d81752a7198bdba05d8dd4178e67273427ab18e61e0b9b5ec89fb4b390beb3672160a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000c2acfa683c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008227b5c299925d5ecb1de57c60c14e867d236855df559b070a8cb1772433b7ac1008226b9eafa35fc703b1018736c8777b4f21a53cda64ca1f286415ea3fbf0a251b634a1525bf58e77d9a680fc49f671ffaf043db73ef69719bac8ce106125d81752a7198bdba05d8dd4178e67273427ab18e61e0b9b5ec89fb4b390beb3672160a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000c2acfa683c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008227b5c299925d5ecb1de57c60c14e867d236855df559b070a8cb1772433b7ac1008226b9eafa35fc703b1018736c8777b4f21a53cda64ca1f286415ea3fbf0a251b634a1525bf58e77d9a680fc49f671ffaf043db73ef69719bac8ce106125d81752a7198bdba05d8dd4178e67273427ab18e61e0b9b5ec89fb4b390beb3672160a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a329a9d879552cb82fce57940350e3e25bf6ea15000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a329a9d879552cb82fce57940350e3e25bf6ea15000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"]
  is: 409522756682
  says: "the Safe holds 409,523 cUSDCv3"
  for: [what, notes]
- id: taken-2
  call: "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000005f59755c4a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821b371e8b6757d3230659b25c75328bd8982219e80690620a10da368c1e6999067be60d042ea0e0b996ca80ccde6e8fb180d4f2ae5f8648d4357eb26a07e1d7ec1bdcf7bf00a643a07f5d8103126619f70d1d8d98a7527f54dfaa3507d6e0f8c6ed46ab53e21e5e5ec5504bd56431f32dea9b1d030f72fb08ad0bb13a224283d1ef1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 409,523 cUSDCv3 to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0"]
  is: 401770605774
  says: "the Safe holds 401,771 aEthUSDT"
  for: [what, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/shares.tsv"
  says: "the owners' share of what this Safe holds now: 67.3%, 67.3% and 67.3%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, three plain keys, one Roles module with one plain-key member (module-off ok), no guard; take, one-short, swap-run ok. No Aave debt (I read). `mixed` uncontradicted. MEDIUM."
  claims: "cd85da94d8c9f2003d09531db2fe1f492e4c362d1377838cf9fcab90a145091d"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holds-2/holds-3 (409,523 cUSDCv3, 401,771 aEthUSDT) and taken-2 pass; the front's 'above all' names the three largest; no Aave or Comet debt (I read zero); value, whose and MEDIUM unchanged."
  claims: "d05a12e3e1b5c36d73f5fa3f67169df62c7a826a504d3d015aa60e68ae5c5f19"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mixed holds: owner 0x35c72072 paid in $1.9M while 0xb8dfe011 and others left untied $1.2M, matching the 67% share; role-limits line 109 of Roles.sol confirmed on Etherscan."
  claims: "185627c3cbe6818db7adbcaa1c9c9163ced6bb247ceb50ea88284387f6ed7893"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches the row (0.673/0.6732/0.6728 = 67.3% in all three); untied 33% under all three, so mixed holds; other-accounts $1.2M equals 793k+390k; nothing else changed."
  claims: "6814c4bbbdf9a13d45d0ec93cf3664e08fff7494a18964a280a91707ee589560"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,438,881 equals the value tool's figure at the block (was $201,599 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "04ae770bd4dfa3aeec745f46913fbb561065b9d99e0889d8a2d4e1151930d71e"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 836,126 aEthUSDC, 409,523 cUSDCv3 and 401,771 aEthUSDT. One more key alone can act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x9325cc410a1e53bfc8ac85c3fb6e1e4226a4b3e0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.20 ETH + 4 priced tokens = $1,438,881, of it $1,237,282 on deposit, net of debt
- Roles module 0xd6f7430c: one more key alone can make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 836,126 aEthUSDC ($0.8M), 409,523 cUSDCv3 ($0.4M), 401,771 aEthUSDT ($0.4M), 179,520 sUSDS ($0.2M), 180,811 cUSDTv3 ($0.2M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens. The owners' accounts paid in $1.9M and took out $600k. Other accounts left $1.2M, the largest 0xb8dfe011 with $777k, and nothing shows whose that is. Of what it holds now, 67.3%, 67.3% and 67.3% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` kept: 0x8c545be5 left out of the owners' side, because less than half of the ETH a signer ran the Safe with was theirs (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
