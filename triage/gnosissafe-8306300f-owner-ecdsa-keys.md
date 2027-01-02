---
id: gnosissafe-8306300f-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can take the staked ETH behind Frax's frxETH"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys take the stake behind frxETH; its owners can swap in post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  name: "GnosisSafe"
  project: frax-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8306300ffd616049fd7e4b0354a64da835c1a81c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 65657517
  whose: users
  basis: escrow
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
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getOwners()(address[])"
  is: ["0x381e2495e683868f693aa5b1414f712f21d34b40", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0xc28339c70054bc22255a74e927a0b9e9a475f224", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x381e2495e683868f693aa5b1414f712f21d34b40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc28339c70054bc22255a74e927a0b9e9a475f224"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x8da4e997e051605878c9c0b793c496556eacc2c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "nonce()(uint256)"
  is: 1571
  says: "the Safe has run 1,571 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5e8422345238f34275888049021821e8e08caa1f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8306300ffd616049fd7e4b0354a64da835c1a81c"]
  is: 2207321452976850350293
  says: "the Safe holds 2,207 frxETH"
  for: [what, notes]
- id: taken
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  data: "0x6a7612020000000000000000000000005e8422345238f34275888049021821e8e08caa1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000077a8bd1e97984430d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f0a8bfb382dea0f5eb452f19556e90e0f3e414f27371b5c2a605a5b933a0fc8d07630bb6bd09cd1d95cb32debdec2fa90b76b3c22a8a415824c2b227ae56d7c51c133bb00476bf06bca98ed7926d8f5639f933e7df2bdc9e99acfd9351bc1723d21b43ec76e1e54945d8a8f23f0bbb440e827e91d48f4f8603f1be608fa22b5e031c812adb28109c922bde81378a4484d509a7fe59a3c630cc16fec0eb7390f788984da8b102caa97a03417cddeade73e53c0afb67a8ea333be605797d7cae757e521b1306d2a59ca507af468f0f55ed82be611f0def67202dcf867d31da0c5183146166a72fde1ce1a2318148cf3e138ffed0d9fca001bb048474f000dbf3158ba9721c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8306300ffd616049fd7e4b0354a64da835c1a81c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the frxETH to a stranger"
  for: [what, justification, notes]
- id: refused
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  data: "0x6a7612020000000000000000000000005e8422345238f34275888049021821e8e08caa1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000077a8bd1e97984430d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f0a8bfb382dea0f5eb452f19556e90e0f3e414f27371b5c2a605a5b933a0fc8d07630bb6bd09cd1d95cb32debdec2fa90b76b3c22a8a415824c2b227ae56d7c51c133bb00476bf06bca98ed7926d8f5639f933e7df2bdc9e99acfd9351bc1723d21b43ec76e1e54945d8a8f23f0bbb440e827e91d48f4f8603f1be608fa22b5e031c812adb28109c922bde81378a4484d509a7fe59a3c630cc16fec0eb7390f788984da8b102caa97a03417cddeade73e53c0afb67a8ea333be605797d7cae757e521b1306d2a59ca507af468f0f55ed82be611f0def67202dcf867d31da0c5183146166a72fde1ce1a2318148cf3e138ffed0d9fca001bb048474f000dbf3158ba9721c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  data: "0x6a7612020000000000000000000000005e8422345238f34275888049021821e8e08caa1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000077a8bd1e97984430d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f0a8bfb382dea0f5eb452f19556e90e0f3e414f27371b5c2a605a5b933a0fc8d07630bb6bd09cd1d95cb32debdec2fa90b76b3c22a8a415824c2b227ae56d7c51c133bb00476bf06bca98ed7926d8f5639f933e7df2bdc9e99acfd9351bc1723d21b43ec76e1e54945d8a8f23f0bbb440e827e91d48f4f8603f1be608fa22b5e031c812adb28109c922bde81378a4484d509a7fe59a3c630cc16fec0eb7390f788984da8b102caa97a03417cddeade73e53c0afb67a8ea333be605797d7cae757e521b1306d2a59ca507af468f0f55ed82be611f0def67202dcf867d31da0c5183146166a72fde1ce1a2318148cf3e138ffed0d9fca001bb048474f000dbf3158ba9721c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8306300ffd616049fd7e4b0354a64da835c1a81c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000381e2495e683868f693aa5b1414f712f21d34b40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000381e2495e683868f693aa5b1414f712f21d34b40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/8306300f.tsv"
  says: "the Safe's 1,338 active validators at the block, with 42,826 ETH; the credentials name this Safe"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "four test keys order all 1,338 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, justification, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: merge-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/output.txt"
  says: "four test keys order one of its validators merged into another wallet's validator, and the request goes out"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
- id: minter-frax
  source: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  file: src/OperatorRegistry.sol
  line: 14
  has: 'Frax Finance: https://github.com/FraxFinance'
  says: "the minter's source names Frax Finance as its author"
  for: [project, notes]
- id: minter-token
  call: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  fn: "frxETHToken()(address)"
  is: "0x5e8422345238f34275888049021821e8e08caa1f"
  says: "the minter mints frxETH"
  for: [what, project, whose, notes]
- id: minter-in
  source: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  file: src/frxETHMinter.sol
  line: 70
  has: 'function submitAndDeposit(address recipient) external payable'
  says: "anyone pays ETH into it and gets frxETH"
  for: [what, whose, notes]
- id: minter-credentials
  storage: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  slot: "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b"
  is: "0x0100000000000000000000008306300ffd616049fd7e4b0354a64da835c1a81c"
  says: "the minter sets up every validator with this Safe as its withdrawal address"
  for: [what, whose, justification, notes]
- id: minter-stakes
  source: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  file: src/frxETHMinter.sol
  lines: [148, 150]
  has: 'withdrawalCredential,'
  says: "the minter stakes the ETH with those credentials"
  for: [what, whose, notes]
- id: minter-deposit
  logs: "0x00000000219ab540356cbb839cbe05303d7705fa"
  topic: "0x649bbc62d0e31342afea4e5cd82d4049e7e1ee912fc0889aa790803be39038c5"
  from: 26723369
  to: 26723369
  min: 1
  has: "0100000000000000000000008306300ffd616049fd7e4b0354a64da835c1a81c"
  says: "a validator's deposit in block 26,723,369 carries those credentials"
  for: [what, whose, notes]
- id: minter-deposit-tx
  tx: "0xca4779f90625c197bf6be9684e0ae2c206a66e23f31ac5499b6f36950d6fc058"
  to: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  ok: true
  says: "that deposit is a transaction to the minter"
  for: [whose, notes]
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

This Safe is where the validators behind Frax's frxETH pay out. It obeys four of its seven owners, all ECDSA keys. A quantum attacker who derives four orders their exit, and 42,826 ETH arrives here three to five weeks later. He also takes the 2,207 frxETH it holds.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8306300ffd616049fd7e4b0354a64da835c1a81c#readProxyContract) needs four of its seven owners, none with code.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/8306300f.tsv) pay out to this Safe. On a fork, four test keys in the owners' places order [all 1,338](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

The Safe is also the withdrawal address of 1,409 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this Safe's own take 0.7 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

The Safe can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the Safe. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- `value.usd` is the stake the run orders out, 42,826.24 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The Safe itself holds 17.69 ETH.
- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8306300ffd616049fd7e4b0354a64da835c1a81c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 17.69 ETH + 2 priced tokens = $27,119
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $3,386,031 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: users'. Frax's frxETHMinter, 0xbafa44ef, turns ETH that anyone pays in into frxETH and stakes it on validators whose withdrawal address is this Safe. By Etherscan's list it has made 2,298 deposits, 73,536 ETH in all, so the stake that is left is what frxETH's holders paid in. The validators' record shows the same address in the credentials of all 1,338 active ones (validators). No other card counts this ETH.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the validators' stake added (#6709).
- 2027-01-01: the minter of frxETH names this Safe as its validators' withdrawal address, so `whose` is the users; the title and the front say it (#6610).
