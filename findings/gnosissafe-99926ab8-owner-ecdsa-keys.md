---
id: gnosissafe-99926ab8-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99926ab8e1b589500ae87977632f13cf7f70f242#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 32628225
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap the owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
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
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  fn: "getOwners()(address[])"
  is: ["0x54d250405d22e858d125ce2c1affc7d73afe6029"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x54d250405d22e858d125ce2c1affc7d73afe6029"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  fn: "nonce()(uint256)"
  is: 283
  says: "the Safe has run 283 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7407974ddbf539e552f1d051e44573090912cc3d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the contract of DeFi Saver's automation"
  for: [what, action, notes]
- id: module-executor
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys the executor that DeFi Saver's registry names"
  for: [what, action, notes]
- id: module-runs
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe.Operation.DelegateCall"
  says: "the module runs any code that executor names, as this Safe"
  for: [what, action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "DeFi Saver's owner Safe can put another executor in the registry"
  for: [what, action, notes]
- id: registry-need
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three of its owners"
  for: [what, action, notes]
- id: module-off
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99926ab8e1b589500ae87977632f13cf7f70f242"]
  is: 25085893725260730415571
  says: "the Safe holds 25,086 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000153fa2d7217419d4e74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d258d26c2f1099d7a5de520c4afc011f22d1d82420dd4d1c9afddaf3ecd5f5ed7edc42174f112c6cffd612438b962e1bc5d5148ad52b7755f7e397ecc6c929fd1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x99926ab8e1b589500ae87977632f13cf7f70f242":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 6,271 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000153fa2d7217419d4e74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d258d26c2f1099d7a5de520c4afc011f22d1d82420dd4d1c9afddaf3ecd5f5ed7edc42174f112c6cffd612438b962e1bc5d5148ad52b7755f7e397ecc6c929fd1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000054d250405d22e858d125ce2c1affc7d73afe6029000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000054d250405d22e858d125ce2c1affc7d73afe6029000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x99926ab8e1b589500ae87977632f13cf7f70f242"]
  is: [5430227299077008, 3241543252183069, 1109154859837429, 8312, 8012, 1392518253781597156]
  says: "Aave counts $54.3M of this Safe's deposits and $32.4M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x99926ab8e1b589500ae87977632f13cf7f70f242"]
  is: [2910263370757655, 1832377200439358, 641346664704649, 8600, 8500, 1365890439070879134]
  says: "Spark counts $29.1M of this Safe's deposits and $18.3M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  tx: "0xf8beddb3b5beaf9ca2a7e19d1355ea9cfb0be75a11bc93518b4739a8eadd2da8"
  to: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  ok: true
  says: "owner 0x54d25040 paid 20,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: paid-by-owner-2
  tx: "0x8e19b3279d2b629c5959fadb3c211f3b557cbcd948c2476b6e93204cf62161f1"
  to: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  ok: true
  says: "owner 0x54d25040 paid 20,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: holds-2
  call: "0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99926ab8e1b589500ae87977632f13cf7f70f242"]
  is: 18982689780403606015413
  says: "the Safe holds 18,983 spWETH"
  for: [what, notes]
- id: taken-2
  call: "0x99926ab8e1b589500ae87977632f13cf7f70f242"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000101436f692b46b3936d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041733bd29f8a0f1181bcb0de2a2e8b4e482fd3b1ffd86dc62d0ae431b8aaee5b5a5adf956f6119ea2753bc09aaf2a633779c4e3c2dca5061667b8eddb8d4f8d5d71b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x99926ab8e1b589500ae87977632f13cf7f70f242":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 4,746 spWETH to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99926ab8e1b589500ae87977632f13cf7f70f242"]
  is: 9282826161880650067827
  says: "the Safe holds 9,283 aEthweETH"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: its one owner, a 7702-delegated ECDSA key, no guard; one test key moves 6,271 aEthWETH, refused without it; whole life read: 7.6% came through the owner from private accounts, so mixed"
  claims: "33912c51f61deccc92886c75a0afe4ec91a0bcbfada1c3d91498f4001af337cc"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aEthWETH $38.5M, spWETH 18,983 ($29.1M), aEthweETH 9,283 ($15.8M at feed 1.1106 x ETH) match the node; debts $32.4M Aave, $18.3M Spark match; they sum to the card's $83.4M."
  claims: "cc51fa2b3652de96fc2b500393d04589a8b00ce735d9abe073da939f80dc32f3"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $32,628,225 equals the tool's figure (verify --value, deposits net of debt); Aave $54.3M-$32.4M plus Spark $29.1M-$18.3M gives $32.7M; changed sentences match; nothing else changed."
  claims: "570332d06d47bd8e10c891cc953c1d9cf8cf22f584a1754183564850dcbe36ed"
related: []
---

## What happens

This Safe obeys one ECDSA key. A quantum attacker who derives it can take what it holds, above all 25,086 aEthWETH, 18,983 spWETH and 9,283 aEthweETH, less $32.4M owed to Aave and $18.3M to Spark. DeFi Saver's module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x99926ab8e1b589500ae87977632f13cf7f70f242#readProxyContract) needs its one owner, a key with an EIP-7702 delegation.
- In a simulation, one test key in the owner's place makes the Safe send 6,271 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x99926ab8e1b589500ae87977632f13cf7f70f242) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Sourcify and Etherscan (a Similar Match only) for 0x99926ab8e1b589500ae87977632f13cf7f70f242: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $32,628,225, of it $32,628,225 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 25,086 aEthWETH ($38.5M), 18,983 spWETH ($29.1M), 9,283 aEthweETH ($15.8M). It owes $32.4M to Aave and $18.3M to Spark. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $54.3M of deposits against $32.4M of debt, so $21.9M there is the Safe's own.
- Spark counts $29.1M of deposits against $18.3M of debt, so $10.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions, which show what a protocol pays straight to the owner. Only the owner paid in: $924M at Aave's prices at the block, of which $862M went back out. But up to $70M of it, 7.6%, had just come to the owner from three private accounts that had sent it no ETH before it ran the Safe: 0xf4bbd340, 0x604949b5 and 0xb0850a75. Nothing shows that part to be the owner's. So `whose` is mixed.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and corrected `whose` from operator to mixed, by the census's rulings there.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
