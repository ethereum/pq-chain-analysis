---
id: gnosissafe-3570bb17-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3570bb17176ddb7e3f644576fd78eac0003e6f93#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1914339
  whose: mixed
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
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  fn: "getOwners()(address[])"
  is: ["0xfec298d664d5cce7cf686e9f650e3d374605c3b8", "0x40716626d4a3336c50d119bafe71bf044bcdd9b1", "0xbcfcbddfe6ad0d6de1ad3d442e92091fb97c7122", "0xfb2e1227a48c100073e476e92001239afd09598e", "0x078fae6efb99917dc92b0a3842d5bf5598b5ebbe", "0x3924ec2a534625a88a9851feee94843d2b879fa9", "0xa36893d4efb2139299842b1abd32d7f20e175757"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfec298d664d5cce7cf686e9f650e3d374605c3b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x40716626d4a3336c50d119bafe71bf044bcdd9b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbcfcbddfe6ad0d6de1ad3d442e92091fb97c7122"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfb2e1227a48c100073e476e92001239afd09598e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x078fae6efb99917dc92b0a3842d5bf5598b5ebbe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3924ec2a534625a88a9851feee94843d2b879fa9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xa36893d4efb2139299842b1abd32d7f20e175757"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  fn: "nonce()(uint256)"
  is: 50
  says: "the Safe has run 50 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3570bb17176ddb7e3f644576fd78eac0003e6f93"]
  is: 1459941871776
  says: "the Safe holds 1,459,942 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000153eb5110a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010489873c952c74f4fb83abe3e9e0fe53f3beb6e51ddf8be385b9345e83cdebeac83c1c0752416f4b0984e945ffe2f875e03fb1283f1d620aca85f5afc1f07cf0b81c301dbe85e5bf42ead904c65ae9d353e81a762f4b1b69134b57439f2a53ad7a1f5a5b10551ba55101b416078bdebe57420d3abf7eca4f2a153a4e0abfd786a2831be72493a5652beb02790bf4662a8be1ad4c62886319e409fb5167057ad442fa0142bcaa1eb8530aef783ebdd68585f716acdbba1d840b36f218ba663b9c1d4dc21be1a951ac79e697031e2dbcb81ed51d2c15a7d91186f2df562da094691210b31141f4fb9505e3ab227899128458e79d5bad73a15bafae652368f21ece315da22d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3570bb17176ddb7e3f644576fd78eac0003e6f93":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000153eb5110a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010489873c952c74f4fb83abe3e9e0fe53f3beb6e51ddf8be385b9345e83cdebeac83c1c0752416f4b0984e945ffe2f875e03fb1283f1d620aca85f5afc1f07cf0b81c301dbe85e5bf42ead904c65ae9d353e81a762f4b1b69134b57439f2a53ad7a1f5a5b10551ba55101b416078bdebe57420d3abf7eca4f2a153a4e0abfd786a2831be72493a5652beb02790bf4662a8be1ad4c62886319e409fb5167057ad442fa0142bcaa1eb8530aef783ebdd68585f716acdbba1d840b36f218ba663b9c1d4dc21be1a951ac79e697031e2dbcb81ed51d2c15a7d91186f2df562da094691210b31141f4fb9505e3ab227899128458e79d5bad73a15bafae652368f21ece315da22d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000153eb5110a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010489873c952c74f4fb83abe3e9e0fe53f3beb6e51ddf8be385b9345e83cdebeac83c1c0752416f4b0984e945ffe2f875e03fb1283f1d620aca85f5afc1f07cf0b81c301dbe85e5bf42ead904c65ae9d353e81a762f4b1b69134b57439f2a53ad7a1f5a5b10551ba55101b416078bdebe57420d3abf7eca4f2a153a4e0abfd786a2831be72493a5652beb02790bf4662a8be1ad4c62886319e409fb5167057ad442fa0142bcaa1eb8530aef783ebdd68585f716acdbba1d840b36f218ba663b9c1d4dc21be1a951ac79e697031e2dbcb81ed51d2c15a7d91186f2df562da094691210b31141f4fb9505e3ab227899128458e79d5bad73a15bafae652368f21ece315da22d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3570bb17176ddb7e3f644576fd78eac0003e6f93":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fec298d664d5cce7cf686e9f650e3d374605c3b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fec298d664d5cce7cf686e9f650e3d374605c3b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3570bb17176ddb7e3f644576fd78eac0003e6f93"]
  is: 455933482140
  says: "the Safe holds 455,933 aEthUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x3570bb17176ddb7e3f644576fd78eac0003e6f93"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000006a27c0d49c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c865083c14385c7cd3653f654b64f08aec247edb91db8ffc3bbf474f011f0b1b500ce02e1ee94759e7535427a89b55be10e0b0dd5bf8b310e2e26d1fe8b37f651b7ba5f942e5ecee87cfc6d99cd228b775851233cdd45fcaad39f1432a220e24f510eaad844c84aa1df67033d8a0dc9bef11ec89d690df3a51100a2cfc7b2fb8811b371b613685bbf08371aeb9f737bdda183da8b0e26cbd903270588702c3703af238fb5164b02ebe839a2617422c506f7550bfb622b7d1c0aceac45e6de98971a81c7dc945f01f5510c99dd525b2898e2feade12287e44dc9f3b31274055778515152afa1df7c77c6eba9c022d600007edd0e7ec9ab6bc38342cebe95b779577bdec1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3570bb17176ddb7e3f644576fd78eac0003e6f93":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 455,933 aEthUSDC to a stranger"
  for: [what, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/shares.tsv"
  says: "the owners' share of what this Safe holds now: 65.9%, 76.2% and 40.9%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-7 Safe with seven plain ECDSA owners, no module or guard; simulation sends all 1,459,942 aEthUSDT with four test keys and refuses with the real owners."
  claims: "db3ddf64e5c907583c8151d15fc53a8496a05197c8390a0c70f7f805a1151246"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 455,933 aEthUSDC holding matches the balance and test-run checks; whose mixed follows from the owners' payments and the other payers."
  claims: "64f765193d545fba610b09c5324182da383ccc892045b319815f58ff9b3dd406"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mixed holds: held-today gives owners 66/76/41% of $1.9M, over 1% in all three; 0x9e9c84b0 $34.4M and 0x21525b13 $33.5M reproduce on Etherscan. Singleton 1.3.0, legacy selector."
  claims: "7fc0790b1077a9a9c1ee167e6f613cd5333afb98d7b861fc62c1b39ea6cd0b25"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches the row (0.6586/0.7624/0.4095 = 65.9, 76.2, 40.9%); untied 24-59% under all three, so mixed holds; other-accounts $34.6M equals 33.5+1.1; nothing else changed."
  claims: "56c1547a6c5752a9586a657413b11c0eb916bc1d4d2a3746fba868f33682c583"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,914,339 equals the value tool's figure at the block (was $27 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "7b87f259b97a9e02533a3bdab56ddf8927b64b5740f94049ea27bc54437b47b3"
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,459,942 aEthUSDT and 455,933 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3570bb17176ddb7e3f644576fd78eac0003e6f93#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0x3570bb17176ddb7e3f644576fd78eac0003e6f93) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x3570bb17176ddb7e3f644576fd78eac0003e6f93: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.02 ETH + 1 priced token = $1,914,339, of it $1,914,312 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,459,942 aEthUSDT ($1.5M), 455,933 aEthUSDC ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x9e9c84b0 left $34.4M, and it was an owner before. Other accounts left $34.6M, the largest 0x21525b13 with $33.5M, and nothing shows whose that is. Of what it holds now, 65.9%, 76.2% and 40.9% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` kept: 0xa9457a9e left out of the owners' side, because less than half of the ETH a signer ran the Safe with was theirs (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
