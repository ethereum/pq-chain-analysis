---
id: gnosissafe-ef39769c-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xef39769cb5c1195ac7005e7e7e707baa880b30d3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8839368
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
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  fn: "getOwners()(address[])"
  is: ["0xbf6a261ca341e69d384f1c5e12b321cfabbf3691", "0x49180df56d9feb4f6c1f51d3f85eb111b4c2980e", "0xb84fc1d63ee40dffbacf71b4eab040634d6d3963", "0x2edec48f776f9857aef6cefd41a2c55d73dea067"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbf6a261ca341e69d384f1c5e12b321cfabbf3691"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x49180df56d9feb4f6c1f51d3f85eb111b4c2980e"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb84fc1d63ee40dffbacf71b4eab040634d6d3963"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x2edec48f776f9857aef6cefd41a2c55d73dea067"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  fn: "nonce()(uint256)"
  is: 174
  says: "the Safe has run 174 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xef39769cb5c1195ac7005e7e7e707baa880b30d3"]
  is: 5516385402947872814205
  says: "the Safe holds 5,516 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012b0b39e0eb2a08f47d00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b38641c1c03c547f362305fa65cdd145e1a863dd5c7749a5d65883c65752845a76461c58fc518983556fb6b49ba1ab18b07f017f602178a0879062b5155d6d5d1b608daea21fede9edc0cdb38015f66ee282cdde12e5405ae6763c5e2905e649aa3814d7eb5a30f4588af665bd1f727bd283133db7ab7c6a557290f1e9e4ca66051c0d36570926bfa46c33c84036e59891c6c172b85af913e6732cb9c786e0f22bf92e68ae636ec498a50692fd9af128377565d5b541703b39cf153eb6324bbad0811b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xef39769cb5c1195ac7005e7e7e707baa880b30d3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012b0b39e0eb2a08f47d00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b38641c1c03c547f362305fa65cdd145e1a863dd5c7749a5d65883c65752845a76461c58fc518983556fb6b49ba1ab18b07f017f602178a0879062b5155d6d5d1b608daea21fede9edc0cdb38015f66ee282cdde12e5405ae6763c5e2905e649aa3814d7eb5a30f4588af665bd1f727bd283133db7ab7c6a557290f1e9e4ca66051c0d36570926bfa46c33c84036e59891c6c172b85af913e6732cb9c786e0f22bf92e68ae636ec498a50692fd9af128377565d5b541703b39cf153eb6324bbad0811b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000012b0b39e0eb2a08f47d00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b38641c1c03c547f362305fa65cdd145e1a863dd5c7749a5d65883c65752845a76461c58fc518983556fb6b49ba1ab18b07f017f602178a0879062b5155d6d5d1b608daea21fede9edc0cdb38015f66ee282cdde12e5405ae6763c5e2905e649aa3814d7eb5a30f4588af665bd1f727bd283133db7ab7c6a557290f1e9e4ca66051c0d36570926bfa46c33c84036e59891c6c172b85af913e6732cb9c786e0f22bf92e68ae636ec498a50692fd9af128377565d5b541703b39cf153eb6324bbad0811b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xef39769cb5c1195ac7005e7e7e707baa880b30d3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bf6a261ca341e69d384f1c5e12b321cfabbf3691000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xef39769cb5c1195ac7005e7e7e707baa880b30d3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bf6a261ca341e69d384f1c5e12b321cfabbf3691000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d197-e013-7529-a849-5ecd784d9109, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe, four ECDSA owners (one with an EIP-7702 delegation), no module or guard; three test keys move the ETH; swapOwner and (bytes,bytes) fit; whose mixed (5.2-5.5%)."
  claims: "7bca316b889ab975d8fdd4b037f0cbe51fa52fd3c82f49e36830385cf88be816"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 5,516 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xef39769cb5c1195ac7005e7e7e707baa880b30d3#readProxyContract) needs three of its four owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xef39769cb5c1195ac7005e7e7e707baa880b30d3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xef39769cb5c1195ac7005e7e7e707baa880b30d3: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 5,516.39 ETH + 3 priced tokens = $8,839,368
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $8.5M, WBTC $347k; $8.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $15.5M and took out $9.3M, 0x49180df5 the most. No owner was ever removed. 0xe53865cc, a Safe under the same owners, paid in $913k; where that came from isn't read, so it doesn't count as theirs. $10.4M of the $15.5M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0xd1d80b45, so it doesn't count as the owners'. Of what it holds today, 5% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x413dcbe2 ($6.5M), 0x18e29605 ($6.5M), 0x55fe002a ($5.6M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
