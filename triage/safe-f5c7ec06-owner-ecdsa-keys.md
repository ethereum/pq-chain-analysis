---
id: safe-f5c7ec06-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1733814
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the roles module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  fn: "getOwners()(address[])"
  is: ["0x49342b7bfada75dbb8fe61253781ba8e72e198e5", "0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x49342b7bfada75dbb8fe61253781ba8e72e198e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  fn: "nonce()(uint256)"
  is: 32
  says: "the Safe has run 32 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xb2042e0b1fcb122de08d9d1f145bdb3ced759914"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xb2042e0b1fcb122de08d9d1f145bdb3ced759914"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2", "0x8480bd34d0fd384fd5548c75b797738d52804657"], "0x0000000000000000000000000000000000000001"]
  says: "two accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  code: "0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"
  is: empty
  says: "0x57de9c31 has no code: a plain key"
  for: [what, action, notes]
- id: role-member-2
  call: "0x8480bd34d0fd384fd5548c75b797738d52804657"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x8480bd34 is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: role-member-2-owners
  call: "0x8480bd34d0fd384fd5548c75b797738d52804657"
  fn: "getOwners()(address[])"
  is: ["0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"]
  says: "the owner of that Safe"
  for: [what, notes]
- id: role-limits
  source: "0xb2042e0b1fcb122de08d9d1f145bdb3ced759914"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xb2042e0b1fcb122de08d9d1f145bdb3ced759914"
  fn: "owner()(address)"
  is: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b2042e0b1fcb122de08d9d1f145bdb3ced759914"
  from: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0d3707c569ff8c87fa923d3823ec5d81c98be78"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"]
  is: 530687120702874936268
  says: "the Safe holds 531 iETHv2"
  for: [what, evidence-3]
- id: taken
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cc4c3649411b563cc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822fab38e5a02815ff3dfd3422dd7d1b5a3031d83c85578135fafe263db49516ef36562c05854f821ba579f07a293bb18b3d30b07f1c3159b293a139fdd75274941b3f3dccb174ef1319e612e6afd5e2a3763916bc3c7b03bf308961ca660608747f37dbe9531739188084bccdaf6b2abf3d2d6d06ecbdad851c822ac4d960221cc61c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the iETHv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cc4c3649411b563cc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822fab38e5a02815ff3dfd3422dd7d1b5a3031d83c85578135fafe263db49516ef36562c05854f821ba579f07a293bb18b3d30b07f1c3159b293a139fdd75274941b3f3dccb174ef1319e612e6afd5e2a3763916bc3c7b03bf308961ca660608747f37dbe9531739188084bccdaf6b2abf3d2d6d06ecbdad851c822ac4d960221cc61c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cc4c3649411b563cc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822fab38e5a02815ff3dfd3422dd7d1b5a3031d83c85578135fafe263db49516ef36562c05854f821ba579f07a293bb18b3d30b07f1c3159b293a139fdd75274941b3f3dccb174ef1319e612e6afd5e2a3763916bc3c7b03bf308961ca660608747f37dbe9531739188084bccdaf6b2abf3d2d6d06ecbdad851c822ac4d960221cc61c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000049342b7bfada75dbb8fe61253781ba8e72e198e5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000049342b7bfada75dbb8fe61253781ba8e72e198e5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xbbfc8683c8fe8cf73777fede7ab9574935fea0a4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"]
  is: 4896469718368285411806
  says: "the Safe holds 4,896 earnETH"
  for: [what, notes]
- id: taken-2
  call: "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"
  data: "0x6a761202000000000000000000000000bbfc8683c8fe8cf73777fede7ab9574935fea0a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000109702af23f5ea0c9de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082448b9632a12ee35602c5e22c0fd7efc1b8d95083eb88196868142b3bdd2f004671962bdad6ad41b3b66b95e26544732df1b1c001d225cda9b725eee039d8cc531b888ca0976b8d726370348a14d94d2f20d5d9424751f79972458a3e3d70031a8a3d38a64a943a32f1b48f5d67973583da0b85374a494d77c81e19486c584a125f1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,896 earnETH to a stranger"
  for: [what, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089"]
  is: 1132817432071882704214
  says: "the Safe holds 1,133 stETH"
  for: [what, notes]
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

This Safe obeys both its owners, ECDSA keys. A quantum attacker who derives both can take all it holds, above all 4,896 earnETH and 1,133 stETH. One owner alone can act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [iETHv2](https://etherscan.io/address/0xa0d3707c569ff8c87fa923d3823ec5d81c98be78?a=0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf5c7ec06ff5f4dfa8e29d8d900bf65353f103089: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $1,733,814
- Roles module 0xb2042e0b: one of the owners, and a Safe with one owner, can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module keeps obeying that key when the owners change, so it has to be disabled too. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,896 earnETH ($7.7M), 1,133 stETH ($1.7M), 531 iETHv2 ($1.0M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
