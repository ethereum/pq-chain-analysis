---
id: gnosissafe-e705b1d2-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe705b1d26b85c9f9f91a3690079d336295f14f08#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7195522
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
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  fn: "getOwners()(address[])"
  is: ["0x28365971311a60501004a62febfffc5746d6e85b", "0x1301dd6ad88df111dffc438dc7c6b966568e8841", "0x8036e34df1af66891f9e4067fa19b607a4b8c78d", "0x5fd33651342811bba1559347237871dd00107233", "0x3853587f270eeec00e70d83280ff7081abe2c960", "0xd29d66ead398e148a86bf2d5a9d26f4fedaeaecb", "0x8502720d3ddcc86af2e4005dff87ca5fee490533", "0x05a77420a4ae7b388e70aa2601c8525ce6320cc9", "0x1e1f067e690f74a1309d10d68400bcd19a145cd6"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x28365971311a60501004a62febfffc5746d6e85b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1301dd6ad88df111dffc438dc7c6b966568e8841"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8036e34df1af66891f9e4067fa19b607a4b8c78d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5fd33651342811bba1559347237871dd00107233"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3853587f270eeec00e70d83280ff7081abe2c960"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xd29d66ead398e148a86bf2d5a9d26f4fedaeaecb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x8502720d3ddcc86af2e4005dff87ca5fee490533"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x05a77420a4ae7b388e70aa2601c8525ce6320cc9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x1e1f067e690f74a1309d10d68400bcd19a145cd6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  fn: "nonce()(uint256)"
  is: 337
  says: "the Safe has run 337 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe705b1d26b85c9f9f91a3690079d336295f14f08"]
  is: 75839543079895908310601
  says: "the Safe holds 75,840 AAVE"
  for: [what, evidence-3]
- id: taken
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000100f4516180b89e15e490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cb786c5cd3e915a683e6e7a50a1b409e12d4c9344f5c15f909d0baecb1215afb30f611866ff032dec3511306c1c86377352528eaa106faf35538b3ab804ae4601cb938209cb05e86be0f87307b8535e7d4418d82ea18706899651cb6b83a1c58747f72f36f2d27af0664ee4f2fdbeb90ed5d942c70ed76facf960a9c9b88648fe21c77accb658cdf490e5a18951ed4b59f18648ead5a22c522ef2fd6cb41834807b04c3bea8cf4524b28f85c0d2772558ee908fad81fe3c4c681ee04faf22cfca0eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe705b1d26b85c9f9f91a3690079d336295f14f08":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the AAVE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000100f4516180b89e15e490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cb786c5cd3e915a683e6e7a50a1b409e12d4c9344f5c15f909d0baecb1215afb30f611866ff032dec3511306c1c86377352528eaa106faf35538b3ab804ae4601cb938209cb05e86be0f87307b8535e7d4418d82ea18706899651cb6b83a1c58747f72f36f2d27af0664ee4f2fdbeb90ed5d942c70ed76facf960a9c9b88648fe21c77accb658cdf490e5a18951ed4b59f18648ead5a22c522ef2fd6cb41834807b04c3bea8cf4524b28f85c0d2772558ee908fad81fe3c4c681ee04faf22cfca0eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000100f4516180b89e15e490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cb786c5cd3e915a683e6e7a50a1b409e12d4c9344f5c15f909d0baecb1215afb30f611866ff032dec3511306c1c86377352528eaa106faf35538b3ab804ae4601cb938209cb05e86be0f87307b8535e7d4418d82ea18706899651cb6b83a1c58747f72f36f2d27af0664ee4f2fdbeb90ed5d942c70ed76facf960a9c9b88648fe21c77accb658cdf490e5a18951ed4b59f18648ead5a22c522ef2fd6cb41834807b04c3bea8cf4524b28f85c0d2772558ee908fad81fe3c4c681ee04faf22cfca0eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe705b1d26b85c9f9f91a3690079d336295f14f08":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000028365971311a60501004a62febfffc5746d6e85b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe705b1d26b85c9f9f91a3690079d336295f14f08"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000028365971311a60501004a62febfffc5746d6e85b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe705b1d26b85c9f9f91a3690079d336295f14f08"]
  is: 40879503841857271576142
  says: "and 40,880 stkAAVE"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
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

This Safe runs any transaction that three of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 75,840 AAVE and 40,880 stkAAVE.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe705b1d26b85c9f9f91a3690079d336295f14f08#readProxyContract) needs three of its nine owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [AAVE](https://etherscan.io/address/0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9?a=0xe705b1d26b85c9f9f91a3690079d336295f14f08) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xe705b1d26b85c9f9f91a3690079d336295f14f08: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $7,195,522, of it $235,788 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: AAVE $6.9M, stkAAVE $3.7M, aEthWETH $235k, WETH $30k, stkGHO $28k, CFG $25k, GHST $12k; $11.0M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out stkAAVE ($3.7M), stkGHO ($28k), CFG ($25k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $285k and took out $9.9M, 0x8036e34d the most. No owner was ever removed. 0xe4e9278a, a Safe under the same owners, paid in $1.6M; where that came from isn't read, so it doesn't count as theirs. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x36c4bd54 ($17.4M), 0xf5fb27b9 ($16.6M), 0xad6eaa73 ($3.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
