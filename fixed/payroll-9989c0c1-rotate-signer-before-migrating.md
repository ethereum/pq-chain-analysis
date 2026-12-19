---
id: payroll-9989c0c1-rotate-signer-before-migrating
format: 2
title: Payroll owner must rotate its key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and transferOwnership can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  name: Payroll
  code: verified
  code_url: https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to move ownership to a new key before the owner account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: compare-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 2491
  has: if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == owner()) {
  says: acceptRelayedCall approves only when the approval signature recovers with ECDSA to owner()
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 2494
  has: return _rejectRelayedCall(uint256(GSNBouncerSignatureErrorCodes.INVALID_SIGNER));
  says: any other recovered address is rejected with code 11 (INVALID_SIGNER)
  for:
  - what
- id: ecdsa-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 247
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover returns the ecrecover precompile result directly
  for:
  - evidence-1
  - justification
  - what
- id: owner-read
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 1139
  has: return _owner;
  says: owner() returns the stored owner address
  for:
  - what
- id: rotate-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  lines:
  - 1161
  - 1163
  has: function transferOwnership(address newOwner) public onlyOwner { _transferOwnership(newOwner); }
  says: transferOwnership is onlyOwner and calls _transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-write
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 1172
  has: _owner = newOwner;
  says: transferOwnership writes the new owner into storage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 2415
  has: nextSalaryId = 1;
  says: initialize starts nextSalaryId at 1
  for:
  - evidence-3
  - what
- id: create-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  line: 2559
  has: (vars.mathErr, nextSalaryId) = addUInt(nextSalaryId, uint256(1));
  says: each createSalary increments nextSalaryId
  for:
  - evidence-3
  - what
- id: direct-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  lines:
  - 2382
  - 2389
  has: _msgSender() == employee || relayers[_msgSender()][salaryId],
  says: withdrawFromSalary authorizes the caller's address, not an owner signature
  for:
  - what
- id: cancel-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  lines:
  - 2369
  - 2376
  has: _msgSender() == salary.company || _msgSender() == employee,
  says: cancelSalary authorizes the caller's address, not an owner signature
  for:
  - what
- id: create-open-src
  source: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  file: Payroll.sol
  lines:
  - 2542
  - 2545
  has: external returns (uint256 salaryId)
  says: createSalary is external with no access modifier, open to any caller
  for:
  - what
- id: owner
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: owner()(address)
  is: '0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  says: owner() at the block is 0x0492...fbb8
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  says: the owner account has sent 938 transactions, so its key is live
  is: 938
  for:
  - action
  - evidence-2
- id: rotate-guard
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: transferOwnership(address)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: transferOwnership from a non-owner reverts
  for:
  - action
  - evidence-2
- id: rotate-ok
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  from: '0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  reverts: false
  says: transferOwnership from the owner succeeds, so the owner can replace the key
  data: '0xf2fde38b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000033'
  is: '0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  says: storage slot 51 holds the owner address
  for:
  - what
- id: owner-slot-probe
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: owner()(address)
  override:
    '0x9989c0c19db60f6243c1009371612233aa4711d1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with slot 51 replaced, owner() returns the replacement, confirming it is the owner slot
  for:
  - notes
- id: nonowner-probe
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x12345678'
  - 0
  - 0
  - 100000
  - 7
  - '0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c'
  - 0
  is:
  - 11
  - 0x
  says: a valid signature of a non-owner key is rejected with code 11
  for:
  - evidence-1
  - what
- id: owner-probe
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x12345678'
  - 0
  - 0
  - 100000
  - 7
  - '0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c'
  - 0
  override:
    '0x9989c0c19db60f6243c1009371612233aa4711d1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is:
  - 0
  - 0x
  says: with the owner slot set to the test key, that key's signature is approved (0)
  for:
  - evidence-1
  - justification
  - what
- id: trusted-slot
  storage: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  slot: '0xe7b237a4017a399d277819456dce32c2356236bbc518a6d84a9a8d1cfdf1e9c5'
  is: '0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8'
  says: the trusted-signer slot written at initialization holds the same address as the owner
  for:
  - notes
- id: trusted-probe
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x12345678'
  - 0
  - 0
  - 100000
  - 7
  - '0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c'
  - 0
  override:
    '0x9989c0c19db60f6243c1009371612233aa4711d1':
      stateDiff:
        '0xe7b237a4017a399d277819456dce32c2356236bbc518a6d84a9a8d1cfdf1e9c5': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is:
  - 11
  - 0x
  says: stubbing the trusted-signer slot changes nothing, so acceptRelayedCall does not read it
  for:
  - notes
- id: init-revert
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: initialize(address,address,address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  from: '0x0000000000000000000000000000000000000004'
  reverts_with: Contract instance has already been initialized
  says: the contract is already initialized and initialize cannot run again
  for:
  - notes
- id: next-salary
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: nextSalaryId()(uint256)
  is: 1
  says: 'nextSalaryId is 1: no salary has been created through this contract'
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9989c0c19db60f6243c1009371612233aa4711d1'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: no-erc1271
  bytecode: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-erc1271-legacy
  bytecode: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  has: '0x20c13b0b'
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: accept-selector
  selector: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)
  says: the runtime code carries acceptRelayedCall's selector
  for:
  - notes
- id: hub
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the contract's RelayHub is 0xd216...f494, the deployed GSN hub
  for:
  - notes
- id: hub-selector
  bytecode: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  has: '0x83947ea0'
  says: the hub's runtime code references acceptRelayedCall's selector
  for:
  - notes
- id: sablier
  call: '0x9989c0c19db60f6243c1009371612233aa4711d1'
  fn: sablier()(address)
  is: '0xe46ae47f2a81a571e234c0acb5717d0653f22b30'
  says: the stored Sablier contract is 0xe46a...2b30
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9989c0c1-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Payroll 0x9989c0c1: acceptRelayedCall (Payroll.sol 2464-2496) hashes relay, from, encodedFunction,
    transactionFee, gasPrice, gasLimit, nonce, getHubAddr() and address(this) with the eth_sign prefix, recovers
    approvalData with ECDSA.recover (2477) and returns approve (0) only when the recovered address equals owner()
    (2491), else reject 11 (2494); state-override probes confirm owner slot 51 decides and the GSNBouncerSignature
    trusted signer is not read. owner() 0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8 is an EOA (no code, nonce 938);
    transferOwnership is onlyOwner and succeeds from the owner; other callers revert; initialize reverts already
    initialized; nextSalaryId 1, 0 ETH; direct calls still work; no ERC-1271. Dormant but open (relay path fundable
    via depositFor): PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: Payroll.acceptRelayedCall (Payroll.sol 2464-2496) hashes relay, from, encodedFunction, transactionFee, gasPrice, gasLimit, nonce, getHubAddr() and address(this) with the eth_sign prefix, recovers approvalData with ECDSA.recover (2477) and returns approve (0) only when the recovered address equals owner() (2491), else reject 11 (2494); state-override probes confirm the owner slot (51) decides the comparison and the GSNBouncerSignature trusted signer is not read. owner() is 0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8, an EOA with no code and nonce 938; transferOwnership is onlyOwner and succeeds from the owner while other callers revert; initialize reverts 'Contract instance has already been initialized'; nextSalaryId is 1, 0 ETH held; direct calls still work; no ERC-1271. PQ-17 migration notice INFORMATIONAL fits (dormant but open); no other finding for this address."
  claims: "a145c669b255712a1223d98949f43165d6fe565390ee400c36e42f3113f1917f"
related: []
---

## What happens

Payroll approves relayed calls only when an ECDSA signature recovers to its owner, which transferOwnership can replace. If the owner's account takes real code, recovery returns nothing and relayed calls are refused; an EIP-7702 delegation still works. No salary exists yet; direct calls still work.

## Evidence

- [The verified source](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) recovers the approval signature with ECDSA and approves a relayed call only when it equals the stored owner.
- [The owner](https://etherscan.io/address/0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8) is an active account with no code; transferOwnership replaces it and other callers are refused.
- [The contract](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) has no salary yet (nextSalaryId is 1) and holds no ETH at the block.

## Reviewer notes

### Mechanism

Payroll.acceptRelayedCall (Payroll.sol lines 2464-2496) hashes relay, from, encodedFunction, transactionFee, gasPrice, gasLimit, nonce, getHubAddr() and address(this) with the Ethereum signed-message prefix, recovers approvalData with ECDSA.recover (line 247) and returns approve (0) only when the recovered address equals owner() (line 2491); otherwise it returns reject 11 (line 2494). owner() reads _owner (line 1139, slot 51); transferOwnership (lines 1161-1173, onlyOwner) writes it. initialize also writes the trusted-signer slot 0xe7b2... (line 2413) with the same address, but Payroll's override never reads it: stubbing that slot leaves the call at 11, while stubbing slot 51 makes the test key's signature approve. At block 26,438,999 owner() is 0x0492...fbb8 (no code, nonce 938); nextSalaryId() is 1 and the contract holds no ETH, so it is dormant but open (anyone can createSalary). Under EIP-8151 a recovery of an account with real code returns nothing, so once the owner's account takes real code no signature recovers to it and relayed calls are refused; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: acceptRelayedCall only compares the ECDSA recovery with owner() (line 2491); the code holds no 0x1626ba7e or 0x20c13b0b selector.
- Ruled out: another key: the trusted-signer slot holds the same address but is not read; stubbing slot 51 approves the test key; owner() is 0x0492...fbb8, no code, nonce 938.
- Ruled out: a closed path: dormant (nextSalaryId 1, no ETH) but initialized with a live owner; transferOwnership from the owner succeeds and createSalary is open.
- Ruled out: a direct path for the approval: no function records an approval without the signature; the salary functions can be called directly without the owner's signature.
- Ruled out: a signature checked later: the owner's signature is checked in the same relayed call it authorizes (acceptRelayedCall), not after another party relied on it.
- Ruled out: fixed gas: ECDSA.recover calls the ecrecover builtin (line 247), which forwards all gas; the contract fixes no gas for the recovery.
- Ruled out: a proxy or upgrade: EIP-1967 slot empty, no upgradeTo selector; initialize reverts because the contract is already initialized.
- Ruled out: other code: verified Payroll.sol; the runtime code carries acceptRelayedCall's selector (0x83947ea0) and the probes match the source.
- Ruled out: copies: the dossier lists no other address running this code; this card covers this address alone.
- Ruled out: value: 0 at the block; no transaction is recorded and no salary exists, stated as dormancy, not closure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
