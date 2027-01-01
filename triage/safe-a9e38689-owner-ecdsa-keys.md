---
id: safe-a9e38689-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9e38689e02eba6a4465eceee53593479bbbbaaa#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 705
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  fn: "getOwners()(address[])"
  is: ["0x406d2241a2d7e54974ee6713dcf6aab608f3a193", "0xef0f06008845f157ea51dc95dff642e85ba9fc3a", "0x99f0798b697a8b35331ae3d8704ba1fa53cb6932", "0x7aa2b4df439b9dcee865bd1433918d3e3a09e2b0"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x406d2241a2d7e54974ee6713dcf6aab608f3a193"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xef0f06008845f157ea51dc95dff642e85ba9fc3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x99f0798b697a8b35331ae3d8704ba1fa53cb6932"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7aa2b4df439b9dcee865bd1433918d3e3a09e2b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  fn: "nonce()(uint256)"
  is: 276
  says: "the Safe has run 276 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa9e38689e02eba6a4465eceee53593479bbbbaaa"]
  is: 2593421262183585850824726
  says: "the Safe holds 2,593,421 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002252da5f90d3b46a79816000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082911422d9f71f2faf6d45629dccaff467e332dd721ee004f542760528c7f377ca041164649d677d65452e7060366be9bf936cbc1599a645f74dde9117be797feb1ccebe16f0f9d5e44f40af2ddddbd48aa4fa57eeb1a3929edbf2a7371c4416536815b2d9d67a58976b3e87718a0566ac0fa2e50821c37cb874159673d3ac7cf0ed1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa9e38689e02eba6a4465eceee53593479bbbbaaa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002252da5f90d3b46a79816000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082911422d9f71f2faf6d45629dccaff467e332dd721ee004f542760528c7f377ca041164649d677d65452e7060366be9bf936cbc1599a645f74dde9117be797feb1ccebe16f0f9d5e44f40af2ddddbd48aa4fa57eeb1a3929edbf2a7371c4416536815b2d9d67a58976b3e87718a0566ac0fa2e50821c37cb874159673d3ac7cf0ed1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002252da5f90d3b46a79816000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082911422d9f71f2faf6d45629dccaff467e332dd721ee004f542760528c7f377ca041164649d677d65452e7060366be9bf936cbc1599a645f74dde9117be797feb1ccebe16f0f9d5e44f40af2ddddbd48aa4fa57eeb1a3929edbf2a7371c4416536815b2d9d67a58976b3e87718a0566ac0fa2e50821c37cb874159673d3ac7cf0ed1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa9e38689e02eba6a4465eceee53593479bbbbaaa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000406d2241a2d7e54974ee6713dcf6aab608f3a193000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa9e38689e02eba6a4465eceee53593479bbbbaaa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000406d2241a2d7e54974ee6713dcf6aab608f3a193000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 Safe, four plain-key owners; two test keys send all 2,593,421 USDY, refused with real owners and one key short; no module or guard; mixed whose stated."
  claims: "790006bf6fab50fc62f1930ba2e2778c2c15e1ccdacd64a42add877e4d29601d"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,593,421 USDY.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa9e38689e02eba6a4465eceee53593479bbbbaaa#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0xa9e38689e02eba6a4465eceee53593479bbbbaaa) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa9e38689e02eba6a4465eceee53593479bbbbaaa: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.46 ETH + 0 priced tokens = $705
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,904,632 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order at that block's prices, not re-run here. The owners' accounts paid in $1.6M and took out $1k. Other accounts left $42.5M, the largest 0xdfd5293d with $13.3M. Most swaps went through 0x29862998, which an owner once paid but which gave no owner ETH. Of what the Safe holds now, 5.6%, 0.0% and 5.6% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part. Under 1% in any of them shows no owners' share.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2027-01-01: `whose` left open and the card back to a candidate: the owners' share of what it holds now is under 1% (#6921).
