---
id: mevwalletv0-d0bd9b91-rotate-signer-before-migrating
format: 2
title: MevWalletV0 owner must replace its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner takes real code; the owner can replace the stored key by a direct call to
  transferOwnership.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  name: MevWalletV0
  code: bytecode
  code_url: https://etherscan.io/address/0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2cc777d59b4d354ff1d55add7579726d04430c0'
value:
  usd: 18
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the owner call transferOwnership to set a new owner without code before its account takes real code.
evidence_level: source
checks:
- id: code
  code: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  is: contract
  bytes: 40
  says: this address runs a 40-byte proxy contract
  for:
  - what
- id: clone
  bytecode: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  has: 6e8eabbe9a46fa87f0d1e41e62a96d505af4
  says: the proxy pushes the constant implementation 0x00000000008eabbe and delegatecalls it
  for:
  - upgradeable
  - what
- id: impl-code
  code: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  is: contract
  bytes: 3562
  says: the implementation the proxy delegatecalls has 3,562 bytes of code
  for:
  - upgradeable
  - what
- id: name
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 6
  has: contract MevWalletV0 is Mevitize {
  says: the implementation declares contract MevWalletV0
  for:
  - evidence-1
  - name
  - what
- id: ctor
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 33
  has: owner = address(0xff);
  says: the implementation's constructor sets its own owner to 0x...ff
  for:
  - notes
- id: init-once
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 40
  has: require(owner == address(0));
  says: initialize runs only while the stored owner is zero
  for:
  - notes
- id: init-nocontract
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 46
  has: require(s == 0, "No contract owner");
  says: initialize rejects a new owner that has code
  for:
  - notes
- id: onlyowner
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 65
  has: require(msg.sender == owner || msg.sender == address(this));
  says: onlyOwner accepts the stored owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: transfer
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 72
  - 80
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership is onlyOwner and replaces the stored owner; a direct call from the owner replaces the key
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: transfer-set
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 72
  - 80
  has: owner = newOwner;
  says: transferOwnership writes the new owner into storage
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: transfer-nocontract
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 79
  has: require(s == 0, "No contract owner");
  says: transferOwnership rejects a new owner that has code
  for:
  - action
  - evidence-2
- id: mevtx
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 196
  has: check712(to, data, value, delegate, tip, maxBaseFee, timing, n, v, r, s);
  says: mevTx checks the owner's signature first through check712
  for:
  - evidence-1
  - notes
  - what
- id: mevtx-external
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 182
  - 194
  has: ') external payable subsidize(tip + value) {'
  says: mevTx is external payable and the source fixes no sender for it
  for:
  - notes
- id: hash
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 99
  - 101
  has: bytes32 h = keccak256(abi.encodePacked(
  says: check712 builds the EIP-712 hash of the meta-transaction
  for:
  - notes
- id: ecrecover
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 102
  has: address signer = ecrecover(h, v, r, s);
  says: check712 recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: zero
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 104
  has: if (signer == address(0)) revert PermanentlyInvalid();
  says: check712 reverts when the recovery returns no address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 106
  has: if (signer != owner) revert WrongSigner(signer);
  says: the recovered signer must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: execute
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 168
  has: '(success, data) = to.call{value: msg.value}(data);'
  says: a passing meta-transaction runs the owner's call from the wallet
  for:
  - what
- id: delegatecall
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 165
  has: (success, data) = to.delegatecall(data);
  says: a delegate meta-transaction runs code in the wallet's context
  for:
  - notes
- id: nonce-lock
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 206
  has: nonce = type(uint256).max;
  says: mevTx sets the nonce to max while the call runs
  for:
  - notes
- id: nonce-inc
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  line: 212
  has: nonce = n + 1;
  says: mevTx sets the nonce to n + 1 after the call
  for:
  - notes
- id: fallback
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 29
  - 30
  has: fallback() external payable {}
  says: fallback and receive accept ETH and do nothing else
  for:
  - notes
- id: owner-call
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  fn: owner()(address)
  is: '0xe2cc777d59b4d354ff1d55add7579726d04430c0'
  says: the stored owner is 0xe2cc777d59b4d354ff1d55add7579726d04430c0
  for:
  - evidence-3
  - whose
- id: owner-code
  code: '0xe2cc777d59b4d354ff1d55add7579726d04430c0'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - whose
- id: owner-nonce
  nonce: '0xe2cc777d59b4d354ff1d55add7579726d04430c0'
  min: 1
  says: the owner account has sent transactions
  for:
  - whose
- id: wallet-nonce
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet's meta-transaction nonce is 0, so none has succeeded
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: impl-owner
  call: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  fn: owner()(address)
  is: '0x00000000000000000000000000000000000000ff'
  says: the implementation's own storage holds 0x00000000000000000000000000000000000000ff
  for:
  - notes
- id: rotate-owner
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000001234'
  from: '0xe2cc777d59b4d354ff1d55add7579726d04430c0'
  is: 0x
  says: a direct call from the owner to transferOwnership succeeds
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: rotate-denied
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a call to transferOwnership from another account reverts
  for:
  - justification
  - notes
  - what
- id: init-denied
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  data: '0xc4d66de80000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: initialize reverts now that the owner is set
  for:
  - notes
- id: no-1271
  bytecode: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-old
  bytecode: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - notes
- id: no-upgrade
  selector: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall function
  for:
  - upgradeable
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: ecrecover returns nothing for real code, EIP-7702 delegations still recover'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0bd9b91, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): the minimal
    proxy runs MevWalletV0, which recovers the meta-transaction signer with ecrecover and requires it to equal the
    stored owner; the owner without code can call transferOwnership directly to set a new owner without code. Candidate
    at bytecode evidence for the clone. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the minimal proxy runs MevWalletV0, which recovers the meta-transaction signer with ecrecover and requires it to equal the stored owner; the owner without code can call transferOwnership directly to set a new owner (and the new owner must have no code), so the amended text covers it (no unfixed); candidate at bytecode evidence for the clone; no other card covers this contract."
  claims: "fb7f1eeea79c3e99ab58c318a3e3061719b824e8eea89c11ef441b460e009fcd"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferOwnership (MevWalletV0.sol:72-80) is onlyOwner and rotate-owner succeeds from the stored owner, so the owner replaces the stored key by a direct call and the amended text covers it; no unfixed."
  claims: "307d5f456c774fe84923d026396dcde1eccf0f17ee31f572cc1e74bb5dc4b546"
related: []
---

## What happens

This proxy runs MevWalletV0, which executes a call its stored owner signs with ECDSA. If the owner's account takes real code, the signature fails unless it vouches; the owner can call transferOwnership directly to replace the key before taking code. The wallet holds 0.01 ETH and its nonce is 0.

## Evidence

- [MevWalletV0](https://etherscan.io/address/0x00000000008eabbe9a46fa87f0d1e41e62a96d50#code) recovers each meta-transaction signer with ecrecover and reverts unless it equals the stored owner.
- [transferOwnership](https://etherscan.io/address/0x00000000008eabbe9a46fa87f0d1e41e62a96d50#code) lets the owner set a new owner directly and rejects a new owner that has code.
- This [wallet](https://etherscan.io/address/0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48) holds 0.01 ETH, its nonce is 0, and its owner is an account with no code.

## Reviewer notes

### Mechanism

This 40-byte minimal proxy pushes 0x00000000008eabbe9a46fa87f0d1e41e62a96d50 and delegatecalls it. The verified implementation is MevWalletV0; the proxy keeps its own storage: owner() is 0xe2cc777d59b4d354ff1d55add7579726d04430c0 here and 0x...ff in the implementation (33). mevTx (182-214) calls check712 (196), which hashes the EIP-712 payload (99-101), recovers the signer with ecrecover (102), reverts PermanentlyInvalid when zero (104) and WrongSigner unless it equals owner (106). It sets nonce to max (206), runs to.call{value: msg.value}(data) or to.delegatecall(data) (161-177) and sets nonce = n + 1 (212). The owner has no code and nonce 587; the wallet's nonce is 0 and it holds 0.01 ETH. transferOwnership (72-80) is onlyOwner (65: msg.sender == owner or address(this)), so the owner can call it directly to set a new owner with no code (79). initialize (39-57) requires owner == 0 (40) and is closed. No ERC-1271 selector, no upgrade function, no other function moves ETH. The verified source does not fix a sender for mevTx (mevtx-external), and the wallet's nonce is 0, so no mevTx has succeeded and the card makes no claim about who sends it. The owner can replace the stored owner key by a direct call to transferOwnership behind the owner check (rotate-owner succeeds, rotate-denied reverts), so the key is replaceable by a direct call and the amended text covers it (no unfixed).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation; check712 only ecrecovers and compares with owner (102-106).
- Ruled out: a fixed key: transferOwnership sits behind msg.sender == owner (65); an owner call succeeds and another account's reverts, so the owner replaces the key by a direct call; covered.
- Ruled out: a sender shown for mevTx: the source fixes none and the wallet's nonce is 0, so none has succeeded; the card rests on the owner's direct key replacement, not on who sends mevTx.
- Ruled out: a direct path without the signature: only execute inside mevTx calls out (161-177, 196); transferOwnership changes only the owner; initialize is closed (40); fallback and receive only accept ETH (29-30).
- Ruled out: fixed gas: plain ecrecover (102); this is a rotation notice.
- Ruled out: the implementation row: its owner() is 0x...ff (33); this clone has its own storage.
- Ruled out: other copies: none.
- Ruled out: replay: none listed.
- Ruled out: owner state: no code and nonce 587 at the block; a 7702 delegation would still recover.
- Ruled out: wallet state: nonce() is 0 and it holds 0.01 ETH.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: settled covered: the owner replaces the stored owner by a direct call to transferOwnership; who sends mevTx is not fixed and none has succeeded.
