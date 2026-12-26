---
id: k1validator-0000002d-rotate-signer-before-migrating
format: 2
title: Nexus module refuses an owner's signatures once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  name: K1Validator
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0x0000002d6db27c52e3c11c1cf24072004ac75cba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the signing key's account takes real code, have the smart account record a new owner with transferOwnership,
  or move the funds out.
evidence_level: source
checks:
- id: op
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 144
  has: return _validateSignatureForOwner(smartAccountOwners[userOp.sender], userOpHash, userOp.signature)
  says: an operation counts only when the signature recovers to the owner recorded for the account
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 247
  has: if (_recoverSigner(hash, signature) == owner) return true;
  says: the signature is recovered with ECDSA and accepted only when it recovers to the stored owner
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 215
  has: return hash.tryRecover(signature);
  says: the recovery goes through solady's tryRecover
  for:
  - notes
- id: staticcall
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: node_modules/solady/src/utils/ECDSA.sol
  line: 191
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: tryRecover calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - notes
- id: install
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 74
  - 84
  has: smartAccountOwners[msg.sender] = newOwner;
  says: installing the module records the owner the account names
  for:
  - what
- id: rotate
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 96
  - 100
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the account itself can record a new owner; address zero and an address that holds code are refused
  for:
  - action
  - evidence-2
  - justification
- id: erc1271
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 224
  has: return _validateSignatureForOwner(smartAccountOwners[msg.sender], hash, signature);
  says: the ERC-1271 route recovers against the same stored owner
  for:
  - notes
- id: session
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 179
  has: return _validateSignatureForOwner(owner, hash, sig);
  says: the smart-session route checks the signature the same way against the owner it is given
  for:
  - notes
- id: name
  call: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  fn: name()(string)
  is: K1Validator
  says: the deployed contract answers with its source's name
  for:
  - evidence-1
- id: version
  call: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  fn: version()(string)
  is: 1.0.1
  says: the deployed version matches the source's version function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - what
- id: project
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 12
  has: developed by Biconomy
  says: the source names Biconomy as the developer of Nexus
  for:
  - project
- id: entrypoint-used
  call: '0xb7f9132ea19ed50c7d985f94f65c42b0285dd050'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "account 0xb7f9132e..., whose operations this module validates, trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000002d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the card''s reason (the operation''s sender is the smart account, nothing calls the
    owner''s account first) is not the ruling''s test - the covered way is the holder bundling its own operation,
    which counts as the holder sending wherever the EntryPoint version in use lets the holder''s wallet call handleOps,
    and survives only where that version''s guard requires tx.origin == msg.sender or a caller without code; this
    module names no version, emits no events and holds no value, so no re-runnabl (the card was edited after this
    answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A K1 validator module (Nexus-style), verified source at the block: it recovers each user operation''s
    signature with the precompile and compares it with the owner stored for the account, so an owner whose account
    takes real code loses operations until it rotates the stored key by its two-step transferOwnership. PQ-17, INFORMATIONAL
    migration notice, unfixed: no-vouch as the census read. The refuter agreed with every part but the unfixed reason
    as drafted and the card''s confirmed status: the 2026-12-20 ruling on the sorting batch makes the covered way
    a holder bundling its own operation with its wallet vouching first, which survives only where the accounts''
    entry point guards handleOps - and the module names no version, emits no events and holds no value, so no re-runnable
    check shows or excludes that way. The card now keeps that as its open question and stands a candidate; its activity
    rests on the census lead alone (1 caller, 341 recoveries, last at block 24682974). Also noted by the author
    as a latent fault beside this change, not filed: for an account whose recorded owner is the zero address, an
    invalid signature recovers zero and matches - reachable only through an account''s own routing.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovery-against-stored-owner source lines and the rotation path settle the card; the entry-point version question honestly keeps it a candidate."
  claims: "77c578deba3a98a186fea76c7543f258101078d4e1b08f3c8198de3fa158ffa5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "cf306b87f43fd036f759a07280d14b2aac965af360bdb1bcd514fcbba521685c"
related: []
---

## What happens

This module recovers each operation signature and compares it with the owner stored for the smart account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts. The account can also set a new owner.

## Evidence

- [validateUserOp](https://sourcify.dev/#/lookup/0x0000002d6db27c52e3c11c1cf24072004ac75cba) recovers each operation's signature and accepts it only from the owner recorded for the account.
- [transferOwnership](https://sourcify.dev/#/lookup/0x0000002d6db27c52e3c11c1cf24072004ac75cba) lets the account record a new owner, but refuses one whose address holds code.

## Reviewer notes

### Mechanism

validateUserOp (lines 143-145) looks up smartAccountOwners[userOp.sender] and returns success only when _validateSignatureForOwner (lines 244-250) recovers the signature to that stored owner, first raw and then with the eth-signed hash; the recovery is solady's tryRecover (line 215), a staticcall to the ecrecover precompile (ECDSA.sol line 191). The same comparison serves the module's ERC-1271 route (lines 164-170, 222-225) and its smart-session route (lines 176-180): each ends in a recovery against the stored owner, and none asks the owner's account. onInstall (lines 74-84) records the owner an account names when it installs the module; transferOwnership (lines 96-100) replaces it on the account's own call and refuses a new owner that is address zero or holds code. Under the study's pinned text, an owner whose account holds real code recovers nothing, so every operation this module authorizes fails. The amended text lets such an owner vouch from its own code, earlier in the same transaction, when it sends the operation itself. The recovery is sent all remaining gas (ECDSA.sol line 191), so no gas amount is fixed here. The study's census counted 341 recoveries through this contract in its window, from one caller, the last at block 24,682,974.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that asks an owner with code: the module's ERC-1271 route recovers with ECDSA against the same stored owner (lines 164-170, 222-225) and never calls the owner's account.
- Ruled out: an own-key reading: the compared value is the owner stored for the account (line 144), not the address the module runs at.
- Ruled out: a second way to pass without the stored key: all three entry points end in the same recovery against the stored owner (lines 143-145, 176-180, 222-225).
- Ruled out: a fixed gas amount: the recovery is sent all remaining gas (ECDSA.sol line 191); a tight verification gas limit would be the operation's own limit, and no replay of one is listed here.
- Ruled out: an unused-implementation reading: the module is standalone (no delegatecall, no proxy slots) and the study's census counted recoveries through it from one caller.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
