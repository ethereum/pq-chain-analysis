---
id: safe-1cde180f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cde180fd33935c744623d655696eb3a77e5d891#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  fn: "getOwners()(address[])"
  is: ["0x93f96d0775e3d915228bab5e91f5ef09262847aa", "0x0304c4989c0e91ee0eaf7ffb96cc116cfa0ec5e3", "0x2629acc5ae26f08fa74add1725f9fee637dfdf65", "0xc58a05c29a90a8b9a22d254fc8d694e61e3518b3", "0xd3b3f842931b5e1b3c8a4faf26889ab5e4b34cfc"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0304c4989c0e91ee0eaf7ffb96cc116cfa0ec5e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2629acc5ae26f08fa74add1725f9fee637dfdf65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc58a05c29a90a8b9a22d254fc8d694e61e3518b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd3b3f842931b5e1b3c8a4faf26889ab5e4b34cfc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-need
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  fn: "nonce()(uint256)"
  is: 583
  says: "the Safe has run 583 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x927709711794f3de5ddbf1d176bee2d55ba13c21"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1cde180fd33935c744623d655696eb3a77e5d891"]
  is: 3899999988225224709807
  says: "the Safe holds 3,900 aEthosETH"
  for: [what, evidence-3]
- id: taken
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003860e636fcf33cb0b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c60516fe7b3e63c8ae2dd44e88b924cc70dcbdcb6349ea0cdbf3b9eefb9636d84f23388b2ae9001a668b8951b4e8f4c3ce6a0fa23dfa6c997f41e202fde6ab851be089c818f605a3acd481b6b102bc1523ac90b65027bccc6901536adb077ec79a618b658a11d0801cd0b249f2170fd6df312a7721691a3541642cb67cf26329e31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cde180fd33935c744623d655696eb3a77e5d891":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 65.00 of the aEthosETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003860e636fcf33cb0b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c60516fe7b3e63c8ae2dd44e88b924cc70dcbdcb6349ea0cdbf3b9eefb9636d84f23388b2ae9001a668b8951b4e8f4c3ce6a0fa23dfa6c997f41e202fde6ab851be089c818f605a3acd481b6b102bc1523ac90b65027bccc6901536adb077ec79a618b658a11d0801cd0b249f2170fd6df312a7721691a3541642cb67cf26329e31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000003860e636fcf33cb0b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c60516fe7b3e63c8ae2dd44e88b924cc70dcbdcb6349ea0cdbf3b9eefb9636d84f23388b2ae9001a668b8951b4e8f4c3ce6a0fa23dfa6c997f41e202fde6ab851be089c818f605a3acd481b6b102bc1523ac90b65027bccc6901536adb077ec79a618b658a11d0801cd0b249f2170fd6df312a7721691a3541642cb67cf26329e31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cde180fd33935c744623d655696eb3a77e5d891":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093f96d0775e3d915228bab5e91f5ef09262847aa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1cde180fd33935c744623d655696eb3a77e5d891"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093f96d0775e3d915228bab5e91f5ef09262847aa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x1cde180fd33935c744623d655696eb3a77e5d891"]
  is: [649628974831557, 599655716311215, 0, 9500, 0, 1029169754082167516]
  says: "Aave counts $6.5M of this Safe's deposits and $6.0M of its debt"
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

This Safe runs any transaction that two of its five owners sign. Four owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take what it holds, above all 3,900 aEthosETH, less the $6.0M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1cde180fd33935c744623d655696eb3a77e5d891#readProxyContract) needs two of its five owners; four are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send 65.00 [aEthosETH](https://etherscan.io/address/0x927709711794f3de5ddbf1d176bee2d55ba13c21?a=0x1cde180fd33935c744623d655696eb3a77e5d891) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x1cde180fd33935c744623d655696eb3a77e5d891: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $6,496,290 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $6.5M of deposits against $6.0M of debt, so $0.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
