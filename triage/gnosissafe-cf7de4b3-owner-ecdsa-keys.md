---
id: gnosissafe-cf7de4b3-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2500641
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
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  fn: "getOwners()(address[])"
  is: ["0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42", "0xd31074937b28f65db4eeb243916883e335261650", "0x0e706a98f414f49a412107641c0820b0153ff5dc", "0x4507cfb4b077d5dbddd520c701e30173d5b59fad", "0x513a849d64c3a199c288d679946a65e5a5b709f4", "0x173286fafabea063eeb3726ee5efd4ff414057b9"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd31074937b28f65db4eeb243916883e335261650"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0e706a98f414f49a412107641c0820b0153ff5dc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4507cfb4b077d5dbddd520c701e30173d5b59fad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x513a849d64c3a199c288d679946a65e5a5b709f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x173286fafabea063eeb3726ee5efd4ff414057b9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  fn: "nonce()(uint256)"
  is: 28
  says: "the Safe has run 28 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"]
  is: 2502065545780988023125826
  says: "the Safe holds 2,502,066 GHO"
  for: [what, evidence-3]
- id: taken
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  data: "0x6a76120200000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000211d53eb9c0660c6bb742000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082febb85b489de01d845bf6520385ec5387ae5d99c3276059f486baf8c93a8c57828844d801e33b9290674130c870995189196bf1c69d6e9c90c801c1520281d511bdf8f66d1376c9f16d7a78d46187d646be19beb60bec1cc96bd2c0c065a31617269f1903700f53ca5f1c27bd60b902bd34b6945177062dde2b40937836230256d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the GHO to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  data: "0x6a76120200000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000211d53eb9c0660c6bb742000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082febb85b489de01d845bf6520385ec5387ae5d99c3276059f486baf8c93a8c57828844d801e33b9290674130c870995189196bf1c69d6e9c90c801c1520281d511bdf8f66d1376c9f16d7a78d46187d646be19beb60bec1cc96bd2c0c065a31617269f1903700f53ca5f1c27bd60b902bd34b6945177062dde2b40937836230256d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  data: "0x6a76120200000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000211d53eb9c0660c6bb742000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082febb85b489de01d845bf6520385ec5387ae5d99c3276059f486baf8c93a8c57828844d801e33b9290674130c870995189196bf1c69d6e9c90c801c1520281d511bdf8f66d1376c9f16d7a78d46187d646be19beb60bec1cc96bd2c0c065a31617269f1903700f53ca5f1c27bd60b902bd34b6945177062dde2b40937836230256d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c8c76f2e990f194462dc5f8a8c76ba16966ed42000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c8c76f2e990f194462dc5f8a8c76ba16966ed42000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,502,066 GHO.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6#readProxyContract) needs two of its six owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [GHO](https://etherscan.io/address/0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f?a=0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xcf7de4b3700d71a07ffec57dc468c6245d7cb1b6: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.09 ETH + 2 priced tokens = $2,500,641
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: GHO $2.50M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x5c8c76f2 paid in $2.5M; the owners took out $2.1M. 0x46cba1e9 paid in $289k, and gave an owner most of its ETH before that owner ran the Safe. 0xdb2a2bba, a wallet contract tied to the owners, paid in $5.0M; where that came from isn't read, so it doesn't count as theirs. Two former owners count as owners. By who paid in, most of it would count as the owners'. But $2.0M had reached 0x5c8c76f2 over a bridge from Optimism within the hour, and there it came minutes before from a Safe with other owners (0x86fbaeb3, two of five keys). More came over bridges the same way. So nothing shows that the money is the owners' own.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
