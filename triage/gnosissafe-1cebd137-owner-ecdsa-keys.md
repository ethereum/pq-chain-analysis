---
id: gnosissafe-1cebd137-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cebd13797636b94c5cad7108cebe42d2fce7732#code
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
action: "Disable the module, then swap each owner for a post-quantum signer contract."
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
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getOwners()(address[])"
  is: ["0xd141c6079a3cf776eb86e7c5211f4af685fbbc92", "0x9d7bd8de21c21fef18c09d337df78d7ebee05a11", "0x42a285ab44114ee4d76054056e4c7c78ae01befb", "0x6859da14835424957a1e6b397d8026b1d9ff7e1e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd141c6079a3cf776eb86e7c5211f4af685fbbc92"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9d7bd8de21c21fef18c09d337df78d7ebee05a11"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x42a285ab44114ee4d76054056e4c7c78ae01befb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6859da14835424957a1e6b397d8026b1d9ff7e1e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "nonce()(uint256)"
  is: 1535
  says: "the Safe has run 1,535 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x2958582207cd570a85c4a0630cbc3dfed599935d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [what, action, notes]
- id: module-code
  code: "0x2958582207cd570a85c4a0630cbc3dfed599935d"
  is: contract
  says: "the module is a contract; Etherscan and Sourcify have no source for it"
  for: [what, notes]
- id: module-off
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002958582207cd570a85c4a0630cbc3dfed599935d"
  from: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1cebd13797636b94c5cad7108cebe42d2fce7732"]
  is: 30215100092
  says: "the Safe holds 302 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cebd13797636b94c5cad7108cebe42d2fce7732":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 30.22 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b41895790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827f780aa7f4f7e60d99a75cc7985886f29462d7cafa13e490716cf9ecc9101d8650259c7fbe9df955abf4594103d7754ce26f9d9a4606006739f12cd7f3a6d9921caf00d0907a90181afb5d4916b45dd22bf931372772ed93a58e7cf477c00b2b2d4525ebeb22e4c044f46f0a7916cbf26c1249ae8c5350da48aadfc2f3f3b589571b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cebd13797636b94c5cad7108cebe42d2fce7732":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d141c6079a3cf776eb86e7c5211f4af685fbbc92000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1cebd13797636b94c5cad7108cebe42d2fce7732"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d141c6079a3cf776eb86e7c5211f4af685fbbc92000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x1cebd13797636b94c5cad7108cebe42d2fce7732"]
  is: [1792162417879229, 1348834352171692, 102817206310483, 8480, 8100, 1126805309608521100]
  says: "Aave counts $17.9M of this Safe's deposits and $13.5M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006859da14835424957a1e6b397d8026b1d9ff7e1e", "0x0000000000000000000000001cebd13797636b94c5cad7108cebe42d2fce7732"]
  from: 22390290
  to: 22390290
  min: 1
  has: "0000000000000000000000000000000000000000000000000000049f11538f40"
  says: "owner 0x6859da14 paid 5,081,237 USDC into the Safe"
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

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 302 aEthcbBTC, less the $13.5M it owes Aave. A module without published source can also act for it; who controls that is not known.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1cebd13797636b94c5cad7108cebe42d2fce7732#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 30.22 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0x1cebd13797636b94c5cad7108cebe42d2fce7732) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x1cebd13797636b94c5cad7108cebe42d2fce7732: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 10 priced tokens = $0
- The module 0x29585822 has no published source. One account, 0x4b2332ee, called it 110 times with one function, 0x491c18fa. What it lets that account do was not established. No guard is set.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $17,921,624 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $17.9M of deposits against $13.5M of debt, so $4.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x6859da14 paid in 5,081,237 USDC (check paid-by-owner). At the block's prices that is worth about $5.1M, more than the $4.4M the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
