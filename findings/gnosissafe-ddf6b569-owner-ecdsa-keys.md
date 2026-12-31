---
id: gnosissafe-ddf6b569-owner-ecdsa-keys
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
  address: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddf6b5699b0c03382d9b45c8434d206890985e7e#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  fn: "getOwners()(address[])"
  is: ["0xfb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  fn: "nonce()(uint256)"
  is: 245
  says: "the Safe has run 245 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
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
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xddf6b5699b0c03382d9b45c8434d206890985e7e"]
  is: 533913373923564239648
  says: "the Safe holds 534 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000e78c4ac65042d5d9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100224d39d837809ba3e7dd2bf6e28f355d7130cf22e7d6c027e30271506bdc4279f71093734763ec87d110a59ba4520b97e3a1cf0e88aa7c84e50ddb1d8378fe1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xddf6b5699b0c03382d9b45c8434d206890985e7e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 267 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000e78c4ac65042d5d9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100224d39d837809ba3e7dd2bf6e28f355d7130cf22e7d6c027e30271506bdc4279f71093734763ec87d110a59ba4520b97e3a1cf0e88aa7c84e50ddb1d8378fe1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xddf6b5699b0c03382d9b45c8434d206890985e7e"]
  is: [229088043981252, 135889215568344, 44036534174531, 8164, 7854, 1376407359674985432]
  says: "Aave counts $2.3M of this Safe's deposits and $1.4M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a", "0x000000000000000000000000ddf6b5699b0c03382d9b45c8434d206890985e7e"]
  from: 23285346
  to: 23285346
  min: 1
  has: "000000000000000000000000000000000000000000000000000000746a528800"
  says: "owner 0xfb4b6b88 paid 500,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a", "0x000000000000000000000000ddf6b5699b0c03382d9b45c8434d206890985e7e"]
  from: 24930994
  to: 24930994
  min: 1
  has: "0000000000000000000000000000000000000000000052cce133d61e9768ba1d"
  says: "owner 0xfb4b6b88 paid 391,013 USDe into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fb4b6b889e8ba9e1aa424dad4da9f8ba6b83bb0a", "0x000000000000000000000000ddf6b5699b0c03382d9b45c8434d206890985e7e"]
  from: 24930965
  to: 24930965
  min: 1
  has: "00000000000000000000000000000000000000000000000000000052b1c1a837"
  says: "owner 0xfb4b6b88 paid 355,170 USDC into the Safe"
  for: [whose, notes]
- id: compound-uni
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "userCollateral(address,address)(uint128,uint128)"
  args: ["0xddf6b5699b0c03382d9b45c8434d206890985e7e", "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"]
  is: [28623801071790186794375, 0]
  says: "Compound holds 28,624 of this Safe's UNI as collateral"
  for: [notes]
- id: compound-debt
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "borrowBalanceOf(address)(uint256)"
  args: ["0xddf6b5699b0c03382d9b45c8434d206890985e7e"]
  is: 59323004189
  says: "against 59,323 USDC it owes there"
  for: [notes]
- id: compound-run
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  data: "0xc3b35a7e00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f984000000000000000000000000000000000000000000000183ecc266d94ee00000"
  from: "0xddf6b5699b0c03382d9b45c8434d206890985e7e"
  is: "0x"
  says: "the Safe can send 7,156 of that UNI to a stranger"
  for: [notes]
- id: compound-other
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  data: "0x26441318000000000000000000000000ddf6b5699b0c03382d9b45c8434d206890985e7e00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f984000000000000000000000000000000000000000000000183ecc266d94ee00000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "nobody else can"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: One test owner key sends 267 aEthwstETH at the block and the real Safe refuses it; the Compound collateral and debt are read at the block."
  claims: "2bd64abc570e56883db6c9f79a7d9c1a4c46a52c99e2893e1c4a561adabfe84e"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 534 aEthwstETH, less the $1.4M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xddf6b5699b0c03382d9b45c8434d206890985e7e#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 267 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xddf6b5699b0c03382d9b45c8434d206890985e7e) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xddf6b5699b0c03382d9b45c8434d206890985e7e: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $0
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,290,511 at the block, by those protocols' own prices, before the debt against them.
- Left out of that sum: Compound, $129,000 of UNI against $59,000 of debt (checks `compound-*`).
- Aave counts $2.3M of deposits against $1.4M of debt, so $0.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions, which show what a protocol pays straight to the owner. Only the owner paid in, $8.0M at Aave's prices at the block, and a DSProxy that the owner owns and funded itself, $1.4M. $7.6M went back out. The payments cited are three of many. No private account's money passed through the owner in any size. So the balance is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and rewrote the note on whose money it is. `whose` stands.
- 2026-12-31: #6709: corrected by its confirmer, who had missed the money in Compound.
