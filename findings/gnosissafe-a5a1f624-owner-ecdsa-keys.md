---
id: gnosissafe-a5a1f624-owner-ecdsa-keys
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
  address: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  fn: "getOwners()(address[])"
  is: ["0x5610e9882bee7574f7bc75d008557d528c132cc0"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5610e9882bee7574f7bc75d008557d528c132cc0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"]
  is: 6204532447331694651466
  says: "the Safe holds 6,205 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000b362c3e42c905fd13000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d0b519b1a0442733195e05e9f308ff81f873b9dc53f44a1f96bdbb0d7e2ae770132d347e2e37d6cdc8aceab5258653c9716e864b6bc83236c1bfd507d0a08fa61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 207 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000b362c3e42c905fd13000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d0b519b1a0442733195e05e9f308ff81f873b9dc53f44a1f96bdbb0d7e2ae770132d347e2e37d6cdc8aceab5258653c9716e864b6bc83236c1bfd507d0a08fa61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005610e9882bee7574f7bc75d008557d528c132cc0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005610e9882bee7574f7bc75d008557d528c132cc0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"]
  is: [951600116502003, 751238733663329, 19557360703293, 8400, 8100, 1064034722975176296]
  says: "Aave counts $9.5M of this Safe's deposits and $7.5M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  tx: "0x8d167597266108e238b972fbc0d4ccdae8416eba0598bf1f92651b2ad74a510a"
  to: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  ok: true
  says: "owner 0x5610e988 paid 1,735 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: money-came-from
  tx: "0x2cd0c161b19402d76f7502519ab6ee9b5b6c61bc3f52a7c4faa4bc00c5da9e9a"
  to: "0x5610e9882bee7574f7bc75d008557d528c132cc0"
  ok: true
  says: "0xf6f36b3d sent 1,742 ETH to owner 0x5610e988 with this transaction"
  for: [whose, notes]
- id: ran-after
  tx: "0x616a1a9514f394ab28434169a128ce3555590e9928480392c3032dcb83b60a3c"
  to: "0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d"
  ok: true
  says: "owner 0x5610e988 ran a transaction of the Safe after that"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One plain ECDSA owner, threshold 1, no module or guard; a test key moves aEthWETH. The owner paid 1,735 ETH in, more than the $2.0M held net of debt. MEDIUM."
  claims: "9a2a7c2d28e21fe46a336847de5799868e1c09d2dc49616c151927533fc76867"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 6,205 aEthWETH, less the $7.5M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 207 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa5a1f624e58269f4e0891ad3202c10bd307c3b5d: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $9,516,001 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $9.5M of deposits against $7.5M of debt, so $2.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x5610e988 paid in 1,735 ETH (check paid-by-owner). The money had just come to owner 0x5610e988 from 0xf6f36b3d, which also sent it ETH (check money-came-from) before that owner ran the Safe (check ran-after). At the block's prices that is worth about $2.7M, more than the $2.0M the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
