---
id: gnosissafe-77a0545d-admin-owner-keys
format: 2
title: "Two forged keys can mint pumpBTC without limit"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint unlimited pumpBTC at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 22506615
  whose: users
  basis: market-cap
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
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  fn: "getOwners()(address[])"
  is: ["0x34d21c893076552850f595e94449d490a69c3d81", "0x48c2c935363339dabb53a14f9626a8426e1ac162", "0x62fe55a5a59a0382aa16388077105771bd327a68"]
  says: "the three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x34d21c893076552850f595e94449d490a69c3d81"
  is: contract
  says: "this owner is a contract, itself a Safe; the attack does not need it"
  for: [what, evidence-1]
- id: owner-2
  code: "0x48c2c935363339dabb53a14f9626a8426e1ac162"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x62fe55a5a59a0382aa16388077105771bd327a68"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2-live
  nonce: "0x48c2c935363339dabb53a14f9626a8426e1ac162"
  min: 291
  says: "this key has sent 291 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x62fe55a5a59a0382aa16388077105771bd327a68"
  min: 298
  says: "this key has sent 298 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  fn: "nonce()(uint256)"
  is: 46
  says: "the Safe has run 46 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  fn: "owner()(address)"
  is: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  says: "this Safe owns pumpBTC"
  for: [what, evidence-2, justification]
- id: supply
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  fn: "totalSupply()(uint256)"
  is: 46968391252
  says: "469.68 pumpBTC are outstanding"
  for: [what, whose, notes]
- id: order
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  data: "0xcf456ae7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  is: "0x"
  says: "the Safe can make any account a minter"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  data: "0xcf456ae7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: minter
  source: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  file: "contracts/PumpToken.sol"
  line: 19
  has: "function setMinter(address minter, bool isMinter_) public onlyOwner {"
  says: "only the owner names minters"
  for: [what, evidence-2, notes]
- id: mint
  source: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  file: "contracts/PumpToken.sol"
  line: 24
  has: "function mint(address to, uint256 amount) public onlyMinter {"
  says: "a minter mints any amount to anyone, with no cap"
  for: [what, evidence-2, notes]
- id: taken-over
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  data: "0x6a761202000000000000000000000000f469fbd2abcd6b9de8e169d128226c0fc90a012e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044cf456ae7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008216b3a12d7812440a2dcb65a6719f4e1d9157d172f052174681c4e04afaa5465e49090d54e3a44e148b5e0f8588b99c67c9a37ffe2740c5175e4af9a7b9e3cd0b1c13293dc502b27c264f0dad0e7a0addb0f6381069fc8b7bbf206fb50ccaa2c0d97ee11dd242eaaf3ef020b224437b7d9b9dd14293fe92f938f502d803ef787aef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  data: "0x6a761202000000000000000000000000f469fbd2abcd6b9de8e169d128226c0fc90a012e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044cf456ae7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008216b3a12d7812440a2dcb65a6719f4e1d9157d172f052174681c4e04afaa5465e49090d54e3a44e148b5e0f8588b99c67c9a37ffe2740c5175e4af9a7b9e3cd0b1c13293dc502b27c264f0dad0e7a0addb0f6381069fc8b7bbf206fb50ccaa2c0d97ee11dd242eaaf3ef020b224437b7d9b9dd14293fe92f938f502d803ef787aef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  data: "0x6a761202000000000000000000000000f469fbd2abcd6b9de8e169d128226c0fc90a012e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044cf456ae7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008216b3a12d7812440a2dcb65a6719f4e1d9157d172f052174681c4e04afaa5465e49090d54e3a44e148b5e0f8588b99c67c9a37ffe2740c5175e4af9a7b9e3cd0b1c13293dc502b27c264f0dad0e7a0addb0f6381069fc8b7bbf206fb50ccaa2c0d97ee11dd242eaaf3ef020b224437b7d9b9dd14293fe92f938f502d803ef787aef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: two test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000034d21c893076552850f595e94449d490a69c3d81000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000034d21c893076552850f595e94449d490a69c3d81000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: Two of three owners sign (one is a 2-of-5 Safe holding both plain keys); the Safe owns pumpBTC and setMinter is owner-only, so the run doubles supply with 469.68 new pumpBTC."
  claims: "0487ac8c603c14e22d5af0488909651c96216b45b67f66c014030bff0ce7e999"
related: [pumptoken-f469fbd2-minter-key]
---

## What happens

This Safe decides who may mint pumpBTC, of which 470 are outstanding. It obeys two of its three owners. A quantum attacker who derives its two ECDSA keys makes itself a minter and mints as much as it likes at once, at every holder's expense.

## Evidence

- [This Safe](https://etherscan.io/address/0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777#readProxyContract) needs two of its three owners. Two of them are ECDSA keys.
- It owns [pumpBTC](https://etherscan.io/address/0xf469fbd2abcd6b9de8e169d128226c0fc90a012e#code), and the owner can make any account a minter. A minter has no cap.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), two test keys double the supply with 469.68 new pumpBTC; with one the Safe refuses.

## Reviewer notes

### Mechanism

setMinter is open to the token's owner. A minter calls mint for any amount. The forged owners name their own account and mint in the same block.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $849
- `value.usd` is all pumpBTC outstanding at the BTC price of Chainlink's feed at the block: an upper bound, not funds held and not what the forged tokens would sell for.
- One owner is itself a 2-of-5 Safe, and both plain keys are among its five owners. The attack doesn't need it; its owners have to change their keys too.
- No wait, and nobody can cancel.
- No module and no guard is set, and swap-run shows the swap.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).

- 2026-12-31: read and confirmed for #6922.
