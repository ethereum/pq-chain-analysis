---
id: gnosissafe-230278fb-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x230278fb77e0a8d8e4df2444d8020927ce5782a7#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 390
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  fn: "getOwners()(address[])"
  is: ["0xff95410e60701fc6cbfb79e7b8782ffcaa1b5d0d"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xff95410e60701fc6cbfb79e7b8782ffcaa1b5d0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x230278fb77e0a8d8e4df2444d8020927ce5782a7"]
  is: 3327841401708348292228
  says: "the Safe holds 3,328 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000120a4ec451c6695fa60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413b4c375f60ea8d368fc1bc39c81eb16a7c7f7515334033f1aa7962ae60e22ed633186532392f4deb9d3fd0d4e91c714e242b7d2759c076ccf9740cbb270ec0a21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x230278fb77e0a8d8e4df2444d8020927ce5782a7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 333 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000120a4ec451c6695fa60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413b4c375f60ea8d368fc1bc39c81eb16a7c7f7515334033f1aa7962ae60e22ed633186532392f4deb9d3fd0d4e91c714e242b7d2759c076ccf9740cbb270ec0a21c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff95410e60701fc6cbfb79e7b8782ffcaa1b5d0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x230278fb77e0a8d8e4df2444d8020927ce5782a7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff95410e60701fc6cbfb79e7b8782ffcaa1b5d0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x230278fb77e0a8d8e4df2444d8020927ce5782a7"]
  is: [567410418296069, 483627626421352, 44064062593992, 9500, 9300, 1114576314363887456]
  says: "Aave counts $5.7M of this Safe's deposits and $4.8M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ff95410e60701fc6cbfb79e7b8782ffcaa1b5d0d", "0x000000000000000000000000230278fb77e0a8d8e4df2444d8020927ce5782a7"]
  from: 21011369
  to: 21011369
  min: 1
  has: "00000000000000000000000000000000000000000000001a76e17605a51abec7"
  says: "owner 0xff95410e paid 488 weETH into the Safe"
  for: [whose, notes]
- id: weeth-price
  call: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  fn: "getAssetPrice(address)(uint256)"
  args: ["0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"]
  is: 170504044455
  says: "Aave prices one weETH at $1,705.04 at the block"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: its one ECDSA owner, no module or guard; one test key moves 333 aEthweETH, refused without it; the owner's 488 weETH is 99.3% of what Aave counts as the Safe's own, at Aave's price"
  claims: "0fdb1c612e5f174263190df2c070171304bbdcc3ac870ff146c31992afceaea2"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 3,328 aEthweETH, less the $4.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x230278fb77e0a8d8e4df2444d8020927ce5782a7#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 333 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x230278fb77e0a8d8e4df2444d8020927ce5782a7) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x230278fb77e0a8d8e4df2444d8020927ce5782a7: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.25 ETH + 0 priced tokens = $390
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $5,674,104 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $5.7M of deposits against $4.8M of debt, so $0.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0xff95410e paid in 488 weETH (check paid-by-owner). At Aave's price at the block (check weeth-price) that is worth $832k, 99.3% of the $838k that Aave counts as the Safe's own, net of its debt. Nothing has left for a plain account since, and the rest is what that money gained. So the balance is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read every transfer to the block: apart from lending pools, swaps and flash loans, only the owner paid in 1% or more. The payment's share, first given as 96%, is priced as Aave prices the balance.
