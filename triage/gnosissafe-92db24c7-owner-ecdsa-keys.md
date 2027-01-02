---
id: gnosissafe-92db24c7-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1588306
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
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  fn: "getOwners()(address[])"
  is: ["0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3", "0x31e16f375531f8d77e027ff935e1114ed62d797b", "0x5a5a8c7e8448484cf3458d7f426876e79c529f41", "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4", "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f", "0x7420879541250749544cf8180b664e617f3fd49f"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x31e16f375531f8d77e027ff935e1114ed62d797b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5a5a8c7e8448484cf3458d7f426876e79c529f41"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7420879541250749544cf8180b664e617f3fd49f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  fn: "nonce()(uint256)"
  is: 20
  says: "the Safe has run 20 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"]
  is: 214346303096102606217865
  says: "the Safe holds 214,346 LINK"
  for: [what, evidence-3]
- id: taken
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000002d63bc830284ff8e22890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e7b56e301890f07da3c9f77b2b186e3e8a8ccf41983677fa5f5486cfc82af83d65178b722f6f3383d5cb39b7e681faebaab0a2f9e7f941f0a4c02a9eba3a19d51b78a8d8fceac0af0d6868f8d82eb2d745b27a8e558b7ab6b6320637ec176476a1592bae05976653264787a3b6d48bc5a22ce60e0605f62ebc802863c5b4abd1161bfcb279e3493798dd0715efaae62af0baa5010efc57f9e0bfde7f6f4f8662bdd07a74827ac4b3800e103a2d0b40bee49155c87795f4082fe0929cc72aa0e261cb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the LINK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000002d63bc830284ff8e22890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e7b56e301890f07da3c9f77b2b186e3e8a8ccf41983677fa5f5486cfc82af83d65178b722f6f3383d5cb39b7e681faebaab0a2f9e7f941f0a4c02a9eba3a19d51b78a8d8fceac0af0d6868f8d82eb2d745b27a8e558b7ab6b6320637ec176476a1592bae05976653264787a3b6d48bc5a22ce60e0605f62ebc802863c5b4abd1161bfcb279e3493798dd0715efaae62af0baa5010efc57f9e0bfde7f6f4f8662bdd07a74827ac4b3800e103a2d0b40bee49155c87795f4082fe0929cc72aa0e261cb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000002d63bc830284ff8e22890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e7b56e301890f07da3c9f77b2b186e3e8a8ccf41983677fa5f5486cfc82af83d65178b722f6f3383d5cb39b7e681faebaab0a2f9e7f941f0a4c02a9eba3a19d51b78a8d8fceac0af0d6868f8d82eb2d745b27a8e558b7ab6b6320637ec176476a1592bae05976653264787a3b6d48bc5a22ce60e0605f62ebc802863c5b4abd1161bfcb279e3493798dd0715efaae62af0baa5010efc57f9e0bfde7f6f4f8662bdd07a74827ac4b3800e103a2d0b40bee49155c87795f4082fe0929cc72aa0e261cb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db4f5e35e49a2cbf5431b18bb11cffb405bc98a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db4f5e35e49a2cbf5431b18bb11cffb405bc98a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "getOwners()(address[])"
  is: ["0xda5fe82fd0e212a1f889bd02bda3705e8147a64b", "0x29a2db9fcbb1a1aeb323b9109ef9431b2cfe5413", "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4", "0x31e16f375531f8d77e027ff935e1114ed62d797b", "0x7420879541250749544cf8180b664e617f3fd49f", "0x5a5a8c7e8448484cf3458d7f426876e79c529f41", "0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3", "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f"]
  says: "Safe 0x9d6a86fa has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0x0123ff3c4706ffdb844d60b4acc7aebde215a5a0"
  fn: "getOwners()(address[])"
  is: ["0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3", "0x31e16f375531f8d77e027ff935e1114ed62d797b", "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f", "0x5a5a8c7e8448484cf3458d7f426876e79c529f41", "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4", "0x7420879541250749544cf8180b664e617f3fd49f"]
  says: "Safe 0x0123ff3c has six of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x0123ff3c4706ffdb844d60b4acc7aebde215a5a0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-9d6a86fa-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 214,346 LINK. Three of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [LINK](https://etherscan.io/address/0x514910771af9ca656af840dff83e8264ecf986ca?a=0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x92db24c7f85b6d7b3b47e73d3c93382bd76cf577: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,588,306
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: LINK $1.59M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x9d6a86fa (gnosissafe-9d6a86fa-owner-ecdsa-keys); 0x0123ff3c, $1.3M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x9d6a86fa ($3.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
