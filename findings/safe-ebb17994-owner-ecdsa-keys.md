---
id: safe-ebb17994-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1721271
  whose: operator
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
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  fn: "getOwners()(address[])"
  is: ["0x3719013db18c4b50a2e69283a766322b50d94687", "0xeb5ff183356d834598752580ba73266ebfe4250f"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3719013db18c4b50a2e69283a766322b50d94687"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xeb5ff183356d834598752580ba73266ebfe4250f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  fn: "nonce()(uint256)"
  is: 32
  says: "the Safe has run 32 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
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
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"]
  is: 1638358885659918726224
  says: "the Safe holds 1,638 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000016343301870f11fd1400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004186c88c5b52778a74b8b9108b7114df820b95977a5928207cba57c63b309d62fd726eac2c3a34c97ac7fbf178883773e85ff16fdcf424f00fb0afb02ca63f18e01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 410 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000016343301870f11fd1400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004186c88c5b52778a74b8b9108b7114df820b95977a5928207cba57c63b309d62fd726eac2c3a34c97ac7fbf178883773e85ff16fdcf424f00fb0afb02ca63f18e01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003719013db18c4b50a2e69283a766322b50d94687000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003719013db18c4b50a2e69283a766322b50d94687000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba"]
  is: [314925394298130, 141873280515955, 106917780979567, 8200, 7900, 1820207599241530104]
  says: "Aave counts $3.1M of this Safe's deposits and $1.4M of its debt"
  for: [what, justification, notes]
- id: smart-account
  call: "0x644e17fd072f8c4e5745e387fff9c154efd9c47d"
  fn: "owner()(address)"
  is: "0xeb5ff183356d834598752580ba73266ebfe4250f"
  says: "the paying smart account 0x644e17fd belongs to an owner of this Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One test owner key sends 410 aEthwstETH at the block and the real Safe refuses it; the paying smart account belongs to one of the two owners."
  claims: "5401a10e3043b8175b9d46a965e840e483f982304911c89132b18972d2843965"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,721,271 (was $0), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "7184fb835f670679796e9943ecc5fc011e6c0934075a61ea9842e6772faca356"
related: []
---

## What happens

This Safe obeys one of its two owners, both ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 1,638 aEthwstETH, less the $1.4M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba#readProxyContract) needs one of its two owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send 410 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xebb17994ca5a36227e98fc8ef96d4094f7d5bcba: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $1,721,271, of it $1,721,271 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $3.1M of deposits against $1.4M of debt, so $1.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts, with their own smart accounts, paid in $4.0M and took out $319k. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: read and confirmed for #6709: checks for the module's wait and the owner's smart account.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
