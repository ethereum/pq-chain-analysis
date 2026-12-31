---
id: gnosissafe-7c0db279-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c0db2791af5f7f71a125531b0902917ea0c2bc9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 27657583
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "getOwners()(address[])"
  is: ["0xc6b8888454be7e59649331a073e8a6fb4efb9c67", "0xd5012982682bc33b86d25abf371496375ae2264d", "0x656d9d575f904f63687a4ea8e2a6bc80922e94bc", "0x119c3e043faa997140802827f7b33903f5070bd4"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc6b8888454be7e59649331a073e8a6fb4efb9c67"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd5012982682bc33b86d25abf371496375ae2264d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x656d9d575f904f63687a4ea8e2a6bc80922e94bc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x119c3e043faa997140802827f7b33903f5070bd4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "nonce()(uint256)"
  is: 84
  says: "the Safe has run 84 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"]
  is: 17115353387666609609140
  says: "the Safe holds 17,115 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000039fd33e190ddad119b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824437410f29b067c886a99489e6c6dee9a12f5c03403b6e54daab006a784a1bff7a5c947ee89464ee7cf15d11a4b98f1d7a6e012d14b08cae43c56d4df53f6fa21cc2a4e7f5348da84cc20630594d6feb099ef4d3ebbc579400877c9f07a4da33de270168393ad7c481db3685c840b869b7aa56b5cf1cfc32103a4692e542c67fd51c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000039fd33e190ddad119b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824437410f29b067c886a99489e6c6dee9a12f5c03403b6e54daab006a784a1bff7a5c947ee89464ee7cf15d11a4b98f1d7a6e012d14b08cae43c56d4df53f6fa21cc2a4e7f5348da84cc20630594d6feb099ef4d3ebbc579400877c9f07a4da33de270168393ad7c481db3685c840b869b7aa56b5cf1cfc32103a4692e542c67fd51c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000039fd33e190ddad119b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824437410f29b067c886a99489e6c6dee9a12f5c03403b6e54daab006a784a1bff7a5c947ee89464ee7cf15d11a4b98f1d7a6e012d14b08cae43c56d4df53f6fa21cc2a4e7f5348da84cc20630594d6feb099ef4d3ebbc579400877c9f07a4da33de270168393ad7c481db3685c840b869b7aa56b5cf1cfc32103a4692e542c67fd51c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c6b8888454be7e59649331a073e8a6fb4efb9c67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7c0db2791af5f7f71a125531b0902917ea0c2bc9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c6b8888454be7e59649331a073e8a6fb4efb9c67000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x7c697d6cff279f3f9c2401d0ea2ac7e7ede0e2c3"
  fn: "getOwners()(address[])"
  is: ["0x0c151d27a9f78e823095a59b9a6e20b446ed528d", "0xc6b8888454be7e59649331a073e8a6fb4efb9c67", "0x656d9d575f904f63687a4ea8e2a6bc80922e94bc", "0xd5012982682bc33b86d25abf371496375ae2264d", "0x7c9dbe208859e571adbd9ec7692772bb8395cad9", "0xe72a0b45bbc48d9e10e9921ea1c6bd5cfa509f13"]
  says: "Safe 0x7c697d6c has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x7c697d6cff279f3f9c2401d0ea2ac7e7ede0e2c3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c697d6cff279f3f9c2401d0ea2ac7e7ede0e2c3"]
  is: 5927148558425375889
  says: "what 0x7c697d6c holds in stETH, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-7c697d6c-safe-owner-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 17,115 stETH. Three of the same keys also open one more Safe; the two hold about $28 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7c0db2791af5f7f71a125531b0902917ea0c2bc9#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x7c0db2791af5f7f71a125531b0902917ea0c2bc9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7c0db2791af5f7f71a125531b0902917ea0c2bc9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $27,657,583
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: stETH worth $26,173,016, USDC worth $1,484,567.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x7c697d6c $11k. With this one's $27.7M, $27.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $179.5M, the largest 0xd2930c5e with $75.3M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
