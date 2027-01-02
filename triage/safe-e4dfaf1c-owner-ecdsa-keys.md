---
id: safe-e4dfaf1c-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1815942
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  fn: "getOwners()(address[])"
  is: ["0x83b08e5ac2488b6a88b4f1b703a25959499c343c", "0xc607ac24fc7c0392bd12556e41b3001b2bd1d7fa", "0x800ac5ca9ebb55e449b1118357da868cadad61c9", "0x825f461436e8baaaeffa577b39346a6fc5f17410"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x83b08e5ac2488b6a88b4f1b703a25959499c343c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc607ac24fc7c0392bd12556e41b3001b2bd1d7fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x800ac5ca9ebb55e449b1118357da868cadad61c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x825f461436e8baaaeffa577b39346a6fc5f17410"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"]
  is: 1198363472266361192590786
  says: "the Safe holds 1,198,363 steakUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000fdc369fc187705cc2dc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f6b34351b161ba89db15c0b4aa5f00b1c9fd8962415e6ae59d4adb3ed040a3082d023b9f6d9fc5e5e016f00df6973946faa056adfe3bfb3ceb652a3b70d341ef1cf8ec54d0a3c4d6b3193ed2095dd757ea892aa4906c046a5bcaa08b6d319000fa181790c88bc3c74f2ff6772fa25f2eb7a3b0889af1788332109b15bdcc199a931b00f9469e21d06a76437e4d906cc608a40b663dfa89c9f2a5c7a309be96dc7f4e32b2527d987721eb8282a0713778c2bbb11c8b149ac031cd9e91750896cd808a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the steakUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000fdc369fc187705cc2dc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f6b34351b161ba89db15c0b4aa5f00b1c9fd8962415e6ae59d4adb3ed040a3082d023b9f6d9fc5e5e016f00df6973946faa056adfe3bfb3ceb652a3b70d341ef1cf8ec54d0a3c4d6b3193ed2095dd757ea892aa4906c046a5bcaa08b6d319000fa181790c88bc3c74f2ff6772fa25f2eb7a3b0889af1788332109b15bdcc199a931b00f9469e21d06a76437e4d906cc608a40b663dfa89c9f2a5c7a309be96dc7f4e32b2527d987721eb8282a0713778c2bbb11c8b149ac031cd9e91750896cd808a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000fdc369fc187705cc2dc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f6b34351b161ba89db15c0b4aa5f00b1c9fd8962415e6ae59d4adb3ed040a3082d023b9f6d9fc5e5e016f00df6973946faa056adfe3bfb3ceb652a3b70d341ef1cf8ec54d0a3c4d6b3193ed2095dd757ea892aa4906c046a5bcaa08b6d319000fa181790c88bc3c74f2ff6772fa25f2eb7a3b0889af1788332109b15bdcc199a931b00f9469e21d06a76437e4d906cc608a40b663dfa89c9f2a5c7a309be96dc7f4e32b2527d987721eb8282a0713778c2bbb11c8b149ac031cd9e91750896cd808a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083b08e5ac2488b6a88b4f1b703a25959499c343c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083b08e5ac2488b6a88b4f1b703a25959499c343c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,198,363 steakUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [steakUSDC](https://etherscan.io/address/0xbeef01735c132ada46aa9aa4c54623caa92a64cb?a=0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xe4dfaf1c8db1c36700e9613a7f22d958ed13565b: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $1,815,942, of it $1,381,533 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
