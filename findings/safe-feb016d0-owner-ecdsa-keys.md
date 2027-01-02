---
id: safe-feb016d0-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfeb016d0d14ac0fa6d69199608b0776d007203b2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 30515090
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
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "getOwners()(address[])"
  is: ["0x38198e5b5bc3134e4137ce4f1459684e3d37da67", "0xd8da6bf26964af9d7eed9e03e53415d37aa96045", "0x220866b1a2219f40e72f5c628b65d54268ca3a9d", "0x399f01169cf5002bc98bff2e8b5d525424271a74"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x38198e5b5bc3134e4137ce4f1459684e3d37da67"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd8da6bf26964af9d7eed9e03e53415d37aa96045"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x220866b1a2219f40e72f5c628b65d54268ca3a9d"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x399f01169cf5002bc98bff2e8b5d525424271a74"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3-need
  call: "0x220866b1a2219f40e72f5c628b65d54268ca3a9d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "nonce()(uint256)"
  is: 116
  says: "the Safe has run 116 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe1753f2e00940cc31213dd92013cf019dfe4ca1d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb016d0d14ac0fa6d69199608b0776d007203b2"]
  is: 11534185560072420475253236
  says: "the Safe holds 11,534,186 sGho"
  for: [what, evidence-3]
- id: taken
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000098a7573bd17ae6aefb1f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082da95516370214539414c63d483d83c049026aa44177a0d18756b57873ed341f10b10cb38e43e2aef67ff88c8a61766f8efa3ec1cf4b547e5c77840e925abff601be367af1a26e65d930053a9cdf7c98e680eb8276f4604ff6851b2d3caa263552e624a1623c4b26b6c83de4a0eafe7b90b1eb0ac5463c21425c7bd50821dc7a76c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb016d0d14ac0fa6d69199608b0776d007203b2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sGho to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000098a7573bd17ae6aefb1f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082da95516370214539414c63d483d83c049026aa44177a0d18756b57873ed341f10b10cb38e43e2aef67ff88c8a61766f8efa3ec1cf4b547e5c77840e925abff601be367af1a26e65d930053a9cdf7c98e680eb8276f4604ff6851b2d3caa263552e624a1623c4b26b6c83de4a0eafe7b90b1eb0ac5463c21425c7bd50821dc7a76c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000098a7573bd17ae6aefb1f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082da95516370214539414c63d483d83c049026aa44177a0d18756b57873ed341f10b10cb38e43e2aef67ff88c8a61766f8efa3ec1cf4b547e5c77840e925abff601be367af1a26e65d930053a9cdf7c98e680eb8276f4604ff6851b2d3caa263552e624a1623c4b26b6c83de4a0eafe7b90b1eb0ac5463c21425c7bd50821dc7a76c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb016d0d14ac0fa6d69199608b0776d007203b2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000038198e5b5bc3134e4137ce4f1459684e3d37da67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000038198e5b5bc3134e4137ce4f1459684e3d37da67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xec4ef66d4fceeba34abb4de69db391bc5476ccc8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb016d0d14ac0fa6d69199608b0776d007203b2"]
  is: 10058531828065390054512122
  says: "the Safe holds 10,058,532 aEthUSDtb"
  for: [what, notes]
- id: taken-2
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  data: "0x6a761202000000000000000000000000ec4ef66d4fceeba34abb4de69db391bc5476ccc80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000851fa1a5e37d6afaa95fa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828fefad7b11685937388d9aa4e6bbc14ffb3f9504ccc14d19cae8e58efb30bacd674e0c07842e2111ccade1e6d2fcc75a52f4c5667ed4fff4945cafe1241920a61c16ec7d938da310616aa7f21d201a2478cae9f11f767391398055bf75a6355a7611a54c2839d93a24f6af8d6dafb61c30da5660e0ed2c91c4a5b323f4e95dce071b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb016d0d14ac0fa6d69199608b0776d007203b2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 10,058,532 aEthUSDtb to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb016d0d14ac0fa6d69199608b0776d007203b2"]
  is: 3570865003724
  says: "the Safe holds 3,570,865 aEthEURC"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 Safe: two plain keys, a 7702-delegated key, a Safe owner; no module/guard; two test keys take all sGho, real owners refused; swap-run ok. MEDIUM; `operator` uncontradicted."
  claims: "170bf974ffd5ae909e59539f8376e0a3e28b54be081451e21a0e3ecb0e1ed8c7"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sGho $11.85M (rate 1.0276), 10,058,532 aEthUSDtb $10.06M, 3,570,865 aEthEURC $3.79M (EUR/USD 1.0627) match the node; no Aave/Spark debt; the run moves all aEthUSDtb; checks hold."
  claims: "d934b9921074b6a89ba6f89c43c6d05fab08ab1bd2cd68688eb636557774763a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mixed follows: 0x1db3439a sent owner 0x399f0116 0.1 ETH, after 0.05 from owner 0xd8da6bf2: 67% proportional, ~9% newest-first (balance 0.05), so it doesn't count; owners paid $29.7M of $31M."
  claims: "02645f3b6f5bdafcf64b519dfe981c47b4ca0b3c19cdb4114473ee10875e8ed1"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $30,515,090 (was $55,987), equal to the file: $30,459,103 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "d76f2e0c09f996e681b002dc8e7a453e8158addec526fd24f6e878aa75a23d31"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. Three owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take all it holds, above all 11,534,186 sGho, 10,058,532 aEthUSDtb and 3,570,865 aEthEURC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfeb016d0d14ac0fa6d69199608b0776d007203b2#readProxyContract) needs two of its four owners; three are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [sGho](https://etherscan.io/address/0xe1753f2e00940cc31213dd92013cf019dfe4ca1d?a=0xfeb016d0d14ac0fa6d69199608b0776d007203b2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- Sourcify for 0xfeb016d0d14ac0fa6d69199608b0776d007203b2: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.15 ETH + 2 priced tokens = $30,515,090, of it $30,459,103 on deposit, net of debt
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 11,534,186 sGho ($11.8M), 10,058,532 aEthUSDtb ($10.1M), 3,570,865 aEthEURC ($3.8M), 3,725,364 aEthPYUSD ($3.7M), 1,009,663 aEthLUSD ($1.0M), 388,138 svZCHF ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $29.7M and took out $3k. 0x1db3439a left $1.2M. It had sent an owner 0.1 ETH, but nothing shows that this was most of what the owner ran the Safe with, or whose the $1.2M is. Other accounts left $158k. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` operator to mixed: one payer isn't tied to an owner by the census's rulings on #6753 and #6921.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
