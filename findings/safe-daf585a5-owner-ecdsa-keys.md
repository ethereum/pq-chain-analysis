---
id: safe-daf585a5-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9145
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap each owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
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
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  fn: "getOwners()(address[])"
  is: ["0xc8b85da20d4dcfcedc760e0ae8464bf3dbbe4b35", "0x2d6a58cde770225a662ebb93104f319c82371d3c", "0xf938e27bc589d4e3b5721ea0e4af4025bcf424ae", "0x8341367d961af06e8e013258e6dbe5c083558539", "0x36810dd5c36d8c4d33ae119695b2164a4bfd4c1a"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc8b85da20d4dcfcedc760e0ae8464bf3dbbe4b35"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2d6a58cde770225a662ebb93104f319c82371d3c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf938e27bc589d4e3b5721ea0e4af4025bcf424ae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8341367d961af06e8e013258e6dbe5c083558539"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x36810dd5c36d8c4d33ae119695b2164a4bfd4c1a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  fn: "nonce()(uint256)"
  is: 400
  says: "the Safe has run 400 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7407974ddbf539e552f1d051e44573090912cc3d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the contract of DeFi Saver's automation"
  for: [what, action, notes]
- id: module-executor
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys the executor that DeFi Saver's registry names"
  for: [what, action, notes]
- id: module-runs
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe.Operation.DelegateCall"
  says: "the module runs any code that executor names, as this Safe"
  for: [what, action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "DeFi Saver's owner Safe can put another executor in the registry"
  for: [what, action, notes]
- id: registry-need
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three of its owners"
  for: [what, action, notes]
- id: module-wait
  call: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  fn: "entries(bytes4)(address,uint256,uint256,bool,bool,bool)"
  args: ["0x0c1dc439"]
  is: ["0x3727c31d4d4c5270290ffb20c4c358c84c0792c9", 604800, 0, false, false, true]
  says: "a change of that executor in the registry waits 604,800 seconds, seven days"
  for: [what, notes]
- id: module-off
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"]
  is: 2979753974
  says: "the Safe holds 29.80 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000011c2be65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082982d63a5ee42392e95aadb4a22257d012454ac16e100d7e977c0cc207612a6e856e3e8948c3d06bdf357d4683880836e22c0be22f09f80772b29d94084fd34c31c7d82912bb8bd0a54f469517e217f859eccc625565e5b12ec6310444129cdb4335b350392692112cffc3286ce5b664daf3bb47daa19eb1cf287ed2072cca34ee31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 2.98 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000011c2be65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082982d63a5ee42392e95aadb4a22257d012454ac16e100d7e977c0cc207612a6e856e3e8948c3d06bdf357d4683880836e22c0be22f09f80772b29d94084fd34c31c7d82912bb8bd0a54f469517e217f859eccc625565e5b12ec6310444129cdb4335b350392692112cffc3286ce5b664daf3bb47daa19eb1cf287ed2072cca34ee31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000011c2be65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082982d63a5ee42392e95aadb4a22257d012454ac16e100d7e977c0cc207612a6e856e3e8948c3d06bdf357d4683880836e22c0be22f09f80772b29d94084fd34c31c7d82912bb8bd0a54f469517e217f859eccc625565e5b12ec6310444129cdb4335b350392692112cffc3286ce5b664daf3bb47daa19eb1cf287ed2072cca34ee31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8b85da20d4dcfcedc760e0ae8464bf3dbbe4b35000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8b85da20d4dcfcedc760e0ae8464bf3dbbe4b35000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55"]
  is: [142613203617309, 94941721732591, 20574973197429, 8500, 8100, 1276796132011798004]
  says: "Aave counts $1.4M of this Safe's deposits and $0.9M of its debt"
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Two test owner keys send 2.98 aEthWBTC at the block and the real Safe refuses it; the module's executor waits seven days in the registry."
  claims: "fd593355dd283a0adccc5e19c20425f5c57ba6f2aa0d7293a2908cc2501eccc3"
related: []
---

## What happens

This Safe obeys two of its five owners, all ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 29.80 aEthWBTC, less the $0.9M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 2.98 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdaf585a5869ca7c1c0b1b9896ecdf314668d3f55: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.10 ETH + 2 priced tokens = $9,145
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,426,132 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.4M of deposits against $0.9M of debt, so $0.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read for #6709 from Etherscan's full lists of the Safe's transfers up to block 26,738,500, by full address and with every payment counted, not re-run here. It covers ETH, the tokens Aave's oracle prices and their Aave deposits, at that block's prices. The owners' accounts paid in $0.5M and took out nothing; the Safe 0x790882cc left $4.8M. That is the owners' too: its three owners all own this Safe, and its own money, $17.8M, all came from one of them, 0x8341367d, who had it from three accounts with over 15 million transactions each, which reads as an exchange. Other accounts left $8.3M, the largest 0x6cc5f688 with $2.5M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-30: read and confirmed for #6709, with a check for the module's seven-day wait; the amounts under Checks recounted.
