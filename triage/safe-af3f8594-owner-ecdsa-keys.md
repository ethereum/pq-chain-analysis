---
id: safe-af3f8594-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf3f8594261bbb4b913b21870614262981bcb9ef#code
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
action: "Disable the roles module, or give it a post-quantum account; then swap each owner for a post-quantum signer contract."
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
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  fn: "getOwners()(address[])"
  is: ["0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2", "0x49342b7bfada75dbb8fe61253781ba8e72e198e5"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x49342b7bfada75dbb8fe61253781ba8e72e198e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x11b86027db6709259942a2d31142c4700f18f880"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0x11b86027db6709259942a2d31142c4700f18f880"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2", "0x8480bd34d0fd384fd5548c75b797738d52804657"], "0x0000000000000000000000000000000000000001"]
  says: "two accounts may act through it"
  for: [what, action, notes]
- id: role-key
  code: "0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"
  is: empty
  says: "the first has no code: a plain key"
  for: [what, action, notes]
- id: role-safe
  call: "0x8480bd34d0fd384fd5548c75b797738d52804657"
  fn: "getOwners()(address[])"
  is: ["0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2"]
  says: "the second is a Safe whose one owner is that same key"
  for: [what, action, notes]
- id: role-limits
  source: "0x11b86027db6709259942a2d31142c4700f18f880"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0x11b86027db6709259942a2d31142c4700f18f880"
  fn: "owner()(address)"
  is: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0xe009cfde000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011b86027db6709259942a2d31142c4700f18f880"
  from: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x927709711794f3de5ddbf1d176bee2d55ba13c21"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaf3f8594261bbb4b913b21870614262981bcb9ef"]
  is: 11700000000000385932942
  says: "the Safe holds 11,700 aEthosETH"
  for: [what, evidence-3]
- id: taken
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003f6d0301130954e30e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082babfd7622aa01d92d309b665fc0d3ecd00af54857feeb6afbbbca3a8f48fcc01515ea868947bf821126301894fc0f78a9169e5563d4f455ad3419959ca47f8f31cdbb361832bca84cb14e89103914fe1394933dcfe3c6ce8c28b34d986017f24d26112805d6927674908eac7b0e0594fc4bccc09d09050893a3d13afe9285081551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaf3f8594261bbb4b913b21870614262981bcb9ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 1,170 of the aEthosETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003f6d0301130954e30e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082babfd7622aa01d92d309b665fc0d3ecd00af54857feeb6afbbbca3a8f48fcc01515ea868947bf821126301894fc0f78a9169e5563d4f455ad3419959ca47f8f31cdbb361832bca84cb14e89103914fe1394933dcfe3c6ce8c28b34d986017f24d26112805d6927674908eac7b0e0594fc4bccc09d09050893a3d13afe9285081551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0x6a761202000000000000000000000000927709711794f3de5ddbf1d176bee2d55ba13c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003f6d0301130954e30e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082babfd7622aa01d92d309b665fc0d3ecd00af54857feeb6afbbbca3a8f48fcc01515ea868947bf821126301894fc0f78a9169e5563d4f455ad3419959ca47f8f31cdbb361832bca84cb14e89103914fe1394933dcfe3c6ce8c28b34d986017f24d26112805d6927674908eac7b0e0594fc4bccc09d09050893a3d13afe9285081551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaf3f8594261bbb4b913b21870614262981bcb9ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000057de9c311e72ee105e5d0a2f6265ef45c9f2eea2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000057de9c311e72ee105e5d0a2f6265ef45c9f2eea2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xaf3f8594261bbb4b913b21870614262981bcb9ef"]
  is: [1948886930378764, 1598211062438627, 0, 9500, 0, 1158446858098207638]
  says: "Aave counts $19.5M of this Safe's deposits and $16.0M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xa0d3707c569ff8c87fa923d3823ec5d81c98be78"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaf3f8594261bbb4b913b21870614262981bcb9ef"]
  is: 5639565755261877324211
  says: "the Safe holds 5,640 iETHv2"
  for: [what, notes]
- id: taken-2
  call: "0xaf3f8594261bbb4b913b21870614262981bcb9ef"
  data: "0x6a761202000000000000000000000000a0d3707c569ff8c87fa923d3823ec5d81c98be780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000131b8b266b5f1bd89b300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008215a4a2b7be86bed4392a15f2d96f9a9e581d3fa07b9366bb20bbccdda9eb666a50a15316d7d530f31159125cb63238ec96d003ac7959af8a3c366dae223c95fc1cb985ad8c8aff4ea7146c3b7f40619dd70ad08a6428616f6b29f678b6d02f5fbf38f330ee65aa79ddff77e7bf0e6b3eeb052e3303d63b898149da74dc0e11775b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaf3f8594261bbb4b913b21870614262981bcb9ef":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 5,640 iETHv2 to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xbbfc8683c8fe8cf73777fede7ab9574935fea0a4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaf3f8594261bbb4b913b21870614262981bcb9ef"]
  is: 3104303126588349667187
  says: "the Safe holds 3,104 earnETH"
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

This Safe obeys both its owners, ECDSA keys. A quantum attacker who derives both can take what it holds, above all 11,700 aEthosETH, 5,640 iETHv2 and 3,104 earnETH, less the $16.0M it owes Aave. One owner alone can also act for it through a roles module, within the limits the owners set there.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xaf3f8594261bbb4b913b21870614262981bcb9ef#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 1,170 [aEthosETH](https://etherscan.io/address/0x927709711794f3de5ddbf1d176bee2d55ba13c21?a=0xaf3f8594261bbb4b913b21870614262981bcb9ef) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xaf3f8594261bbb4b913b21870614262981bcb9ef: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- The Roles module obeys owner 0x57de9c31 alone, and keeps obeying that key when the owners change, so it has to be disabled too. What its role allows was not read, so nothing here says how much that key alone can take. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 11,700 aEthosETH ($19.5M), 5,640 iETHv2 ($10.7M), 3,104 earnETH ($4.9M), 774 osETH ($1.3M). It owes $16.0M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $19.5M of deposits against $16.0M of debt, so $3.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
