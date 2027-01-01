---
id: gnosissafe-ac928c1d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-10 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac928c1d44d5d5a7cafc52a863ba9979254d93c2#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3521239
  whose:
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
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  fn: "getOwners()(address[])"
  is: ["0xf445e5007799188439471fa11f314b0ef0ca5122", "0xa2c9d4b732836a0818591477a1a19b0ad77a1b13", "0xfb5574f2b52915531c622a42ef88536b475079df", "0x6aa021d33fd365224e785698182d3de2f1adbc0a", "0x398958a7ac9ce9e7adf1126f6d54eeea56e0b1d2", "0x00ad7f7240ea8a38e70ac033181eb6149537bbf8", "0xf874b180b740d8a7f4a0f8c66ecc080d7e59b515", "0x162a4be27c1f5989f42e9b02704ea38b8ad12813", "0xafa68c587ee9f46cb58689f4f2ce9da75077dfc4", "0x85367479973cd51984059fce93088f24c3a4f3e8"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf445e5007799188439471fa11f314b0ef0ca5122"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa2c9d4b732836a0818591477a1a19b0ad77a1b13"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfb5574f2b52915531c622a42ef88536b475079df"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6aa021d33fd365224e785698182d3de2f1adbc0a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x398958a7ac9ce9e7adf1126f6d54eeea56e0b1d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x00ad7f7240ea8a38e70ac033181eb6149537bbf8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xf874b180b740d8a7f4a0f8c66ecc080d7e59b515"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x162a4be27c1f5989f42e9b02704ea38b8ad12813"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xafa68c587ee9f46cb58689f4f2ce9da75077dfc4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x85367479973cd51984059fce93088f24c3a4f3e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  fn: "nonce()(uint256)"
  is: 50
  says: "the Safe has run 50 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"]
  is: 3177171250870
  says: "the Safe holds 3,177,171 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002e3be29eeb60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34837ad7cb208ea3004826c0fe0cd0a1c21ac9f74f48934595c3b7f36c56c9f7d4bc1f2b34a7c33e12f0952f6f2a448d1a8b45906c5e6b1cc311196ec7cbbd3ce1bb0b443abd343bfae1716fdbe101c016d554e265fbc1325584bd422f7a76d1f25004b693260d42dde1b0bb218f1f16e7ed35eec879e307b26cb078dd9864187e21c0805c5498686d7075209bd205af794986e256591c22d10308f778ee2f6b9236f4f61017f4de22a6b5a7a2dce3fa94612274509147985a54c7a79b2fee568e9ea1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002e3be29eeb60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34837ad7cb208ea3004826c0fe0cd0a1c21ac9f74f48934595c3b7f36c56c9f7d4bc1f2b34a7c33e12f0952f6f2a448d1a8b45906c5e6b1cc311196ec7cbbd3ce1bb0b443abd343bfae1716fdbe101c016d554e265fbc1325584bd422f7a76d1f25004b693260d42dde1b0bb218f1f16e7ed35eec879e307b26cb078dd9864187e21c0805c5498686d7075209bd205af794986e256591c22d10308f778ee2f6b9236f4f61017f4de22a6b5a7a2dce3fa94612274509147985a54c7a79b2fee568e9ea1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002e3be29eeb60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34837ad7cb208ea3004826c0fe0cd0a1c21ac9f74f48934595c3b7f36c56c9f7d4bc1f2b34a7c33e12f0952f6f2a448d1a8b45906c5e6b1cc311196ec7cbbd3ce1bb0b443abd343bfae1716fdbe101c016d554e265fbc1325584bd422f7a76d1f25004b693260d42dde1b0bb218f1f16e7ed35eec879e307b26cb078dd9864187e21c0805c5498686d7075209bd205af794986e256591c22d10308f778ee2f6b9236f4f61017f4de22a6b5a7a2dce3fa94612274509147985a54c7a79b2fee568e9ea1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f445e5007799188439471fa11f314b0ef0ca5122000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xac928c1d44d5d5a7cafc52a863ba9979254d93c2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f445e5007799188439471fa11f314b0ef0ca5122000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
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

This Safe runs any transaction that three of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,177,171 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xac928c1d44d5d5a7cafc52a863ba9979254d93c2#readProxyContract) needs three of its ten owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xac928c1d44d5d5a7cafc52a863ba9979254d93c2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xac928c1d44d5d5a7cafc52a863ba9979254d93c2: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 225.54 ETH + 4 priced tokens = $3,521,239
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $3.2M, ETH $347k; $3.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $4.2M and took out $5.9M, 0xfb5574f2 the most. No owner was ever removed. $3.7M of the $4.2M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x4aa42145, so it doesn't count as the owners'. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xae2d4617 ($9.3M), 0xdfd5293d ($4.6M), 0x89e51fa8 ($3.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
