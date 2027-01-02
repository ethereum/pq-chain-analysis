---
id: gnosissafe-9284205b-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9284205bb73efd293e310b12a37788114a7724a9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9284205bb73efd293e310b12a37788114a7724a9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2438836
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap the owner for a post-quantum signer contract."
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
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getOwners()(address[])"
  is: ["0x18a27db4c8053c436efe2549182580ad5ea92664"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x18a27db4c8053c436efe2549182580ad5ea92664"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x9284205bb73efd293e310b12a37788114a7724a9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "nonce()(uint256)"
  is: 592
  says: "the Safe has run 592 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"
  is: empty
  says: "0xbdf6f43e has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "owner()(address)"
  is: "0x9284205bb73efd293e310b12a37788114a7724a9"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  fn: "target()(address)"
  is: "0x9284205bb73efd293e310b12a37788114a7724a9"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  data: "0x468721a7000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xbdf6f43ee3adfa4b7bb21d940a6455f7ddb59cca"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xbdf6f43e can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xa1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  data: "0x468721a7000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1eb95d7f36b20b3965c3ccd524dd0e6de05269a"
  from: "0x9284205bb73efd293e310b12a37788114a7724a9"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x9284205bb73efd293e310b12a37788114a7724a9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9284205bb73efd293e310b12a37788114a7724a9"]
  is: 797812372084691522364430
  says: "the Safe holds 797,812 senPYUSDPRIMEv2"
  for: [what, evidence-3]
- id: taken
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a8f17ecf6beb41dd240e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e76c76d9c55af68f6a35aed998893e28a8d1f00174f110f2068beacbfdbbfd2e4c39739e433cc5311b267212c542d8c1a7e325c11e5a1556a1e73c75a504ccd81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9284205bb73efd293e310b12a37788114a7724a9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the senPYUSDPRIMEv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a8f17ecf6beb41dd240e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e76c76d9c55af68f6a35aed998893e28a8d1f00174f110f2068beacbfdbbfd2e4c39739e433cc5311b267212c542d8c1a7e325c11e5a1556a1e73c75a504ccd81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018a27db4c8053c436efe2549182580ad5ea92664000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9284205bb73efd293e310b12a37788114a7724a9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018a27db4c8053c436efe2549182580ad5ea92664000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x4e41488c19cd35eb4de3083fc3e204854c75c86a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9284205bb73efd293e310b12a37788114a7724a9"]
  is: 5441005026532193709244052
  says: "the Safe holds 5,441,005 USDS staked in 0x4e41488c"
  for: [what, notes]
- id: taken-2
  call: "0x9284205bb73efd293e310b12a37788114a7724a9"
  data: "0x6a7612020000000000000000000000004e41488c19cd35eb4de3083fc3e204854c75c86a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000242e1a7d4d00000000000000000000000000000000000000000004802d79382ee6a8babe94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f8441f1499e1509b7fe519c5a8212a3321b5a82403a521afd40f44e3e671ea174e3b53d3bf45af188e0de8b11f39fa46ff112dcdbf91ce4eb6ab444a1dea9b9e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9284205bb73efd293e310b12a37788114a7724a9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also take 5,441,005 USDS out of the staking contract"
  for: [what, notes]
- id: holds-3-owner2
  call: "0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3"
  fn: "ownerUrns(address,uint256)(address)"
  args: ["0x9284205bb73efd293e310b12a37788114a7724a9", 2]
  is: "0xd603bc847fb67533aa5e21e7a1770e51a5958a02"
  says: "this is the Safe's account in Sky's staking contract"
  for: [what, notes]
- id: holds-3-2
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "urns(bytes32,address)(uint256,uint256)"
  args: ["0x4c534556322d534b592d41000000000000000000000000000000000000000000", "0xd603bc847fb67533aa5e21e7a1770e51a5958a02"]
  is: [17518366850713221761715604, 0]
  says: "it holds 17,518,367 SKY"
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
  note: "tools/verify_card.py, another model, from --prepare: Front holds: USDS staked $5.4M and senPYUSD $1.63M (convertToAssets) lead; stSPK is ~$0.3M, Uniswap v4 $0.32M. 28-day delay module checked; take, refused, swap-run ok. MEDIUM; `mixed` fits."
  claims: "5e62408295e4fc2dbb86f627de12188321a1fc96db64e911ad9adcf3405ae762"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,438,836 equals the value tool's figure at the block (was $494,546 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "2053c958a80ac65c49c67cab22f6561dc9cb63099c3a77c387e00f88c1a5b4d6"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 5,441,005 USDS staked in 0x4e41488c and 797,812 senPYUSDPRIMEv2. One more key can queue any transaction in its delay module; it runs after 28 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9284205bb73efd293e310b12a37788114a7724a9#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [senPYUSDPRIMEv2](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd?a=0x9284205bb73efd293e310b12a37788114a7724a9) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9284205bb73efd293e310b12a37788114a7724a9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 8 priced tokens = $2,438,836, of it $1,944,290 on deposit, net of debt
- Delay module 0xa1eb95d7: one more key can queue any transaction. It waits 28 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 5,441,005 USDS staked in 0x4e41488c ($5.4M), 797,812 senPYUSDPRIMEv2 ($1.6M), 17,518,367 SKY staked with Sky ($0.8M), Uniswap positions worth $0.3M ($0.3M), 284,350 ynRWAx ($0.3M), 201 stETH ($0.3M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $10.4M and took out $1.1M. 0x7404beca left $1.2M and 0x09b69644 left $32k, and each had sent ETH to an owner who then ran the Safe. Other accounts left $2.4M, the largest 0xee7ae85f with $1.0M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
