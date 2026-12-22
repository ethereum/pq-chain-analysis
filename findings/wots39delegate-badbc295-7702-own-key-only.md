---
id: wots39delegate-badbc295-7702-own-key-only
format: 2
title: WOTS39 account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  switch logic first.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  name: WOTS39Delegate
  code: verified
  code_url: https://etherscan.io/address/0x87166295df3aeb1d8aa5859b335e715cfddfac43#code
  copies: 1
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or delegate it to logic that does not need its own ECDSA key, before
  it takes real code.
evidence_level: source
checks:
- id: name
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 57
  has: contract WOTS39Delegate {
  says: the verified delegate logic is WOTS39Delegate
  for:
  - name
  - what
- id: initsigner
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  lines:
  - 138
  - 143
  has: address classicalSigner = msg.sender;
  says: initialize stores its caller as the classical ECDSA signer
  for:
  - evidence-1
  - what
- id: setonce
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 134
  has: if (_loadBool(SLOT_INITIALIZED))                  revert AlreadyInitialized();
  says: initialize reverts once the account is initialized, so the signer is set once
  for:
  - action
  - evidence-1
  - what
- id: refresh
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  lines:
  - 297
  - 311
  has: _storeUint(SLOT_CHAIN_INDEX, newChainIndex);
  says: refreshAuthChain changes only the auth chain tip, count and index, not the signer
  for:
  - evidence-1
- id: cmpuop
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 211
  has: if (_recoverSigner(ethHash, wit.sigECDSA) != _loadAddr(SLOT_CLASSICAL_SIGNER)) {
  says: a user operation fails unless the ECDSA signature recovers the stored signer
  for:
  - evidence-2
  - what
- id: cmp1271
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 247
  has: if (_recoverSigner(domainHash, sigECDSA) != _loadAddr(SLOT_CLASSICAL_SIGNER)) {
  says: the ERC-1271 reply fails unless the ECDSA signature recovers the stored signer
  for:
  - evidence-2
  - what
- id: ecr
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 416
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-2
- id: exec
  source: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  file: src/WOTS39Delegate.sol
  line: 268
  has: if (msg.sender != ENTRY_POINT) revert OnlyEntryPoint();
  says: execute runs calls only for the EntryPoint, that is after a validated user operation
  for:
  - evidence-2
  - what
- id: deleg
  code: '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  is: delegation
  target: '0x87166295df3aeb1d8aa5859b335e715cfddfac43'
  says: the account's code is an EIP-7702 delegation to WOTS39Delegate
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: signer
  storage: '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  slot: '0x94a690dc443b6b85388734d484c08765d6fc6b50bf2eebafa121fb155a1e9b2c'
  is: '0x000000000000000000000000badbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  says: the classical signer slot, keccak256("wots39.v1.classicalSigner"), holds the account's own address
  for:
  - evidence-3
  - what
  - whose
- id: inited
  storage: '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  slot: '0x8fb8ee5557efd3c31c81e9c8e0587c5b11c48685866144fa5379b02be5b51340'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the initialized slot, keccak256("wots39.v1.initialized"), is set, so initialize cannot run again
  for:
  - notes
- id: nonce
  nonce: '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  is: 5
  says: 'the account''s nonce is 5: its own key sends its transactions, so what it holds is its holder''s'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c'
  is: 693062511493550
  says: the account holds 0.00069 ETH
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-7702.md
  says: an EOA's key can set or change its delegation with a new authorization
  for:
  - action
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-badbc295, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An EIP-7702 account''s own logic accepts only its own key: PQ-20 (7702-own-key-only), INFORMATIONAL,
    funds-locked. Re-keyed from fixed-signer: the stored signer slot holds the account''s own address and nothing
    replaces it, as on confirmed card contract-ba01249b. Refuter agreed on every part.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. An EIP-7702 account's own logic accepts only its own key: PQ-20 (7702-own-key-only), INFORMATIONAL, funds-locked. Re-keyed from fixed-signer: the store"
  claims: "1b935fda60fcd29b381f3355d6723d9fdd3955df3c9c5dd5360e20b4b3b60cd0"
related: []
---

## What happens

This account runs WOTS39Delegate logic through an EIP-7702 delegation, which keeps working. Its user operations and signature replies need an ECDSA signature from the account's own key, set once with no way to change it. As real code that key stops counting and EIP-3607 stops it sending: funds lock.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0x87166295df3aeb1d8aa5859b335e715cfddfac43) stores the caller of a one-time initialize as the ECDSA signer; no function changes it.
- [User operations and ERC-1271 replies](https://sourcify.dev/#/lookup/0x87166295df3aeb1d8aa5859b335e715cfddfac43) recover the signer with ecrecover and fail unless it is that signer; execute runs only for the EntryPoint.
- The [account](https://etherscan.io/address/0xbadbc2953c3f465b6c1265ddfcbc59c3edb7ef8c) delegates to this logic, stores itself as that signer, has nonce 5 and holds 0.00069 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to the verified WOTS39Delegate. initialize (lines 128-149) can run once (line 134) and stores msg.sender as the classical signer (lines 138, 143); at the block that slot holds the account's own address. validateUserOp (EntryPoint only, line 170) checks a hash-chain preimage, then requires ecrecover of the signed userOpHash to equal the stored signer (line 211), then a WOTS+ signature; all three must pass. isValidSignature also requires the ECDSA signer (line 247) beside WOTS+. execute and executeBatch run only for the EntryPoint (lines 268, 278). refreshAuthChain (lines 297-311) changes only the auth chain, not the signer. No function writes the signer slot after initialize. Under EIP-8151 a recovery of an address with real code returns nothing, so as real code the account fails every user operation and ERC-1271 check, and EIP-3607 stops it sending transactions; as a 7702 delegation it keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (fixed signer): the stored signer is the account's own address (storage at the block), so the code trusts the account's own key: rule 3 of Choosing between patterns gives PQ-20, which the amended EIP-8151 does not cover (only the account's code could vouch, and this logic never does).
- Ruled out: an ERC-1271 or other path for a signer with code: the signer is the account itself; isValidSignature itself needs the ECDSA match (line 247).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin (line 416), which forwards the available gas.
- Ruled out: sender-gas-limits: the recovered address is the user operation's sender, already warm in the transaction, so the amended price adds nothing; no replay was available for this row.
- Ruled out: a second key or setter: refreshAuthChain replaces only the auth tip and count (lines 308-310); initialize reverts once set (line 134), and the initialized slot is 1 at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
