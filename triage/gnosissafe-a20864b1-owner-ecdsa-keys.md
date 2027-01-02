---
id: gnosissafe-a20864b1-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  name: "GnosisSafe"
  project: moonwell
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa20864b193a8146de8c97f2a4cebea0305ca30f0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1181363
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
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  fn: "getOwners()(address[])"
  is: ["0x5474353fe673277ca58dceb2eab10e25e7cc4035", "0xa63dfb925a27a448c9b522d3b9efcbd2b40fa19a", "0x2f1fd8c5f5886a77070c94e2d8168255ad92ddf5", "0xe456ca61d1cb90aaa16241125a4fba64042f936e", "0xfd57733266422140b6896f31224b60f05980a1d1"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5474353fe673277ca58dceb2eab10e25e7cc4035"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa63dfb925a27a448c9b522d3b9efcbd2b40fa19a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2f1fd8c5f5886a77070c94e2d8168255ad92ddf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe456ca61d1cb90aaa16241125a4fba64042f936e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xfd57733266422140b6896f31224b60f05980a1d1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  fn: "nonce()(uint256)"
  is: 87
  says: "the Safe has run 87 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa20864b193a8146de8c97f2a4cebea0305ca30f0"]
  is: 734655870471425913731
  says: "the Safe holds 735 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027d365f5d1f4ba73830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3665b72a9d4259beac0fe1f70efd8cd5f59592aaebea2446418e949584582af5d66f94df77263f027f3cfb7699b259f2ad5f30cf730d31261e0aec72a37431d081b31e40f4f47e2ab529431d921e4bb6bd955d4e2d6b92d6d740fd1abd5e2116cad544d85f9f7367f47234b8cd67d778db8776e5f8e38c062ec6823b1334ba4e7d21bbb8ea6e30d8d0155802ce7597c59223425da495b4b12c9f0c753bfb9f0044dfd71a0596e6e88cc49710cfa1dd62676949513f084be947b389a6450ec2c5ec23f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa20864b193a8146de8c97f2a4cebea0305ca30f0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027d365f5d1f4ba73830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3665b72a9d4259beac0fe1f70efd8cd5f59592aaebea2446418e949584582af5d66f94df77263f027f3cfb7699b259f2ad5f30cf730d31261e0aec72a37431d081b31e40f4f47e2ab529431d921e4bb6bd955d4e2d6b92d6d740fd1abd5e2116cad544d85f9f7367f47234b8cd67d778db8776e5f8e38c062ec6823b1334ba4e7d21bbb8ea6e30d8d0155802ce7597c59223425da495b4b12c9f0c753bfb9f0044dfd71a0596e6e88cc49710cfa1dd62676949513f084be947b389a6450ec2c5ec23f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000027d365f5d1f4ba73830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3665b72a9d4259beac0fe1f70efd8cd5f59592aaebea2446418e949584582af5d66f94df77263f027f3cfb7699b259f2ad5f30cf730d31261e0aec72a37431d081b31e40f4f47e2ab529431d921e4bb6bd955d4e2d6b92d6d740fd1abd5e2116cad544d85f9f7367f47234b8cd67d778db8776e5f8e38c062ec6823b1334ba4e7d21bbb8ea6e30d8d0155802ce7597c59223425da495b4b12c9f0c753bfb9f0044dfd71a0596e6e88cc49710cfa1dd62676949513f084be947b389a6450ec2c5ec23f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa20864b193a8146de8c97f2a4cebea0305ca30f0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005474353fe673277ca58dceb2eab10e25e7cc4035000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa20864b193a8146de8c97f2a4cebea0305ca30f0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005474353fe673277ca58dceb2eab10e25e7cc4035000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x5e8422345238f34275888049021821e8e08caa1f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa20864b193a8146de8c97f2a4cebea0305ca30f0"]
  is: 431816674380821750728
  says: "and 432 frxETH"
  for: [what, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md"
  says: "Moonwell's own address list names this Safe as FOUNDATION_MULTISIG"
  for: [project, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 735 stETH and 432 frxETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa20864b193a8146de8c97f2a4cebea0305ca30f0#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xa20864b193a8146de8c97f2a4cebea0305ca30f0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xa20864b193a8146de8c97f2a4cebea0305ca30f0: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 7 priced tokens = $1,181,363
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $1.1M, frxETH $661k, WETH $26k, CRV $20k, USDC $7k, FXS $3k, wstETH $2k; $1.8M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out frxETH ($661k).
- Team: Moonwell's own address list names this Safe as FOUNDATION_MULTISIG. That doesn't say whose money it holds, so the question stays open.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
