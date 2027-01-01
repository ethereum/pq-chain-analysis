---
id: gnosissafe-eb310711-admin-owner-keys
format: 2
title: "Four forged keys can empty Synthetix's OP Mainnet escrow at once"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take all the escrow holds at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb3107117fead7de89cd14d463d340a2e6917769#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 3648935
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getOwners()(address[])"
  is: ["0xec99e3197f794487be7f2a5e4f1a586504262b19", "0xb9c0e8e336f0b7ede716d18b57cb2104c9858228", "0x8117a2708ad8c7ad4a58b2a0e1a53902a4431778", "0x1c8236b406911a376369e33d39189f1b4b39f27d", "0x599e835cbfc903ef09f3dd5e08d1cf63c32af8d8", "0x347c3190bd015fbd0e47fb90aa4917138a8a32fe", "0x01c46b12a16933bd38e2cd8a5fa567ced7f48f70"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xec99e3197f794487be7f2a5e4f1a586504262b19"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xb9c0e8e336f0b7ede716d18b57cb2104c9858228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x8117a2708ad8c7ad4a58b2a0e1a53902a4431778"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x1c8236b406911a376369e33d39189f1b4b39f27d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x599e835cbfc903ef09f3dd5e08d1cf63c32af8d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x347c3190bd015fbd0e47fb90aa4917138a8a32fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x01c46b12a16933bd38e2cd8a5fa567ced7f48f70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3-live
  nonce: "0x8117a2708ad8c7ad4a58b2a0e1a53902a4431778"
  min: 13
  says: "this key has sent 13 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x1c8236b406911a376369e33d39189f1b4b39f27d"
  min: 698
  says: "this key has sent 698 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x599e835cbfc903ef09f3dd5e08d1cf63c32af8d8"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "nonce()(uint256)"
  is: 3370
  says: "the Safe has run 3,370 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  fn: "owner()(address)"
  is: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  says: "this Safe owns the escrow"
  for: [what, evidence-2, justification]
- id: holds
  call: "0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"]
  is: 32902935708622360340617404
  says: "it holds 32,902,935.71 SNX"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  data: "0x38e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000"
  from: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  is: "0x"
  says: "the Safe can let any account spend the escrow's SNX"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  data: "0x38e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: approve
  source: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  file: "SynthetixBridgeEscrow.sol"
  line: 693
  has: "IERC20(_token).safeApprove(_bridge, _amount);"
  says: "the owner names the token, the spender and the amount"
  for: [what, evidence-2, notes]
- id: taken-over
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  data: "0x6a7612020000000000000000000000005fd79d46eba7f351fe49bff9e87cdea6c821ef9f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006438e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041dd5f75738c0df7ecea7a4f7430b0d87cf2add44b80c26811967be0541ea6289541f3bf9cf3e0297591f7bb14a56903c029550e70be6faff8f2cc55657c6882f1c05a9614d7e45b3526d7e237ce50615a1a15c73f11960603933b1b5b27bb85c997d0c1c2f50159a6cc8e68d0cac8e1af0ecc6770d07b1f6f3b1dca2a1f04e7eb41cda37578db8d8d77f1950954327190dd991bd7ed66b8e0ab76db5d931d6b0247004d272d6b37618add8c904d82461f24767e8b1c1d2a761115bad9dc8afc080a21cf0f3fe7977f693f8802cae1d404536d6a8f881ee69f905eeee42cf6cd922fe94684215cbb1bec5c7bfabece44a9349bf3eaf2275b60022828ef20984cddca1651c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xeb3107117fead7de89cd14d463d340a2e6917769":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  data: "0x6a7612020000000000000000000000005fd79d46eba7f351fe49bff9e87cdea6c821ef9f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006438e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041dd5f75738c0df7ecea7a4f7430b0d87cf2add44b80c26811967be0541ea6289541f3bf9cf3e0297591f7bb14a56903c029550e70be6faff8f2cc55657c6882f1c05a9614d7e45b3526d7e237ce50615a1a15c73f11960603933b1b5b27bb85c997d0c1c2f50159a6cc8e68d0cac8e1af0ecc6770d07b1f6f3b1dca2a1f04e7eb41cda37578db8d8d77f1950954327190dd991bd7ed66b8e0ab76db5d931d6b0247004d272d6b37618add8c904d82461f24767e8b1c1d2a761115bad9dc8afc080a21cf0f3fe7977f693f8802cae1d404536d6a8f881ee69f905eeee42cf6cd922fe94684215cbb1bec5c7bfabece44a9349bf3eaf2275b60022828ef20984cddca1651c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  data: "0x6a7612020000000000000000000000005fd79d46eba7f351fe49bff9e87cdea6c821ef9f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006438e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041dd5f75738c0df7ecea7a4f7430b0d87cf2add44b80c26811967be0541ea6289541f3bf9cf3e0297591f7bb14a56903c029550e70be6faff8f2cc55657c6882f1c05a9614d7e45b3526d7e237ce50615a1a15c73f11960603933b1b5b27bb85c997d0c1c2f50159a6cc8e68d0cac8e1af0ecc6770d07b1f6f3b1dca2a1f04e7eb41cda37578db8d8d77f1950954327190dd991bd7ed66b8e0ab76db5d931d6b0247004d272d6b37618add8c904d82461f24767e8b1c1d2a761115bad9dc8afc080a21cf0f3fe7977f693f8802cae1d404536d6a8f881ee69f905eeee42cf6cd922fe94684215cbb1bec5c7bfabece44a9349bf3eaf2275b60022828ef20984cddca1651c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xeb3107117fead7de89cd14d463d340a2e6917769":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: four test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ec99e3197f794487be7f2a5e4f1a586504262b19000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ec99e3197f794487be7f2a5e4f1a586504262b19000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four of seven ECDSA owners sign; the Safe owns Synthetix's OP Mainnet escrow and approveBridge is owner-only, so forged owners let themselves spend all 32,902,935.71 SNX ($3.65M)."
  claims: "fa53de322c1fe4bab3b29969563e0f968d1e614640efa5417ec5146039393a26"
related: [synthetixbridgeescrow-5fd79d46-fault-proof-blob-opening]
---

## What happens

This Safe owns the escrow behind Synthetix's bridge to OP Mainnet, with 32.9 million SNX of users, about $3.6 million. It obeys four of its seven ECDSA keys. A quantum attacker who derives them lets itself spend the escrow and takes all of it at once.

## Evidence

- [This Safe](https://etherscan.io/address/0xeb3107117fead7de89cd14d463d340a2e6917769#readProxyContract) needs four of its seven owners, all ECDSA keys.
- It owns [the escrow](https://etherscan.io/address/0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f#code), and the owner can let any account spend any amount of its tokens with approveBridge.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), four test keys take all 32,902,935.71 SNX; with three the Safe refuses.

## Reviewer notes

### Mechanism

approveBridge is open to the escrow's owner and checks neither the spender nor the amount. The forged owners name their own account, which then moves the SNX with transferFrom.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xeb3107117fead7de89cd14d463d340a2e6917769: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 12.36 ETH + 5 priced tokens = $67,722
- `value.usd` is what the run took, all the escrow holds, by the tool's price for SNX. The escrow's own card counts the same money.
- No wait: both calls can run in one block, and nobody can cancel.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Three of the seven owners have sent transactions of their own, which shows their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).

- 2026-12-31: read and confirmed for #6922.
