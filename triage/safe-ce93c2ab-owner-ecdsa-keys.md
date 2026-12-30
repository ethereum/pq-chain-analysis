---
id: safe-ce93c2ab-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce93c2ab2af688d036aa33b115e6852bf893d9f5#code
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
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  fn: "getOwners()(address[])"
  is: ["0xf0317cd8414aaf765c7d21b785275743602e5e8e", "0x9f52c0a60be749293e62244e36e366ac1a61caeb", "0xeb0f65fe8b1de7a2c7359950bd396f3cdfdc4cfe"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf0317cd8414aaf765c7d21b785275743602e5e8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9f52c0a60be749293e62244e36e366ac1a61caeb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xeb0f65fe8b1de7a2c7359950bd396f3cdfdc4cfe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  fn: "nonce()(uint256)"
  is: 20
  says: "the Safe has run 20 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x01f466f5b09a94064fce8bbf81d02ce94e832032"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0x01f466f5b09a94064fce8bbf81d02ce94e832032"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xfccd15baff0777df967b7549cc442c2cfd9bf220"], "0x0000000000000000000000000000000000000001"]
  says: "one account may act through it"
  for: [what, action, notes]
- id: role-member-is
  call: "0xfccd15baff0777df967b7549cc442c2cfd9bf220"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0xfccd15ba is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: role-member-is-owners
  call: "0xfccd15baff0777df967b7549cc442c2cfd9bf220"
  fn: "getOwners()(address[])"
  is: ["0xa831f60d128240c4a96ce01dba29c2a38616d876", "0xc78aa0c6d68dcc04cf1caf75734589f99bc74987"]
  says: "the two owners of that Safe"
  for: [what, notes]
- id: role-limits
  source: "0x01f466f5b09a94064fce8bbf81d02ce94e832032"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0x01f466f5b09a94064fce8bbf81d02ce94e832032"
  fn: "owner()(address)"
  is: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0xe009cfde000000000000000000000000000000000000000000000000000000000000000100000000000000000000000001f466f5b09a94064fce8bbf81d02ce94e832032"
  from: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xce93c2ab2af688d036aa33b115e6852bf893d9f5"]
  is: 4776201359635778379732958
  says: "the Safe holds 4,776,201 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003f36664ff1565895c57de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c0dbba1d42409007d2ed2e1044380500d91c9c4befc072f35ebd04925d44e06d5c4dd4e3326950ca74d3ed7478316825e1c686de48edd1418ae542c0944ff8be1b37b26f1ae1c863d17e1d77928fd96a130ae8aa200442cead280817955ea5597c4cd0342d29f3e8a01a237667e04aaebba01b865321b2d3ae7b2eaed319ce03751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xce93c2ab2af688d036aa33b115e6852bf893d9f5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003f36664ff1565895c57de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c0dbba1d42409007d2ed2e1044380500d91c9c4befc072f35ebd04925d44e06d5c4dd4e3326950ca74d3ed7478316825e1c686de48edd1418ae542c0944ff8be1b37b26f1ae1c863d17e1d77928fd96a130ae8aa200442cead280817955ea5597c4cd0342d29f3e8a01a237667e04aaebba01b865321b2d3ae7b2eaed319ce03751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003f36664ff1565895c57de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c0dbba1d42409007d2ed2e1044380500d91c9c4befc072f35ebd04925d44e06d5c4dd4e3326950ca74d3ed7478316825e1c686de48edd1418ae542c0944ff8be1b37b26f1ae1c863d17e1d77928fd96a130ae8aa200442cead280817955ea5597c4cd0342d29f3e8a01a237667e04aaebba01b865321b2d3ae7b2eaed319ce03751c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xce93c2ab2af688d036aa33b115e6852bf893d9f5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f0317cd8414aaf765c7d21b785275743602e5e8e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xce93c2ab2af688d036aa33b115e6852bf893d9f5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f0317cd8414aaf765c7d21b785275743602e5e8e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,776,201 USDY. Another Safe (2 of 2) can act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xce93c2ab2af688d036aa33b115e6852bf893d9f5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0xce93c2ab2af688d036aa33b115e6852bf893d9f5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xce93c2ab2af688d036aa33b115e6852bf893d9f5: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- Roles module 0x01f466f5: another Safe (2 of 2) can make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $5,349,346 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
