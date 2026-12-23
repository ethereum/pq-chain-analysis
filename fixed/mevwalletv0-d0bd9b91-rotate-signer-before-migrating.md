---
id: mevwalletv0-d0bd9b91-rotate-signer-before-migrating
format: 2
title: MevWalletV0 owner must replace its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can replace the stored key directly.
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
  - what
- id: transfer
  source: '0x00000000008eabbe9a46fa87f0d1e41e62a96d50'
  file: contracts/MevWalletV0.sol
  lines:
  - 72
  - 80
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership is onlyOwner and replaces the stored owner
  for:
  - action
  - evidence-2
  - justification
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
  - evidence-2
  - justification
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
  - what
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
  - what
- id: rotate-denied
  call: '0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a call to transferOwnership from another account reverts
  for:
  - notes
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
related: []
---

## What happens

This 40-byte proxy runs MevWalletV0 code that executes a call its stored owner signs with ECDSA. If the owner's account takes real code, mevTx reverts; an EIP-7702 delegation still works. The owner can call transferOwnership directly to replace the key; the wallet holds 0.01 ETH and its nonce is 0.

## Evidence

- [MevWalletV0](https://etherscan.io/address/0x00000000008eabbe9a46fa87f0d1e41e62a96d50#code) recovers each meta-transaction signer with ecrecover and reverts unless it equals the stored owner.
- [transferOwnership](https://etherscan.io/address/0x00000000008eabbe9a46fa87f0d1e41e62a96d50#code) lets the owner set a new owner directly and rejects a new owner that has code.
- This [wallet](https://etherscan.io/address/0xd0bd9b91a8bf8016fbe0ed7b8f98f049c411be48) holds 0.01 ETH, its nonce is 0, and its owner is an account with no code.

## Reviewer notes

### Mechanism

This address is a 40-byte minimal proxy whose code pushes the 15 low bytes of 0x00000000008eabbe9a46fa87f0d1e41e62a96d50 and delegatecalls it on every call. The verified implementation is MevWalletV0; the proxy keeps its own storage: owner() is 0xe2cc777d59b4d354ff1d55add7579726d04430c0 here and 0x...ff in the implementation (line 33). mevTx (lines 182-214) calls check712 (line 196), which hashes the EIP-712 payload (lines 99-101), recovers the signer with ecrecover (line 102), reverts PermanentlyInvalid when it is zero (line 104) and WrongSigner unless it equals owner (line 106). It sets nonce to max (line 206), runs to.call{value: msg.value}(data) or to.delegatecall(data) (lines 161-177) and sets nonce = n + 1 (line 212). The owner has no code and nonce 587; the wallet's nonce is 0 and it holds 0.01 ETH. transferOwnership (lines 72-80) is onlyOwner (line 65: msg.sender == owner or address(this)), so the owner can call it directly to set a new owner with no code (line 79). initialize (lines 39-57) requires owner == 0 (line 40) and is closed. No ERC-1271 selector, no upgrade function, no other function moves ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code; check712 only ecrecovers and compares with owner (lines 102-106).
- Ruled out: A fixed key: transferOwnership sits behind msg.sender == owner (line 65); an owner call succeeds and another account's reverts, so the owner can rotate before or after migrating; the amended text covers it, so unfixed is left out.
- Ruled out: A direct path without the signature: only execute inside mevTx calls out (lines 161-177, 196); transferOwnership changes only the owner; initialize is closed (line 40); fallback and receive only accept ETH (lines 29-30).
- Ruled out: Fixed gas: the recovery is a plain Solidity ecrecover call (line 102); this is the rotation notice, not a gas finding.
- Ruled out: The implementation row: its own owner() is 0x...ff (constructor, line 33), so that address alone is not in use; this clone has its own storage and an EOA owner.
- Ruled out: Other copies: the study counts one (this address); other clones have their own state and are not read here.
- Ruled out: Replay: the dossier lists none for this address; the card rests on verified source and calls at the block.
- Ruled out: Owner state: no code and nonce 587 at the block, so an ECDSA key controls it; an EIP-7702 delegation would still recover.
- Ruled out: Wallet state: nonce() is 0, so no meta-transaction has succeeded; it holds 0.01 ETH and its owner can still sign one.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
