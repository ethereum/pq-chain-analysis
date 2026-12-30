---
id: gnosissafe-86aa8cbd-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86aa8cbd3752104ed4da624be502a3b192239cd6#code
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
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  fn: "getOwners()(address[])"
  is: ["0x6f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99", "0x8ceff3ce4441ead7ff35bd10216d574988298167", "0x44f505daca14a802248d6b5d577689461ded987c", "0x8abeec8b1ffbd301cf6cb7d4a599314ca869999a", "0x50cad885018fddc20bd7405d07b0dd6f9800aec9"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8ceff3ce4441ead7ff35bd10216d574988298167"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x44f505daca14a802248d6b5d577689461ded987c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8abeec8b1ffbd301cf6cb7d4a599314ca869999a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x50cad885018fddc20bd7405d07b0dd6f9800aec9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  fn: "nonce()(uint256)"
  is: 900
  says: "the Safe has run 900 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x86aa8cbd3752104ed4da624be502a3b192239cd6"]
  is: 1899200000000000000000000
  says: "the Safe holds 1,899,200 senRLUSDv2"
  for: [what, evidence-3]
- id: taken
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001922bd69ac725330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c8319df0b0c1af5ed91d23ca81967bd7778df8c3506764788f9934b5dbaf10b64576e6f1a52cd1b1b2124986b576d8b591a5f4769f52e645eb87153d1ff2d271c4721bcde64c0c065a0b6e99095afa0a275ae820b1d1b90c9f074e9266eef15a6182b67fff92e1de380f6d5a576e677bfc497b03e78ce4aa38ddbcf169abdfeb61b01c09b8c3d51c8f605bcb2fbd8835215a705023be39d1c5e7bb43833781846062a1e8445a3edb8924d6b087c8b12efbdf4feee3513371d7eefe70a04cf9d03a71c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x86aa8cbd3752104ed4da624be502a3b192239cd6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the senRLUSDv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001922bd69ac725330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c8319df0b0c1af5ed91d23ca81967bd7778df8c3506764788f9934b5dbaf10b64576e6f1a52cd1b1b2124986b576d8b591a5f4769f52e645eb87153d1ff2d271c4721bcde64c0c065a0b6e99095afa0a275ae820b1d1b90c9f074e9266eef15a6182b67fff92e1de380f6d5a576e677bfc497b03e78ce4aa38ddbcf169abdfeb61b01c09b8c3d51c8f605bcb2fbd8835215a705023be39d1c5e7bb43833781846062a1e8445a3edb8924d6b087c8b12efbdf4feee3513371d7eefe70a04cf9d03a71c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001922bd69ac725330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c8319df0b0c1af5ed91d23ca81967bd7778df8c3506764788f9934b5dbaf10b64576e6f1a52cd1b1b2124986b576d8b591a5f4769f52e645eb87153d1ff2d271c4721bcde64c0c065a0b6e99095afa0a275ae820b1d1b90c9f074e9266eef15a6182b67fff92e1de380f6d5a576e677bfc497b03e78ce4aa38ddbcf169abdfeb61b01c09b8c3d51c8f605bcb2fbd8835215a705023be39d1c5e7bb43833781846062a1e8445a3edb8924d6b087c8b12efbdf4feee3513371d7eefe70a04cf9d03a71c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x86aa8cbd3752104ed4da624be502a3b192239cd6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x86aa8cbd3752104ed4da624be502a3b192239cd6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99", "0x00000000000000000000000086aa8cbd3752104ed4da624be502a3b192239cd6"]
  from: 26251058
  to: 26251058
  min: 1
  has: "000000000000000000000000000000000000000000000000000000003b9aca00"
  says: "owner 0x6f4e5e2b paid 10.00 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99", "0x00000000000000000000000086aa8cbd3752104ed4da624be502a3b192239cd6"]
  from: 26183817
  to: 26183817
  min: 1
  has: "000000000000000000000000000000000000000000000000000000003b9aca00"
  says: "owner 0x6f4e5e2b paid 10.00 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99", "0x00000000000000000000000086aa8cbd3752104ed4da624be502a3b192239cd6"]
  from: 25809171
  to: 25809171
  min: 1
  has: "000000000000000000000000000000000000000000000000000000002faf0800"
  says: "owner 0x6f4e5e2b paid 8.00 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x83f20f44975d03b1b09e64809b757c47f942beea"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008ceff3ce4441ead7ff35bd10216d574988298167", "0x00000000000000000000000086aa8cbd3752104ed4da624be502a3b192239cd6"]
  from: 20832060
  to: 20832060
  min: 1
  has: "00000000000000000000000000000000000000000000414bafdedbaeb3380000"
  says: "owner 0x8ceff3ce paid 308,350 sDAI into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000044f505daca14a802248d6b5d577689461ded987c", "0x00000000000000000000000086aa8cbd3752104ed4da624be502a3b192239cd6"]
  from: 21617028
  to: 21617028
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005395cd1301"
  says: "owner 0x44f505da paid 358,996 aEthUSDC into the Safe"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,899,200 senRLUSDv2.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x86aa8cbd3752104ed4da624be502a3b192239cd6#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [senRLUSDv2](https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf?a=0x86aa8cbd3752104ed4da624be502a3b192239cd6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x86aa8cbd3752104ed4da624be502a3b192239cd6: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,935,827 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x6f4e5e2b paid in 28.00 WBTC, owner 0x8ceff3ce paid in 308,350 sDAI and owner 0x44f505da paid in 358,996 aEthUSDC (checks paid-by-owner). At the block's prices that is worth about $2.1M, more than the $1.9M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
