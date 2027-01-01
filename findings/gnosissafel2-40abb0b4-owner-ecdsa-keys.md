---
id: gnosissafel2-40abb0b4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40abb0b433f5f1257da272f6c4086e0b9ddc7869#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2785256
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
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  fn: "getOwners()(address[])"
  is: ["0xd4528f050a878e4c2a4ea5badfb69d4fbd158155", "0x504207a55ee6831f2c512073536da9bed427eda6"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd4528f050a878e4c2a4ea5badfb69d4fbd158155"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x504207a55ee6831f2c512073536da9bed427eda6"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  fn: "nonce()(uint256)"
  is: 39
  says: "the Safe has run 39 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"]
  is: 2786712306776
  says: "the Safe holds 2,786,712 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000288d4ff4458000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be213368e06682f5401dfa85667abed139026746fe990311915a865de285c03440705235502a337c14d7b1014eac27db78be31edf33ae11ee247e0c152dd54bb1c3d95efb585c6189abac3c57b8958e2f595163a78c2a8208756705935bcd9600850d1ec307528855de7a80aadf8ef2aac820f25ca2d4997e6bc115402f8980b8c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000288d4ff4458000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be213368e06682f5401dfa85667abed139026746fe990311915a865de285c03440705235502a337c14d7b1014eac27db78be31edf33ae11ee247e0c152dd54bb1c3d95efb585c6189abac3c57b8958e2f595163a78c2a8208756705935bcd9600850d1ec307528855de7a80aadf8ef2aac820f25ca2d4997e6bc115402f8980b8c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000288d4ff4458000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be213368e06682f5401dfa85667abed139026746fe990311915a865de285c03440705235502a337c14d7b1014eac27db78be31edf33ae11ee247e0c152dd54bb1c3d95efb585c6189abac3c57b8958e2f595163a78c2a8208756705935bcd9600850d1ec307528855de7a80aadf8ef2aac820f25ca2d4997e6bc115402f8980b8c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d4528f050a878e4c2a4ea5badfb69d4fbd158155000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x40abb0b433f5f1257da272f6c4086e0b9ddc7869"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d4528f050a878e4c2a4ea5badfb69d4fbd158155000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 on GnosisSafeL2 0x3e5c6375 (1.3.0): (bytes,bytes) fits; no module or guard; both owner keys signed on chain; record gives 90.6/89.7/90.6% with $421k pass-through set aside, so mixed holds."
  claims: "35e0427d69a3c983d9897e54436de757276c4707a873198a244084ff8fe8a2b5"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 2,786,712 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x40abb0b433f5f1257da272f6c4086e0b9ddc7869#readProxyContract) needs both its owners; one of them carries an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x40abb0b433f5f1257da272f6c4086e0b9ddc7869) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- Sourcify and Etherscan (a Similar Match only) for 0x40abb0b433f5f1257da272f6c4086e0b9ddc7869: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 0.85 ETH + 2 priced tokens = $2,785,256
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $2.8M, ETH $1k; $2.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $4.5M and took out $1.7M, 0xd4528f05 the most. No owner was ever removed. $421k of the $4.5M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0xb0848f38, so it doesn't count as the owners'. Of what it holds today, 90 to 91% is the owners' by three ways of counting. The rest is the money that had reached them from others; nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
