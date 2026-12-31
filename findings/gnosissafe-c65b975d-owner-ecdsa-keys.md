---
id: gnosissafe-c65b975d-owner-ecdsa-keys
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
  address: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc65b975d471d33a83a746bb69fd72a84b57adb93#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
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
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  fn: "getOwners()(address[])"
  is: ["0x247cbaf6b8f07e1af097de133248024f64bbb342"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x247cbaf6b8f07e1af097de133248024f64bbb342"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  fn: "nonce()(uint256)"
  is: 190
  says: "the Safe has run 190 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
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
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc65b975d471d33a83a746bb69fd72a84b57adb93"]
  is: 2164672757
  says: "the Safe holds 21.65 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000002041923d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004156ca3ac34e684456f4127d39a95b1ecbd25d05fc38b06916e675d10bf1634c077e9aff3e13c80e683b8a9fa423399b929d09dac553c0a0b68a001bb75fcd74f61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc65b975d471d33a83a746bb69fd72a84b57adb93":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 5.41 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000002041923d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004156ca3ac34e684456f4127d39a95b1ecbd25d05fc38b06916e675d10bf1634c077e9aff3e13c80e683b8a9fa423399b929d09dac553c0a0b68a001bb75fcd74f61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc65b975d471d33a83a746bb69fd72a84b57adb93"]
  is: [103602820686727, 64698224101237, 19220060655011, 8500, 8100, 1361125422019647643]
  says: "Aave counts $1.0M of this Safe's deposits and $0.6M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342", "0x000000000000000000000000c65b975d471d33a83a746bb69fd72a84b57adb93"]
  from: 24412276
  to: 24412276
  min: 1
  has: "000000000000000000000000000000000000000000000000000000000c9ab28a"
  says: "owner 0x247cbaf6 paid 2.11 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342", "0x000000000000000000000000c65b975d471d33a83a746bb69fd72a84b57adb93"]
  from: 24900379
  to: 24900379
  min: 1
  has: "000000000000000000000000000000000000000000000000000000000b8206f3"
  says: "owner 0x247cbaf6 paid 1.93 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342", "0x000000000000000000000000c65b975d471d33a83a746bb69fd72a84b57adb93"]
  from: 24399022
  to: 24399022
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000008959120"
  says: "owner 0x247cbaf6 paid 1.44 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342", "0x000000000000000000000000c65b975d471d33a83a746bb69fd72a84b57adb93"]
  from: 24412600
  to: 24412600
  min: 1
  has: "00000000000000000000000000000000000000000000000000000000085e416c"
  says: "owner 0x247cbaf6 paid 1.40 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000247cbaf6b8f07e1af097de133248024f64bbb342", "0x000000000000000000000000c65b975d471d33a83a746bb69fd72a84b57adb93"]
  from: 24400989
  to: 24400989
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000005fbc29b"
  says: "owner 0x247cbaf6 paid 1.00 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  tx: "0x0ea1c957aec90c8b941979e25381d22132b4491a739078b9847ef7ca6b3596de"
  to: "0xc65b975d471d33a83a746bb69fd72a84b57adb93"
  ok: true
  says: "owner 0x247cbaf6 paid 2.50 ETH into the Safe with this transaction"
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
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, plain key; DeFi Saver module enabled, `module-off` ok; take, refused, swap-run ok; Aave $1.04M/$0.65M matches. Module route: registry owner Safe, threshold 3. MEDIUM; `operator` fits."
  claims: "6f5e0f7ca9dca39d8fc1cb4a0efc1e1adcc419ef35534b3389a9185fd736e0c9"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 21.65 aEthWBTC, less the $0.6M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc65b975d471d33a83a746bb69fd72a84b57adb93#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 5.41 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xc65b975d471d33a83a746bb69fd72a84b57adb93) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc65b975d471d33a83a746bb69fd72a84b57adb93: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,036,028 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.0M of deposits against $0.6M of debt, so $0.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x247cbaf6 paid in 7.89 WBTC and 2.50 ETH (checks paid-by-owner). At the block's prices that is worth about $383k, about as much as the $389k the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
