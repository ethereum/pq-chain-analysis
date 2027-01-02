---
id: gnosissafe-7a45d0dc-owner-ecdsa-keys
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
  address: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a45d0dc2699a8d57c69b196715c1bbf3302952c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3402374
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
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  fn: "getOwners()(address[])"
  is: ["0x0f922a15561dbad53b8f6ed25be18897e7c5c5ea"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0f922a15561dbad53b8f6ed25be18897e7c5c5ea"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  fn: "nonce()(uint256)"
  is: 58
  says: "the Safe has run 58 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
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
- id: module-off
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  is: 18201004058
  says: "the Safe holds 182 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000010f37520600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004164256f3beca3c83dfe338d1667681115d92174aae5093cf1e95b81cbc847082a0d2eeea2a0fa097443f8b703963b3d1f5326596f1ca1f0299630fb6b65c9af2e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 45.50 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000010f37520600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004164256f3beca3c83dfe338d1667681115d92174aae5093cf1e95b81cbc847082a0d2eeea2a0fa097443f8b703963b3d1f5326596f1ca1f0299630fb6b65c9af2e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  is: [958070883510182, 624248789962392, 151788625680855, 8490, 8100, 1303147633074030958]
  says: "Aave counts $9.6M of this Safe's deposits and $6.2M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 24428155
  to: 24428155
  min: 1
  has: "00000000000000000000000000000000000000000000001e815f19f975e46319"
  says: "owner 0x0f922a15 paid 563 aEthWETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  tx: "0xdcfcb97a2cfa2ceffcaa85aff621aadb7b5ba2e445eb9bf7ec779811959ef2e9"
  to: "0x7a45d0dc2699a8d57c69b196715c1bbf3302952c"
  ok: true
  says: "owner 0x0f922a15 paid 563 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26465396
  to: 26465396
  min: 1
  has: "000000000000000000000000000000000000000000000000000000003d8a7171"
  says: "owner 0x0f922a15 paid 10.32 cbBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26725922
  to: 26725922
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000029b92701"
  says: "owner 0x0f922a15 paid 7.00 cbBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26564214
  to: 26564214
  min: 1
  has: "0000000000000000000000000000000000000000000000000000002e90edd12c"
  says: "owner 0x0f922a15 paid 200,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26568683
  to: 26568683
  min: 1
  has: "00000000000000000000000000000000000000000000000000000022ecb25c64"
  says: "owner 0x0f922a15 paid 150,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-7
  logs: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26675469
  to: 26675469
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000011e5e088"
  says: "owner 0x0f922a15 paid 3.00 cbBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-8
  logs: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000f922a15561dbad53b8f6ed25be18897e7c5c5ea", "0x0000000000000000000000007a45d0dc2699a8d57c69b196715c1bbf3302952c"]
  from: 26647655
  to: 26647655
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000011e2601a"
  says: "owner 0x0f922a15 paid 3.00 cbBTC into the Safe"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: its one ECDSA owner, no guard; one test key moves 45.50 aEthcbBTC, refused without it; whole life read: only the owner paid in; 563 ETH now counted once"
  claims: "87bce554e6edf02fa0f32d91ee304f6b963cb0a914b924f9f3ee0218e4c3251d"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $3,402,374 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "fb8428519be2010259dba7cd531dd8772b275e7b3eaee34e2e8901cb210e9037"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 182 aEthcbBTC, less the $6.2M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7a45d0dc2699a8d57c69b196715c1bbf3302952c#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 45.50 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0x7a45d0dc2699a8d57c69b196715c1bbf3302952c) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7a45d0dc2699a8d57c69b196715c1bbf3302952c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $3,402,374, of it $3,402,374 on deposit, net of debt
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $9.6M of deposits against $6.2M of debt, so $3.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions, which show what a protocol pays straight to the owner. Only the owner paid in: $12.2M at Aave's prices at the block, most of it 174 aEthcbBTC. $2.5M went back out, and the Safe repaid $6.2M that the owner owed Aave. The 563 aEthWETH and the 563 ETH cited are the same money, taken out and paid in again. Much of the cbBTC had come to the owner's account from 0xa9d1e08c, a verified HotWallet contract. So the balance is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and rewrote the note on whose money it is, which had counted 563 ETH twice. `whose` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
