---
id: safe-fbe874e5-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbe874e5d9bc5afd18880232f97b3c2c34045f64#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  fn: "getOwners()(address[])"
  is: ["0x41edcef0f6a01c291c2a8d37f56da0bcb743d5d4", "0x9d8350fff34d2558c5f0a8506f59b863cdd10204", "0x24984b15d2c45619887533710d63246e42946ece", "0xe869213e41dddcd189a7de4a2f566e73499131bc", "0x810623a41adef09f79358831ab6d7750d028f209"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x41edcef0f6a01c291c2a8d37f56da0bcb743d5d4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9d8350fff34d2558c5f0a8506f59b863cdd10204"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x24984b15d2c45619887533710d63246e42946ece"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe869213e41dddcd189a7de4a2f566e73499131bc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x810623a41adef09f79358831ab6d7750d028f209"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  fn: "nonce()(uint256)"
  is: 48
  says: "the Safe has run 48 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7b5a0182e400b241b317e781a4e9dedfc1429822"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"]
  is: 2313486130000
  says: "the Safe holds 2,313,486 kpdUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  data: "0x6a7612020000000000000000000000007b5a0182e400b241b317e781a4e9dedfc14298220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000021aa684db500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c022e487431db12d17ca6d7f09fa3123bb76abaaf6d70f139b3b1e9a80c075e181378908085c5c92559a8d651f8c62035227d0bdf36d2f611b31847c83710961c7006bbcd1099417376b435b75f4660bbf50e970fa5d938bf65ea377f25c0f31a0dca7a7d9a9c0c1ff45a6d634b796281a01d6bd42e84a51871d671ea24a168491b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the kpdUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  data: "0x6a7612020000000000000000000000007b5a0182e400b241b317e781a4e9dedfc14298220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000021aa684db500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c022e487431db12d17ca6d7f09fa3123bb76abaaf6d70f139b3b1e9a80c075e181378908085c5c92559a8d651f8c62035227d0bdf36d2f611b31847c83710961c7006bbcd1099417376b435b75f4660bbf50e970fa5d938bf65ea377f25c0f31a0dca7a7d9a9c0c1ff45a6d634b796281a01d6bd42e84a51871d671ea24a168491b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  data: "0x6a7612020000000000000000000000007b5a0182e400b241b317e781a4e9dedfc14298220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000021aa684db500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c022e487431db12d17ca6d7f09fa3123bb76abaaf6d70f139b3b1e9a80c075e181378908085c5c92559a8d651f8c62035227d0bdf36d2f611b31847c83710961c7006bbcd1099417376b435b75f4660bbf50e970fa5d938bf65ea377f25c0f31a0dca7a7d9a9c0c1ff45a6d634b796281a01d6bd42e84a51871d671ea24a168491b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000041edcef0f6a01c291c2a8d37f56da0bcb743d5d4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfbe874e5d9bc5afd18880232f97b3c2c34045f64"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000041edcef0f6a01c291c2a8d37f56da0bcb743d5d4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,313,486 kpdUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfbe874e5d9bc5afd18880232f97b3c2c34045f64#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [kpdUSDC](https://etherscan.io/address/0x7b5a0182e400b241b317e781a4e9dedfc1429822?a=0xfbe874e5d9bc5afd18880232f97b3c2c34045f64) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xfbe874e5d9bc5afd18880232f97b3c2c34045f64: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,312,887 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
