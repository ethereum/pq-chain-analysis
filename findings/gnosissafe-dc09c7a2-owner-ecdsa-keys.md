---
id: gnosissafe-dc09c7a2-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3029651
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
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  fn: "getOwners()(address[])"
  is: ["0x13046d438405d605a887ec5b4c8a00fde9667df3", "0x7ce2d03bbbcf0adc080ed9ad6384c73e77425e43", "0xa4a01cabceb8b2cf5ef3a2817aa20b3f9331e2a2", "0xc6fc8ec4f5cf531702a8e75d719d0b4a5f6f0899", "0xdbe9da314f8cd34bfae9c923be1453143792685e"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x13046d438405d605a887ec5b4c8a00fde9667df3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7ce2d03bbbcf0adc080ed9ad6384c73e77425e43"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa4a01cabceb8b2cf5ef3a2817aa20b3f9331e2a2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc6fc8ec4f5cf531702a8e75d719d0b4a5f6f0899"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdbe9da314f8cd34bfae9c923be1453143792685e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"]
  is: 3877773000
  says: "the Safe holds 38.78 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000e7221ec80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c391ddb08f0af8508012f454ac2c1d5838e86bb7ca9e75fe9c7cf1b157d06610350a35bc81a9acec0fd0a7b75a0a3c79cb5304defdb43122e3f7526b024fc0befb1b166c4ddd2976ea939d8dba86b47430d1d9d2e445558ac0f8bad426c9aadbcb2558462bd4fabcafc3e2421b125027ca40c9f36d0756551acad4606d8a7a84c52e1cdef1a3a4edf444f9118a364c9169dd5e9497f6689014192c9300ca05d482f686691bb0bdf2ef1232d57876f9bb43406532ad62fe0b65ef217a146993089f80fb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000e7221ec80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c391ddb08f0af8508012f454ac2c1d5838e86bb7ca9e75fe9c7cf1b157d06610350a35bc81a9acec0fd0a7b75a0a3c79cb5304defdb43122e3f7526b024fc0befb1b166c4ddd2976ea939d8dba86b47430d1d9d2e445558ac0f8bad426c9aadbcb2558462bd4fabcafc3e2421b125027ca40c9f36d0756551acad4606d8a7a84c52e1cdef1a3a4edf444f9118a364c9169dd5e9497f6689014192c9300ca05d482f686691bb0bdf2ef1232d57876f9bb43406532ad62fe0b65ef217a146993089f80fb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000e7221ec80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c391ddb08f0af8508012f454ac2c1d5838e86bb7ca9e75fe9c7cf1b157d06610350a35bc81a9acec0fd0a7b75a0a3c79cb5304defdb43122e3f7526b024fc0befb1b166c4ddd2976ea939d8dba86b47430d1d9d2e445558ac0f8bad426c9aadbcb2558462bd4fabcafc3e2421b125027ca40c9f36d0756551acad4606d8a7a84c52e1cdef1a3a4edf444f9118a364c9169dd5e9497f6689014192c9300ca05d482f686691bb0bdf2ef1232d57876f9bb43406532ad62fe0b65ef217a146993089f80fb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013046d438405d605a887ec5b4c8a00fde9667df3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013046d438405d605a887ec5b4c8a00fde9667df3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334"]
  is: 463371895760000000000
  says: "and 463 ETH"
  for: [what, notes]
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
- who: "skylenet:T-01a2d23f-23d7-7421-8551-26a0f1546c98, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold on the node: 3-of-5 Safe of ECDSA owners, no module or guard, 38.78 WBTC taken by test keys; whose mixed backed by the payer table."
  claims: "2eb3c500f48e6d598343baf5e1d43fb9cdebfa1aefe726ba741dceb45efc1fdc"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 38.78 WBTC and 463 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xdc09c7a2e2eee8d90070a4048a9a11fb6b5e9334: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 463.37 ETH + 7 priced tokens = $3,029,651
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: WBTC $1.9M, ETH $713k, AAVE $171k, UNI $119k, CRV $87k, USDT $70k, MATIC $16k; $3.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x13046d43 paid in $173k; the owners took out nothing. No owner was ever removed. Of what it holds today, 6% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x694774fc ($2.0M), 0x9696f59e ($725k), 0x21a31ee1 ($220k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
