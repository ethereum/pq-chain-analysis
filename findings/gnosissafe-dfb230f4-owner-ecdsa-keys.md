---
id: gnosissafe-dfb230f4-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdfb230f42579f3d0fac257fb3a1d69bab7891615#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6047209
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap the owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  fn: "getOwners()(address[])"
  is: ["0x4f58985b75eec8f14c536878a19eadf4a1960d6c"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4f58985b75eec8f14c536878a19eadf4a1960d6c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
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
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdfb230f42579f3d0fac257fb3a1d69bab7891615"]
  is: 20962276811
  says: "the Safe holds 210 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001385cbd72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c1972935a05ef20e13e4a9cda2c8dab1a6ff1cf71c38fa38922115e5dc8f943a733c8714832efc8a0f0b857779671e160023561e72bd7c23386a2a1cd615ac261c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdfb230f42579f3d0fac257fb3a1d69bab7891615":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 52.41 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001385cbd72000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c1972935a05ef20e13e4a9cda2c8dab1a6ff1cf71c38fa38922115e5dc8f943a733c8714832efc8a0f0b857779671e160023561e72bd7c23386a2a1cd615ac261c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f58985b75eec8f14c536878a19eadf4a1960d6c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f58985b75eec8f14c536878a19eadf4a1960d6c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xdfb230f42579f3d0fac257fb3a1d69bab7891615"]
  is: [1233897725999866, 629983495474079, 364784851227012, 8443, 8062, 1653843695271019560]
  says: "Aave counts $12.3M of this Safe's deposits and $6.3M of its debt"
  for: [what, justification, notes]
- id: smart-account
  call: "0xf151ed2caedbda83c17ae39d6990d92909fcf529"
  fn: "isAuth(address)(bool)"
  args: ["0x4f58985b75eec8f14c536878a19eadf4a1960d6c"]
  is: true
  says: "the paying smart account 0xf151ed2c obeys the owner of this Safe"
  for: [whose, notes]
- id: compound-wsteth
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "userCollateral(address,address)(uint128,uint128)"
  args: ["0xdfb230f42579f3d0fac257fb3a1d69bab7891615", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [5094388540133920887403, 0]
  says: "Compound holds 5,094 of this Safe's wstETH as collateral"
  for: [what, notes]
- id: compound-wbtc
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "userCollateral(address,address)(uint128,uint128)"
  args: ["0xdfb230f42579f3d0fac257fb3a1d69bab7891615", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"]
  is: [14743955089, 0]
  says: "Compound holds 147 of this Safe's WBTC as collateral"
  for: [what, notes]
- id: compound-debt
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "borrowBalanceOf(address)(uint256)"
  args: ["0xdfb230f42579f3d0fac257fb3a1d69bab7891615"]
  is: 6944367812714
  says: "against 6,944,368 USDC it owes there"
  for: [what, notes]
- id: compound-run
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  data: "0xc3b35a7e00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000000000000000000000000008a156bed0323980000"
  from: "0xdfb230f42579f3d0fac257fb3a1d69bab7891615"
  is: "0x"
  says: "the Safe can send 2,547 of that wstETH to a stranger"
  for: [what, notes]
- id: compound-other
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  data: "0x26441318000000000000000000000000dfb230f42579f3d0fac257fb3a1d69bab789161500000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000000000000000000000000008a156bed0323980000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "nobody else can"
  for: [notes]
- id: used
  tx: "0x7931b1307d4af8e894fc71e1c678b67b856b011aaf2c90fdab06fe936cd90e3d"
  to: "0xf151ed2caedbda83c17ae39d6990d92909fcf529"
  ok: true
  says: "the owner's smart account put 1,151.873 wstETH up as collateral in Compound, two days before this Safe existed"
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
  note: "tools/verify_card.py, another model, from --prepare: One test owner key sends 52.41 aEthWBTC at the block and the real Safe refuses it; the Safe can also send half its Compound wstETH away."
  claims: "2a5b13aee79b9858e8e0ead0d7da7d0bd267c45a031007ca0d853dfe51185a5c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $6,047,209 equals the tool's figure (verify --value, deposits net of debt); Aave $12.3M less $6.3M is $6.0M, as the card says; changed sentences match; nothing else changed."
  claims: "8e826e99343e0fc434c3d8f8382e54c529539b55f43f21354596c9d99a4848ae"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds: $12.3M in Aave less $6.3M owed, and 5,094 wstETH and 147 WBTC in Compound less $6.9M owed. DeFi Saver's module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdfb230f42579f3d0fac257fb3a1d69bab7891615#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 52.41 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xdfb230f42579f3d0fac257fb3a1d69bab7891615) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- Sourcify for 0xdfb230f42579f3d0fac257fb3a1d69bab7891615: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $6,047,209, of it $6,047,209 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Left out of that sum: Compound, $16.8M of collateral against $6.9M of debt.
- Aave counts $12.3M of deposits against $6.3M of debt, so $6.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read for #6709 by full address up to block 26,738,500, not re-run here. The owner paid in $2.2M. The rest came from the owner's smart account 0xf151ed2c (check `smart-account`), which moved its Aave and Compound positions here: $27.0M of deposits, $13.2M of debt. Nobody else paid in. Four private accounts had sent the owner 1,151.873 wstETH ($2.2M), and it passed that on to the smart account 20 blocks later, which put it behind its Compound loan (check `used`) before this Safe existed. By the census's ruling on #6709 that use made it the owner's, so the money is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: read and confirmed for #6709: the Compound position added, checks for the module's wait and the smart account. `whose` stands, with its reason rewritten.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
