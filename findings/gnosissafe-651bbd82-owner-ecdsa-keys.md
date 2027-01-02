---
id: gnosissafe-651bbd82-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x651bbd829a7cbd32f35dfc099cbde1e04789393c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 373618
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it a post-quantum account; then swap each owner for a post-quantum signer contract."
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
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  fn: "getOwners()(address[])"
  is: ["0xedc1634272a3fbe77267a2eac5499d41edd66cb8", "0x1f81658342af93486a075d089e1feb5e6d55c733", "0xdd5c6121dd3b7407098aff9a97bb150882de1308"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xedc1634272a3fbe77267a2eac5499d41edd66cb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1f81658342af93486a075d089e1feb5e6d55c733"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xdd5c6121dd3b7407098aff9a97bb150882de1308"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  fn: "nonce()(uint256)"
  is: 121
  says: "the Safe has run 121 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x6d6f041f67349297bf7ae136952ec0b378277bd7"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-member
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xb1bbaf8a36c13ae08b870327309cf1f427aff8a5"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-key
  code: "0xb1bbaf8a36c13ae08b870327309cf1f427aff8a5"
  is: empty
  says: "that account has no code: a plain key"
  for: [what, action, notes]
- id: delay-key-sent
  nonce: "0xb1bbaf8a36c13ae08b870327309cf1f427aff8a5"
  is: 0
  says: "it has sent no transaction here, so its public key does not show that way"
  for: [notes]
- id: delay-wait
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  fn: "txCooldown()(uint256)"
  is: 1209600
  says: "a queued transaction waits 1,209,600 seconds, fourteen days"
  for: [what, action, notes]
- id: delay-expiry
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  fn: "txExpiration()(uint256)"
  is: 1209600
  says: "and lapses fourteen days later"
  for: [notes]
- id: delay-rule
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: contracts/Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: contracts/Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner"
  says: "the owner of the module can skip a queued transaction meanwhile"
  for: [what, action, notes]
- id: delay-code
  bytecode: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  has: "d54895b1121a2ee3f37b502f507631fa1331bed6"
  says: "the module is a small proxy to the code cited"
  for: [notes]
- id: delay-owner
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  fn: "owner()(address)"
  is: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-queue
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  data: "0x468721a7000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xb1bbaf8a36c13ae08b870327309cf1f427aff8a5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that account can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  data: "0x468721a7000000000000000000000000ae78736cd615f374d3085123a210448e74fc63930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: delay-empty
  call: "0x6d6f041f67349297bf7ae136952ec0b378277bd7"
  fn: "queueNonce()(uint256)"
  is: 0
  says: "no transaction was ever queued"
  for: [notes]
- id: module-off
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006d6f041f67349297bf7ae136952ec0b378277bd7"
  from: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xac3e018457b222d93114458476f3e3416abbe38f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x651bbd829a7cbd32f35dfc099cbde1e04789393c"]
  is: 795722183753404437078
  says: "the Safe holds 796 sfrxETH"
  for: [what, evidence-3]
- id: taken
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0x6a761202000000000000000000000000ac3e018457b222d93114458476f3e3416abbe38f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b22dd1634f7c6d256000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ad107d56724be242a668d5ee9620396e9fad33f90e97586682fe25ea30076b602bcff7fd1d2a1cb389248ac367741612a13f1b7dfb05a31c50e879a8dfaed3f11c4176a9ff2dd147c58560a52e2fd34281ad86d34723e00013e92c3d8b71770e0d2de5a60ab7b02a653165168e6b730bc55e4d9192f64ac9c6f362e36b88d4a8f41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x651bbd829a7cbd32f35dfc099cbde1e04789393c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sfrxETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0x6a761202000000000000000000000000ac3e018457b222d93114458476f3e3416abbe38f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b22dd1634f7c6d256000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ad107d56724be242a668d5ee9620396e9fad33f90e97586682fe25ea30076b602bcff7fd1d2a1cb389248ac367741612a13f1b7dfb05a31c50e879a8dfaed3f11c4176a9ff2dd147c58560a52e2fd34281ad86d34723e00013e92c3d8b71770e0d2de5a60ab7b02a653165168e6b730bc55e4d9192f64ac9c6f362e36b88d4a8f41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0x6a761202000000000000000000000000ac3e018457b222d93114458476f3e3416abbe38f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002b22dd1634f7c6d256000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ad107d56724be242a668d5ee9620396e9fad33f90e97586682fe25ea30076b602bcff7fd1d2a1cb389248ac367741612a13f1b7dfb05a31c50e879a8dfaed3f11c4176a9ff2dd147c58560a52e2fd34281ad86d34723e00013e92c3d8b71770e0d2de5a60ab7b02a653165168e6b730bc55e4d9192f64ac9c6f362e36b88d4a8f41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x651bbd829a7cbd32f35dfc099cbde1e04789393c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000edc1634272a3fbe77267a2eac5499d41edd66cb8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x651bbd829a7cbd32f35dfc099cbde1e04789393c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000edc1634272a3fbe77267a2eac5499d41edd66cb8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 of 3 plain-key owners (getOwners, code) and the delay module's key, wait and owner read; owner-key run moves the sfrxETH; whose: owners 92.5-100%"
  claims: "86f438ab8f2ff600c600bd5441046d29b374600723d78354885b1eb4745bd34f"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 796 sfrxETH. One more key can queue any transaction in its delay module; it runs after fourteen days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x651bbd829a7cbd32f35dfc099cbde1e04789393c#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sfrxETH](https://etherscan.io/address/0xac3e018457b222d93114458476f3e3416abbe38f?a=0x651bbd829a7cbd32f35dfc099cbde1e04789393c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x651bbd829a7cbd32f35dfc099cbde1e04789393c: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 80.42 ETH + 2 priced tokens = $373,618
- The Delay module is a second way in, with one key, 0xb1bbaf8a. It looks like a recovery key. It has sent no transaction on Ethereum, so whether its public key is known was not established. Its transactions wait fourteen days, in which the Safe can skip them. Nothing was ever queued. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: rETH $250k, ETH $124k. `value.usd` doesn't count sfrxETH $1.43M. That price is the vault's own rate, times the price of what it takes in.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xea659c08 paid in $38.1M, and gave an owner most of its ETH before that owner ran the Safe. 22 former owners count as owners. Of what it holds today, 93 to 100% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xb4dc7d0a ($38.5M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
