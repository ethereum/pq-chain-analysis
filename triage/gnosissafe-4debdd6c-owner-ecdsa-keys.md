---
id: gnosissafe-4debdd6c-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4debdd6cee25b2f931d2fe265d70e1a533b02453#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 164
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
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  fn: "getOwners()(address[])"
  is: ["0x4f60f1dd34eaae363e015b27e527cd61a3e1c2c8", "0x532dd676c30122dbf4f7488ca219a86c33c16447", "0xe11e8a27bf02296ca6b62cc64fd3e6e4b5d9fdc3", "0x89b5b8125c07424e54d0a6b30583d882e97fdddd", "0x1890a4080b6361c70c5cfcca70fac35d14ea9974", "0x902dfcd955a6691dbbe89ff5040f663a26e9007b", "0xe57feae2d195f9eea6711a40f3a168aebfeabe6f"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4f60f1dd34eaae363e015b27e527cd61a3e1c2c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x532dd676c30122dbf4f7488ca219a86c33c16447"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe11e8a27bf02296ca6b62cc64fd3e6e4b5d9fdc3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x89b5b8125c07424e54d0a6b30583d882e97fdddd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1890a4080b6361c70c5cfcca70fac35d14ea9974"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x902dfcd955a6691dbbe89ff5040f663a26e9007b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xe57feae2d195f9eea6711a40f3a168aebfeabe6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  fn: "nonce()(uint256)"
  is: 601
  says: "the Safe has run 601 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4debdd6cee25b2f931d2fe265d70e1a533b02453"]
  is: 798385993610434477951
  says: "the Safe holds 798 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000453fbaf1da7b93ff30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39bb3a91d8c9d32fd1d34fdaae028dff34e1bf3707d343c81cbe1478cdf61a18e31682290d9deecd31cfab168d67e8c8c34d35f5caa6c97bd63c70beae31dcc141c719c9e4c411c8e9f5f4d04377a17136b549ef915ef1072b45e2b66ed7a33380a30d919f5247d8cea0e085da941382a2cc20508e59b9ad805999e4e9061c4236c1c1f80567364a50f919013024afd40535ee06efffa7d2e0574bbec5a41915b3be216ecb23e69b60a2ddeea9a9fd3d0aac5021929837341cb43075d8ddbeeb3a0c31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4debdd6cee25b2f931d2fe265d70e1a533b02453":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 79.84 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000453fbaf1da7b93ff30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39bb3a91d8c9d32fd1d34fdaae028dff34e1bf3707d343c81cbe1478cdf61a18e31682290d9deecd31cfab168d67e8c8c34d35f5caa6c97bd63c70beae31dcc141c719c9e4c411c8e9f5f4d04377a17136b549ef915ef1072b45e2b66ed7a33380a30d919f5247d8cea0e085da941382a2cc20508e59b9ad805999e4e9061c4236c1c1f80567364a50f919013024afd40535ee06efffa7d2e0574bbec5a41915b3be216ecb23e69b60a2ddeea9a9fd3d0aac5021929837341cb43075d8ddbeeb3a0c31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000453fbaf1da7b93ff30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39bb3a91d8c9d32fd1d34fdaae028dff34e1bf3707d343c81cbe1478cdf61a18e31682290d9deecd31cfab168d67e8c8c34d35f5caa6c97bd63c70beae31dcc141c719c9e4c411c8e9f5f4d04377a17136b549ef915ef1072b45e2b66ed7a33380a30d919f5247d8cea0e085da941382a2cc20508e59b9ad805999e4e9061c4236c1c1f80567364a50f919013024afd40535ee06efffa7d2e0574bbec5a41915b3be216ecb23e69b60a2ddeea9a9fd3d0aac5021929837341cb43075d8ddbeeb3a0c31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4debdd6cee25b2f931d2fe265d70e1a533b02453":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f60f1dd34eaae363e015b27e527cd61a3e1c2c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f60f1dd34eaae363e015b27e527cd61a3e1c2c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x4debdd6cee25b2f931d2fe265d70e1a533b02453"]
  is: [153465779714433, 97700733015470, 23537232958932, 8200, 7900, 1288034751447659685]
  says: "Aave counts $1.5M of this Safe's deposits and $1.0M of its debt"
  for: [what, justification, notes]
- id: payer-funded-owner
  tx: "0xd014622b0403168e6ae680501227cf6caeae55adade2c0c7064e08b7bc201480"
  to: "0x532dd676c30122dbf4f7488ca219a86c33c16447"
  ok: true
  says: "0x1890a408 sent 0.30 ETH to owner 0x532dd676 with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0x86202962f295e3b6b223b433d37a8767f8ea20bc3fd847397c2492177e291280"
  to: "0x4debdd6cee25b2f931d2fe265d70e1a533b02453"
  ok: true
  says: "owner 0x532dd676 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-owner
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001890a4080b6361c70c5cfcca70fac35d14ea9974", "0x0000000000000000000000004debdd6cee25b2f931d2fe265d70e1a533b02453"]
  from: 12541025
  to: 12541025
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000128ae2bae"
  says: "owner 0x1890a408 paid 49.77 WBTC into the Safe"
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

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 798 aEthwstETH, less the $1.0M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4debdd6cee25b2f931d2fe265d70e1a533b02453#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 79.84 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x4debdd6cee25b2f931d2fe265d70e1a533b02453) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x4debdd6cee25b2f931d2fe265d70e1a533b02453: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.06 ETH + 4 priced tokens = $164
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,534,658 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.5M of deposits against $1.0M of debt, so $0.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x1890a408 paid in 49.77 WBTC (check paid-by-owner). 0x1890a408 also sent owner 0x532dd676 ETH, and that owner runs the Safe. At the block's prices that is worth about $2.4M, more than the $558k the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
