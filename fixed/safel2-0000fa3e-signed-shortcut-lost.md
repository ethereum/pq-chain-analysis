---
id: safel2-0000fa3e-signed-shortcut-lost
format: 2
title: Safe owner whose account takes real code loses its ECDSA confirmation
status: confirmed
severity: INFORMATIONAL
justification: Only an owner whose account takes real code loses ECDSA; it can still confirm by sending, approveHash
  or ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  name: SafeL2
  code: verified
  code_url: https://etherscan.io/address/0xedd160febbd92e350d4d398fb636302fccd67c7e#code
  proxy_of: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  copies: 928
  family: cbf21f99097a2b70e5ebbaf5001dde0a
value:
  usd: 914
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Before an owner's account takes real code, have it confirm by sending the transaction or approveHash, or
  swap it out with swapOwner.
evidence_level: source
checks:
- id: slot0
  storage: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  slot: '0x0'
  is: '0x000000000000000000000000edd160febbd92e350d4d398fb636302fccd67c7e'
  says: slot 0 of the proxy holds the SafeL2 1.5.0 singleton
  for:
  - name
  - proxy_of
- id: delegate
  source: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  file: contracts/proxies/SafeProxy.sol
  line: 63
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - proxy_of
- id: version
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: VERSION()(string)
  is: 1.5.0
  says: the code that runs here answers Safe version 1.5.0
  for:
  - name
- id: l2name
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/SafeL2.sol
  line: 15
  has: contract SafeL2 is Safe {
  says: the singleton's verified contract is SafeL2
  for:
  - name
- id: exec
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the confirmations with the sender as executor
  for:
  - what
- id: ecdsa
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an entry with v 27 or 28 is recovered with ecrecover, with no check of the signer's code
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  lines:
  - 338
  - 339
  has: if (currentOwner <= lastOwner || owners[currentOwner] == address(0) || currentOwner == SENTINEL_OWNERS) revertWithError("GS026");
  says: each confirming address must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: approved
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0) revertWithError("GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash, without ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  lines:
  - 380
  - 382
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by its own call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/Safe.sol
  line: 270
  has: if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError("GS024");
  says: a v=0 entry asks the owner through isValidSignature, without ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: magic
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the magic value asked is the final ERC-1271 isValidSignature(bytes32,bytes) one
  for:
  - evidence-1
  - justification
- id: approve-call
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xee8d2ebabf049c419870270b409cb415777b3a18'
  is: ''
  says: owner 0xee8d2ebabf049c419870270b409cb415777b3a18 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: an address that is not an owner cannot approve
  for:
  - notes
- id: swap
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized {
  says: swapOwner replaces an owner and is restricted by authorized
  for:
  - action
- id: selfauth
  source: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only as a call from the Safe itself, a Safe transaction its owners confirmed
  for:
  - action
- id: owners
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: getOwners()(address[])
  is:
  - '0x098ec024cbea5784b842e35972218e0679534258'
  - '0x8254d14d8c8c82bf1f9be44881dd535488116605'
  - '0xc3e0636c20f1d03cb2dc7a968996619a43d7b976'
  - '0xd397557de23d587d70b90726cc88a862afd915d4'
  - '0x21a64ef57be4d6930d3eaf84b8362213f5133af7'
  - '0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47'
  - '0x2c0e94b4951e084832b966ec5280924bcb4ace48'
  - '0xee8d2ebabf049c419870270b409cb415777b3a18'
  - '0x2e9bfda965de0ede0b41d0def2ae917708e7cf6d'
  - '0xd4ca157d6ee33a5d0eb811535577cc716b876304'
  - '0x7e40acf1dc4c3e844467299b1070ae2d1951852c'
  - '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  - '0x007546db322b432f82fcf6067ceee5916a95005c'
  - '0x64b7e2076c47701df987e389eaeb7254f8a80299'
  - '0xf7ec29dcaf04c829946daff2f3febea603575e1c'
  says: the Safe has 15 owners
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: getThreshold()(uint256)
  is: 6
  says: six owners must confirm
  for:
  - evidence-2
  - what
- id: nonce
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: nonce()(uint256)
  is: 5
  says: the Safe has executed five transactions
  for:
  - notes
- id: modules
  call: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled
  for:
  - evidence-2
- id: guard
  storage: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0'
  says: no transaction guard is set
  for:
  - evidence-2
- id: lasttx
  tx: '0xf44fd1902f6488f99b5e817b6b2e957e4f68479bae64f1b2c0bcbbd15e10049d'
  to: '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  ok: true
  says: a Safe transaction to this wallet succeeded at block 26,352,128
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000fa3e509d629516ae56dc6fdd31047300114d'
  is: '302492163714285700'
  says: the Safe holds 0.30 ETH
  for:
  - notes
- id: o1
  code: '0x098ec024cbea5784b842e35972218e0679534258'
  is: empty
  says: owner 0x098ec024cbea5784b842e35972218e0679534258 has no code
  for:
  - evidence-2
- id: o2
  code: '0x8254d14d8c8c82bf1f9be44881dd535488116605'
  is: empty
  says: owner 0x8254d14d8c8c82bf1f9be44881dd535488116605 has no code
  for:
  - evidence-2
- id: o3
  code: '0xc3e0636c20f1d03cb2dc7a968996619a43d7b976'
  is: empty
  says: owner 0xc3e0636c20f1d03cb2dc7a968996619a43d7b976 has no code
  for:
  - evidence-2
- id: o4
  code: '0xd397557de23d587d70b90726cc88a862afd915d4'
  is: empty
  says: owner 0xd397557de23d587d70b90726cc88a862afd915d4 has no code
  for:
  - evidence-2
- id: o5
  code: '0x21a64ef57be4d6930d3eaf84b8362213f5133af7'
  is: empty
  says: owner 0x21a64ef57be4d6930d3eaf84b8362213f5133af7 has no code
  for:
  - evidence-2
- id: o6
  code: '0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47'
  is: empty
  says: owner 0x0a9071538696a7f2e76a6555c1eb8b6a3c030d47 has no code
  for:
  - evidence-2
- id: o7
  code: '0x2c0e94b4951e084832b966ec5280924bcb4ace48'
  is: empty
  says: owner 0x2c0e94b4951e084832b966ec5280924bcb4ace48 has no code
  for:
  - evidence-2
- id: o8
  code: '0xee8d2ebabf049c419870270b409cb415777b3a18'
  is: empty
  says: owner 0xee8d2ebabf049c419870270b409cb415777b3a18 has no code
  for:
  - evidence-2
- id: o9
  code: '0x2e9bfda965de0ede0b41d0def2ae917708e7cf6d'
  is: empty
  says: owner 0x2e9bfda965de0ede0b41d0def2ae917708e7cf6d has no code
  for:
  - evidence-2
- id: o10
  code: '0xd4ca157d6ee33a5d0eb811535577cc716b876304'
  is: empty
  says: owner 0xd4ca157d6ee33a5d0eb811535577cc716b876304 has no code
  for:
  - evidence-2
- id: o11
  code: '0x7e40acf1dc4c3e844467299b1070ae2d1951852c'
  is: empty
  says: owner 0x7e40acf1dc4c3e844467299b1070ae2d1951852c has no code
  for:
  - evidence-2
- id: o12
  code: '0x92d35563ea7a4da571cea4c15b59f8a9a0975491'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: owner 0x92d35563ea7a4da571cea4c15b59f8a9a0975491 holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: o13
  code: '0x007546db322b432f82fcf6067ceee5916a95005c'
  is: empty
  says: owner 0x007546db322b432f82fcf6067ceee5916a95005c has no code
  for:
  - evidence-2
- id: o14
  code: '0x64b7e2076c47701df987e389eaeb7254f8a80299'
  is: empty
  says: owner 0x64b7e2076c47701df987e389eaeb7254f8a80299 has no code
  for:
  - evidence-2
- id: o15
  code: '0xf7ec29dcaf04c829946daff2f3febea603575e1c'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: owner 0xf7ec29dcaf04c829946daff2f3febea603575e1c holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000fa3e-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks until an owner''s account takes real code'' is false for this
    address. Its own last Safe transaction 0xf44fd190 (gas limit 154,551, used 147,388, margin 7,163) recovers five
    cold owners, which costs 15,500 more under EIP-8151, so sent as it was it would run out of gas with nobody migrating.
    Say instead that the ECDSA loss needs an owner to migrate, and leave the tight margin to a separate rated sender-gas-limits
    (PQ-18) row for this address, which is missing. This is (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SafeL2 1.5.0 proxy (singleton 0xedd1...7c7e; 928 addresses; 15 owners, threshold 6, none with real
    code). Moved rotate-signer (PQ-17, LOW) -> signed-shortcut-lost, INFORMATIONAL PQ-19, liveness: an owner with
    real code loses only the ECDSA route and keeps sending, approveHash and ERC-1271 (0x1626ba7e). No module or
    guard. No copy layout found that would be PQ-17. Refuter objected only to the justification ''Nothing breaks
    until...'': this Safe''s own execTransaction 0xf44f...049d had too little gas spare for EIP-8151 (added as row
    sender-gas-limits|0x0000fa3e...); the reader narrowed the justification and resubmitted ACCEPTED.'
related: []
---

## What happens

This Safe acts when six of its 15 owners confirm: by ECDSA signature, by sending the transaction, by approveHash or by ERC-1271 isValidSignature. An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xedd160febbd92e350d4d398fb636302fccd67c7e#code) recovers ECDSA with no code check; it also counts the sender, approveHash and ERC-1271.
- The [wallet](https://etherscan.io/address/0x0000fa3e509d629516ae56dc6fdd31047300114d) has 15 owners, 13 without code, two with EIP-7702 delegations; six must confirm; no module or guard.

## Reviewer notes

### Mechanism

The 123-byte SafeProxy delegates every call to slot 0 (SafeProxy.sol 63), the SafeL2 1.5.0 singleton 0xedd160febbd92e350d4d398fb636302fccd67c7e. execTransaction calls checkSignatures(msg.sender, txHash, signatures) (Safe.sol 147); checkNSignatures (287-342) reads threshold-many (6) entries: v=0 asks the owner in r through isValidSignature(bytes32,bytes), magic 0x1626ba7e (270); v=1 accepts the owner in r if it is the sender or called approveHash (328, 380-382); other v go to ecrecover (332, 336). Each address must be a stored owner, ascending (338-339). Under EIP-8151 an owner with real code recovers to nothing on the ecrecover branches only; an EIP-7702 delegation still recovers. swapOwner (OwnerManager.sol 90) is authorized (SelfAuthorized.sol 12): a Safe transaction with six confirmations.

### Checks

- Header facts: this address alone, at block 26,438,999; 928 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code still confirms by sending, approveHash or a v=0 ERC-1271 entry (270, 328, 380-382): a lost signed shortcut.
- Ruled out: an automatic ERC-1271 fallback: the ecrecover branches (332, 336) check no code size; the owner must send a v=0 or v=1 entry.
- Ruled out: a module or guard path: no module is enabled and the guard slot is empty.
- Ruled out: the family replay 0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678: a bundle for another copy, 0xa9b21f7ed4492bf35762d8419f1841fd017dfa3b, through the Safe4337Module, which this Safe has not enabled; it fails under EIP-8151 alone and is the signed-4337-gas-limits row's lead.
- Ruled out: the family replay 0xcac9f348574d22a5ae902e48feaa17f63a6c0171495d19110bad8e1ae85ec31b: a call to Monerium EURe 0x39b8b6385416f4ca36a20319f70d28621895279d with a 79,527 gas limit; it fails under EIP-8151 alone, a lead for that token's row.
- Ruled out: the family's richest copy, 0xcca23722161cfb4fbb800f97367b8e9164ec7025, has its own state (four owners, threshold 2, one module); this card is this address's.
- Ruled out: the owners' quantum exposure is a separate wallet-owner-keys issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
