---
id: gnosissafe-3b71fcac-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b71fcac696fdd24118e0cdb570b3018733bd3b7#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7331247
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
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  fn: "getOwners()(address[])"
  is: ["0xc2661d19e88181b1469b6814dab3c16c12884e96", "0xc5d4c8cd3a580524a547621af49888f7f64e957d", "0x933cba14c63c818ef96a50ad8b58fc92ebe4ca85", "0x52bd88938331affb4a4eb7982e19709f2b0466ce", "0xa8da8e082f35c40029211b5b068b0b83462399ee", "0xfe4407ffa59bf490b913d186e0bcf8dff380e075"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc2661d19e88181b1469b6814dab3c16c12884e96"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc5d4c8cd3a580524a547621af49888f7f64e957d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x933cba14c63c818ef96a50ad8b58fc92ebe4ca85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x52bd88938331affb4a4eb7982e19709f2b0466ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa8da8e082f35c40029211b5b068b0b83462399ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfe4407ffa59bf490b913d186e0bcf8dff380e075"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"]
  is: 4666005675580863484688
  says: "the Safe holds 4,666 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fcf1d6306219eb13100000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f8e862e1466c686d4cd54cf33b4be67219ed467946bcfa216bba6f90d184d8341b73d7767bf53a42c57b5d0b8fbc32020e20a043736638573831867fe2c982621cc64034bc00bb2eba9d767bc47dd66f2ad0fce5ae1bbddcb7fd2a4366f54a2f633edbc62a2ae3a61ad83382f18c6b9fcf895bde1551b170ec963c1c4f430119bb1b51896e5a95c0b6bc1bcc54bf31bb41488a3911e148c47a6ae4ba10bde7a3879d55a4f896415e93262acb06c5efca077aef1844343b449f6c85d8091d88017ceb1b503730e02de3d9435dad741cfa59f9f829a86f1a109b41d8807a756c174b56b1234f8a3b1447d420bb9686188f1cd644f4841d8bc4c31c63434c664f13dae5e51c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fcf1d6306219eb13100000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f8e862e1466c686d4cd54cf33b4be67219ed467946bcfa216bba6f90d184d8341b73d7767bf53a42c57b5d0b8fbc32020e20a043736638573831867fe2c982621cc64034bc00bb2eba9d767bc47dd66f2ad0fce5ae1bbddcb7fd2a4366f54a2f633edbc62a2ae3a61ad83382f18c6b9fcf895bde1551b170ec963c1c4f430119bb1b51896e5a95c0b6bc1bcc54bf31bb41488a3911e148c47a6ae4ba10bde7a3879d55a4f896415e93262acb06c5efca077aef1844343b449f6c85d8091d88017ceb1b503730e02de3d9435dad741cfa59f9f829a86f1a109b41d8807a756c174b56b1234f8a3b1447d420bb9686188f1cd644f4841d8bc4c31c63434c664f13dae5e51c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fcf1d6306219eb13100000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104f8e862e1466c686d4cd54cf33b4be67219ed467946bcfa216bba6f90d184d8341b73d7767bf53a42c57b5d0b8fbc32020e20a043736638573831867fe2c982621cc64034bc00bb2eba9d767bc47dd66f2ad0fce5ae1bbddcb7fd2a4366f54a2f633edbc62a2ae3a61ad83382f18c6b9fcf895bde1551b170ec963c1c4f430119bb1b51896e5a95c0b6bc1bcc54bf31bb41488a3911e148c47a6ae4ba10bde7a3879d55a4f896415e93262acb06c5efca077aef1844343b449f6c85d8091d88017ceb1b503730e02de3d9435dad741cfa59f9f829a86f1a109b41d8807a756c174b56b1234f8a3b1447d420bb9686188f1cd644f4841d8bc4c31c63434c664f13dae5e51c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2661d19e88181b1469b6814dab3c16c12884e96000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3b71fcac696fdd24118e0cdb570b3018733bd3b7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2661d19e88181b1469b6814dab3c16c12884e96000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xd5a3879dc154bfb543dee4606a55521aaa6e1fc0"
  fn: "getOwners()(address[])"
  is: ["0xc2661d19e88181b1469b6814dab3c16c12884e96", "0xc5d4c8cd3a580524a547621af49888f7f64e957d", "0x933cba14c63c818ef96a50ad8b58fc92ebe4ca85", "0x52bd88938331affb4a4eb7982e19709f2b0466ce", "0xfe4407ffa59bf490b913d186e0bcf8dff380e075", "0xa8da8e082f35c40029211b5b068b0b83462399ee"]
  says: "Safe 0xd5a3879d has 6 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xd5a3879dc154bfb543dee4606a55521aaa6e1fc0"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd5a3879dc154bfb543dee4606a55521aaa6e1fc0"]
  is: 4000000000000000000000
  says: "what 0xd5a3879d holds in ETH, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-d5a3879d-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 4,666 ETH. Four of the same keys also open one more Safe; the two hold about $13 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3b71fcac696fdd24118e0cdb570b3018733bd3b7#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x3b71fcac696fdd24118e0cdb570b3018733bd3b7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x3b71fcac696fdd24118e0cdb570b3018733bd3b7: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 4,666.01 ETH + 5 priced tokens = $7,331,247
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $7.2M, USDT $70k, AAVE $69k, SNX $10k, LQTY $8k, CTSI $7k, FXS $5k; $7.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xd5a3879d $6.2M. With this one's $7.3M, $13.5M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x0f0694b1 ($7.1M), 0x0ef6aeb8 ($6.0M), 0x1946af03 ($1.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
