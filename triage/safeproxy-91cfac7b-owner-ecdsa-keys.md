---
id: safeproxy-91cfac7b-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-12 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x91cfac7b7957e66b6a1988d670c593e65d7d36cf#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3444286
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
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  fn: "getOwners()(address[])"
  is: ["0xa5bd2367b54f8891e5fc4b0b649b5ed96e54edd4", "0xa00422158cee00e6c1dc1ba29ef20f6dd19451ce", "0xb2941eb67b6cd03dd7544bab3573e1a9f67c20aa", "0x0e3c0542ec6d7b480fa94151bf01f6734d7a43ea", "0xdad8ba37fc84b87d9eb4701021c2a9d8e9a1a923", "0xa744d0fd75bff40f64696393f736c538f5972f5b", "0xe305c0e3035ec4ec5fdd4ef18b21bf6ad1f174b2", "0x296c44144735d34f741df449e3031d7d0f5b356c", "0x31338d8bbb5cf7d3de85eeb2a0f5aa347b68db56", "0xf67b2137d5611c734ba437528a25ab59596df11d", "0x5f77390b2df637839822e42e2fe886c51049c5b1", "0x71abe48da3992e27a7461ec8d3df3ef341c33ef0"]
  says: "the twelve owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa5bd2367b54f8891e5fc4b0b649b5ed96e54edd4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa00422158cee00e6c1dc1ba29ef20f6dd19451ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb2941eb67b6cd03dd7544bab3573e1a9f67c20aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0e3c0542ec6d7b480fa94151bf01f6734d7a43ea"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdad8ba37fc84b87d9eb4701021c2a9d8e9a1a923"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xa744d0fd75bff40f64696393f736c538f5972f5b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xe305c0e3035ec4ec5fdd4ef18b21bf6ad1f174b2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x296c44144735d34f741df449e3031d7d0f5b356c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x31338d8bbb5cf7d3de85eeb2a0f5aa347b68db56"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xf67b2137d5611c734ba437528a25ab59596df11d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x5f77390b2df637839822e42e2fe886c51049c5b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x71abe48da3992e27a7461ec8d3df3ef341c33ef0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"]
  is: 3316946855306993077401
  says: "the Safe holds 3,317 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002cf3f89dbdb395032600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008275b0438dc6c3d63e3f27c29875d71405c51da240c0b1de39dbd151926fec9e866291ad0e6ad513f549ad2f477a0ac484af3b5ebbbe5c47b5f0e7434ee9e955b71bccee360b3abfb1b1d138b19bc3bdecf4b55e607020d63f729e801cf18c0d11f44cd8d95bf44ff137eb879bf564fb2dce7aaf9ed43d8993daedbcb5e8999293511c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 829 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002cf3f89dbdb395032600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008275b0438dc6c3d63e3f27c29875d71405c51da240c0b1de39dbd151926fec9e866291ad0e6ad513f549ad2f477a0ac484af3b5ebbbe5c47b5f0e7434ee9e955b71bccee360b3abfb1b1d138b19bc3bdecf4b55e607020d63f729e801cf18c0d11f44cd8d95bf44ff137eb879bf564fb2dce7aaf9ed43d8993daedbcb5e8999293511c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002cf3f89dbdb395032600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008275b0438dc6c3d63e3f27c29875d71405c51da240c0b1de39dbd151926fec9e866291ad0e6ad513f549ad2f477a0ac484af3b5ebbbe5c47b5f0e7434ee9e955b71bccee360b3abfb1b1d138b19bc3bdecf4b55e607020d63f729e801cf18c0d11f44cd8d95bf44ff137eb879bf564fb2dce7aaf9ed43d8993daedbcb5e8999293511c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a5bd2367b54f8891e5fc4b0b649b5ed96e54edd4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a5bd2367b54f8891e5fc4b0b649b5ed96e54edd4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x91cfac7b7957e66b6a1988d670c593e65d7d36cf"]
  is: [637583624330724, 291282299273025, 212408763948246, 8200, 7900, 1794886174875819975]
  says: "Aave counts $6.4M of this Safe's deposits and $2.9M of its debt"
  for: [what, justification, notes]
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

This Safe runs any transaction that two of its twelve owners sign. All twelve owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 3,317 aEthwstETH, less the $2.9M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x91cfac7b7957e66b6a1988d670c593e65d7d36cf#readProxyContract) needs two of its twelve owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 829 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x91cfac7b7957e66b6a1988d670c593e65d7d36cf) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x91cfac7b7957e66b6a1988d670c593e65d7d36cf: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 1 priced token = $3,444,286, of it $3,444,286 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $6.4M of deposits against $2.9M of debt, so $3.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
