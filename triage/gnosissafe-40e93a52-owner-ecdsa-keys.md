---
id: gnosissafe-40e93a52-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7310119
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable MakinaX's module, or give it a post-quantum operator; then swap each owner for a post-quantum signer contract."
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
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "getOwners()(address[])"
  is: ["0x8c2aeccef3b3634d039c96993577f80d3278fee8", "0x5f411b4485741e5a437fcc1ef103fbeb461158ca", "0xe32e3bd2ec560513cab4757564ca50d13caf9f7f"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8c2aeccef3b3634d039c96993577f80d3278fee8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5f411b4485741e5a437fcc1ef103fbeb461158ca"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe32e3bd2ec560513cab4757564ca50d13caf9f7f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0x5f411b4485741e5a437fcc1ef103fbeb461158ca"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "nonce()(uint256)"
  is: 798
  says: "the Safe has run 798 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, MakinaX's"
  for: [what, action, notes]
- id: operator
  call: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  fn: "isOperator(address)(bool)"
  args: ["0x5a86d9c35ad526d836cb689ceae044ae29d18ea9"]
  is: true
  says: "0x5a86d9c3 is an operator of the module"
  for: [what, action, notes]
- id: operator-key
  code: "0x5a86d9c35ad526d836cb689ceae044ae29d18ea9"
  is: empty
  says: "the operator has no code: a plain key"
  for: [what, action, notes]
- id: operator-swap
  source: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  file: MakinaXModule.sol
  line: 213
  has: "whenOperational onlyOperator {"
  says: "an operator can swap the Safe's tokens through it"
  for: [what, action, notes]
- id: swap-loss
  call: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  fn: "maxSwapLossBps()(uint256)"
  is: 20
  says: "a swap may lose at most 20 hundredths of a percent"
  for: [what, notes]
- id: mode
  call: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  fn: "operatingMode()(uint8)"
  is: 1
  says: "its mode is 1, in which that limit is enforced"
  for: [what, notes]
- id: mode-rule
  source: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  file: MakinaXModule.sol
  line: 309
  has: "operatingMode != OperatingMode.OPEN"
  says: "every mode but the open one, 0, enforces the limits"
  for: [what, notes]
- id: no-instructions
  call: "0x328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  fn: "allowedInstrRoot()(bytes32)"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no instruction for managing positions is allowed"
  for: [notes]
- id: module-off
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000328fb6653a6b9e88e567fbb7476c5fd748df97b0"
  from: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2d62109243b87c4ba3ee7ba1d91b0dd0a074d7b1"
  fn: "balanceOf(address)(uint256)"
  args: ["0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"]
  is: 39831791748561400069691
  says: "the Safe holds 39,832 aEthrsETH"
  for: [what, evidence-3]
- id: taken
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  data: "0x6a7612020000000000000000000000002d62109243b87c4ba3ee7ba1d91b0dd0a074d7b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000047f9e7b694d096b768000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d092736a593d6ae9dd0222ad3616ea782dd9a30125e5e2b70cb2f0c5731c21cf5d8ce52c93712cb28ba0a17673640f85e8b457a8631c65d38ce7e4b212e5a56c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 1,328 of the aEthrsETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  data: "0x6a7612020000000000000000000000002d62109243b87c4ba3ee7ba1d91b0dd0a074d7b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000047f9e7b694d096b768000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d092736a593d6ae9dd0222ad3616ea782dd9a30125e5e2b70cb2f0c5731c21cf5d8ce52c93712cb28ba0a17673640f85e8b457a8631c65d38ce7e4b212e5a56c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008c2aeccef3b3634d039c96993577f80d3278fee8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008c2aeccef3b3634d039c96993577f80d3278fee8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"]
  is: [6645692962494400, 5912066660772949, 0, 9500, 0, 1067885170554599129]
  says: "Aave counts $66.5M of this Safe's deposits and $59.1M of its debt"
  for: [what, justification, notes]
- id: owners-then
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "getOwners()(address[])"
  at: 26643726
  is: ["0x8c2aeccef3b3634d039c96993577f80d3278fee8", "0x5f411b4485741e5a437fcc1ef103fbeb461158ca", "0xe32e3bd2ec560513cab4757564ca50d13caf9f7f"]
  says: "this Safe's owners when 0xd164a2e9 last paid it"
  for: [whose, notes]
- id: owners-then-threshold
  call: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  fn: "getThreshold()(uint256)"
  at: 26643726
  is: 1
  says: "and it needed 1 of them"
  for: [whose, notes]
- id: payer-owners
  call: "0xd164a2e919ba9e3e51efde85ceba29dc2aa21781"
  fn: "getOwners()(address[])"
  at: 26643726
  is: ["0x8c2aeccef3b3634d039c96993577f80d3278fee8", "0xe32e3bd2ec560513cab4757564ca50d13caf9f7f"]
  says: "the paying Safe's owners then: two of this Safe's three"
  for: [whose, notes]
- id: payer-owners-threshold
  call: "0xd164a2e919ba9e3e51efde85ceba29dc2aa21781"
  fn: "getThreshold()(uint256)"
  at: 26643726
  is: 1
  says: "and it needed 1 of them"
  for: [whose, notes]
- id: payer-pays
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000d164a2e919ba9e3e51efde85ceba29dc2aa21781", "0x00000000000000000000000040e93a52f6af9fcd3b476aedadd7feabd9f7aba8"]
  from: 26643726
  to: 26643726
  min: 1
  has: "0000000000000000000000000000000000000000000000939ca3519a1a80d528"
  says: "Safe 0xd164a2e9 paid 2,723 WETH into this Safe"
  for: [whose, notes]
- id: payer-first-pay
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000d164a2e919ba9e3e51efde85ceba29dc2aa21781", "0x00000000000000000000000040e93a52f6af9fcd3b476aedadd7feabd9f7aba8"]
  from: 26377033
  to: 26377033
  min: 1
  has: "0000000000000000000000000000000000000000000000624580bd7c8d9aa127"
  says: "and 1,813 WETH earlier"
  for: [whose, notes]
- id: payer-source
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008c2aeccef3b3634d039c96993577f80d3278fee8", "0x000000000000000000000000d164a2e919ba9e3e51efde85ceba29dc2aa21781"]
  from: 25301356
  to: 25301356
  min: 1
  has: "00000000000000000000000000000000000000000000009e093fe6e315b23d6a"
  says: "the paying Safe's own money: owner 0x8c2aecce paid 2,915 wstETH into it"
  for: [whose, notes]
- id: paid-by-other
  tx: "0x3be37b3db626f192b8092a9ec2d89d1e60a887586d667d76bb7556cbb04c42ed"
  to: "0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8"
  ok: true
  says: "0x33566c9d, not an owner, paid 8,427 ETH into this Safe"
  for: [whose, notes]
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

This Safe obeys one of its three owners; two are ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 39,832 aEthrsETH, less the $59.1M it owes Aave. MakinaX's module also lets one more key swap its tokens, at a loss of up to 0.2% each time.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8#readProxyContract) needs one of its three owners; two are keys and one is itself a Safe.
- In a simulation, one test key in the owner's place makes the Safe send 1,328 [aEthrsETH](https://etherscan.io/address/0x2d62109243b87c4ba3ee7ba1d91b0dd0a074d7b1?a=0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $7,310,119, of it $7,310,119 on deposit, net of debt
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- MakinaX's module is a separate key set of one operator, found from the module's OperatorAdded events (one, block 26,628,322). It can swap within limits and cannot send the money away by itself. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $66.5M of deposits against $59.1M of debt, so $7.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order, not re-run here beyond the checks. Safe 0xd164a2e9 paid in 12,077 WETH over seven payments. Two of this Safe's owners own it, and either can act for both (checks owners-then, payer-owners). At each payment at least 67% of what it held was theirs, most of it from owner 0x8c2aecce (check payer-source), and only that share counts here. 0x33566c9d paid in 15,627 ETH, and nothing shows whose that is. Of what the Safe holds now, 89% is the owners' in proportion, 90% with the newest money spent first, and 76% if the owners' withdrawals come off their own part. So `whose` is mixed.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` left open again: other accounts paid in too, or the payments cited no longer cover the balance after what left (#6709).
- 2027-01-01: `whose` set to mixed: a Safe of the same owners paid in, counted by its own share (#6677, #6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
