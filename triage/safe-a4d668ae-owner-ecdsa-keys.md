---
id: safe-a4d668ae-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4d668ae66351f56784455f20ea9d139893ecd72#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 847298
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  fn: "getOwners()(address[])"
  is: ["0xf90672a6bd205f2e2b1ab2a38160feba837275b6", "0x256993e7566032e691ba8f2dc15337b08f8467df", "0xfadca483a748d74e4c046d03d33106d876234807", "0xc9b9e6da67d6ebffb93ea6e4e8978b82254155c3", "0xdaa71db52ccdb0e4fe16d0a21af488a20695f114"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf90672a6bd205f2e2b1ab2a38160feba837275b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x256993e7566032e691ba8f2dc15337b08f8467df"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfadca483a748d74e4c046d03d33106d876234807"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc9b9e6da67d6ebffb93ea6e4e8978b82254155c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdaa71db52ccdb0e4fe16d0a21af488a20695f114"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  fn: "nonce()(uint256)"
  is: 38
  says: "the Safe has run 38 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4d668ae66351f56784455f20ea9d139893ecd72"]
  is: 1307722180
  says: "the Safe holds 13.08 cbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004df241c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30a55b4de8bc92e81ec60c75ae358bddb4bcd19bc537d6ed96abb3dbe5a39ff193f0bda4c052036e9252b7c69bee89f9753a6a2f33f1c418cd96f3bbf203818ed1b97b6f08ad78e1bc6da03f34a5f0cb2900164b089ec5551610d298ce3e19aee2c559de18493bc0e1111d7c8c4b8bfb2d6ddf23f5f60b8a04d9e808c1a95d20ad11bd2af5dbdce34e245a8940a41b9745023f0f95a4a20f1ce7bd6026732f5b28a3b6a88925f19a49e203cf02e03df3c2ad90655595f8c0f85e18b0fbf41a740d2961b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4d668ae66351f56784455f20ea9d139893ecd72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the cbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004df241c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30a55b4de8bc92e81ec60c75ae358bddb4bcd19bc537d6ed96abb3dbe5a39ff193f0bda4c052036e9252b7c69bee89f9753a6a2f33f1c418cd96f3bbf203818ed1b97b6f08ad78e1bc6da03f34a5f0cb2900164b089ec5551610d298ce3e19aee2c559de18493bc0e1111d7c8c4b8bfb2d6ddf23f5f60b8a04d9e808c1a95d20ad11bd2af5dbdce34e245a8940a41b9745023f0f95a4a20f1ce7bd6026732f5b28a3b6a88925f19a49e203cf02e03df3c2ad90655595f8c0f85e18b0fbf41a740d2961b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004df241c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30a55b4de8bc92e81ec60c75ae358bddb4bcd19bc537d6ed96abb3dbe5a39ff193f0bda4c052036e9252b7c69bee89f9753a6a2f33f1c418cd96f3bbf203818ed1b97b6f08ad78e1bc6da03f34a5f0cb2900164b089ec5551610d298ce3e19aee2c559de18493bc0e1111d7c8c4b8bfb2d6ddf23f5f60b8a04d9e808c1a95d20ad11bd2af5dbdce34e245a8940a41b9745023f0f95a4a20f1ce7bd6026732f5b28a3b6a88925f19a49e203cf02e03df3c2ad90655595f8c0f85e18b0fbf41a740d2961b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4d668ae66351f56784455f20ea9d139893ecd72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f90672a6bd205f2e2b1ab2a38160feba837275b6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa4d668ae66351f56784455f20ea9d139893ecd72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f90672a6bd205f2e2b1ab2a38160feba837275b6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4d668ae66351f56784455f20ea9d139893ecd72"]
  is: 171451324460000000000000
  says: "and 171,451 MORPHO"
  for: [what, notes]
- id: morpho
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe7e9694b754c4d4f7e21faf7223f6fa71abaeb10296a4c43a54a7977149687d2", "0xa4d668ae66351f56784455f20ea9d139893ecd72"]
  is: [0, 525989467098543278, 624502871950863241754]
  says: "it has 625 wstETH pledged at Morpho, against shares of a USDT debt"
  for: [what, notes]
- id: morpho-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0xe7e9694b754c4d4f7e21faf7223f6fa71abaeb10296a4c43a54a7977149687d2"]
  is: [113664250896736, 99402111186588495784, 92308450059586, 79101364300722921309, 1798595711, 0]
  says: "those shares are 613,811 USDT of the market's debt"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 625 wstETH pledged at Morpho against a debt of 613,811 USDT, 13.08 cbBTC and 171,451 MORPHO.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa4d668ae66351f56784455f20ea9d139893ecd72#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [cbBTC](https://etherscan.io/address/0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf?a=0xa4d668ae66351f56784455f20ea9d139893ecd72) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xa4d668ae66351f56784455f20ea9d139893ecd72: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 8 priced tokens = $847,298, of it $52 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: morpho collateral wstETH $1.2M, cbBTC $630k, MORPHO $251k, stkAAVE $145k, AAVE $117k, USDT $100k; $2.4M in all. It owes $613k (morpho debt USDT). `value.usd` counts only ETH and the tokens our tool prices, so it leaves out MORPHO ($251k), stkAAVE ($145k) and the position at Morpho: $1.2M pledged, $613k owed.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
