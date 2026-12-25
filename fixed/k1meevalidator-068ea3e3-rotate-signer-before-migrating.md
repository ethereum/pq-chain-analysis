---
id: k1meevalidator-068ea3e3-rotate-signer-before-migrating
format: 2
title: Smart account owner keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  name: K1MeeValidator
  code: verified
  code_url: https://etherscan.io/address/0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a fresh owner key with transferOwnership from the smart account before that key's account takes real
  code.
evidence_level: source
checks:
- id: owner-stored
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  line: 24
  has: mapping(address => address) public smartAccountOwners;
  says: one owner key is stored for each smart account in this mapping
  for:
  - what
- id: uop-owner
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 129
  - 130
  has: address owner = smartAccountOwners[userOp.sender];
  says: an operation is checked against the owner recorded for the account that sent it
  for:
  - evidence-1
  - what
- id: dispatch
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/libraries/SuperTxEcdsaValidatorLib.sol
  lines:
  - 32
  - 47
  has: UserOpValidatorLib.validateUserOp(userOpHash
  says: the signature's type byte selects one of four validation libraries, and any other byte reverts
  for:
  - what
- id: ecdsa
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/libraries/util/EcdsaLib.sol
  lines:
  - 16
  - 18
  has: == expectedSigner) return true;
  says: a signature counts only when ECDSA recovery of the raw hash or its eth-signed form returns the expected
    owner, else the check returns false
  for:
  - evidence-1
  - justification
  - what
- id: install
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 56
  - 61
  has: require(!_isContract(newOwner), NewOwnerIsContract());
  says: installing writes the account's own owner entry and requires a non-zero owner whose account holds no code
  for:
  - action
- id: rotate
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 77
  - 80
  has: smartAccountOwners[msg.sender] = newOwner;
  says: transferOwnership replaces the calling account's own owner key, under the same zero and code guards
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 199
  - 206
  has: _validateSignatureForOwner(smartAccountOwners[msg.sender], hash, signature);
  says: the module's signed-message answer checks the same stored owner with the same ECDSA comparison and never
    calls the owner's account
  for:
  - notes
- id: session-owner
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 154
  - 165
  has: address owner = address(bytes20(data[0:20]));
  says: the smart-session entry checks an owner its caller passes in, not the stored one
  for:
  - notes
- id: ecrecover
  source: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 128
  - 144
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin with no gas constant, and a signature that does not verify
    returns the zero address
  for:
  - notes
- id: sel-vop
  selector: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: the deployed code carries the operation check this card describes
  for:
  - evidence-1
- id: sel-rotate
  selector: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  fn: transferOwnership(address)
  says: the deployed code carries the function that replaces an owner key
  for:
  - evidence-2
- id: version
  call: '0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d'
  fn: version()(string)
  is: 1.0.0
  says: the deployed code answers with the version the verified source returns
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in
    the same transaction
  for:
  - justification
  - what
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x0000000000000000000000007e5b77bbd9fd84e17cc2176c0794b3165729b94c"]
  from: 22495011
  to: 22495011
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-068ea3e3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A K1 validator module (version 1.0.0, verified source at the block): validateUserOp authorises each
    account''s operation only when ECDSA recovery returns the owner key stored for that account, so an owner whose
    account takes real code loses operations until the account sets a fresh owner by transferOwnership. PQ-17, INFORMATIONAL
    migration notice, impact liveness, unfixed: no-vouch as the census read. The refuter agreed with every part
    and weighed the covered way under the 2026-12-20 ruling on the sorting batch: it turns on the entry-point version
    in use, which the module does not name, and no installed account is on record (the module emits no events),
    so no re-runnable check shows or excludes it - the open question keeps the card a candidate with its no-vouch
    as filed. The settled sibling card for the module''s other deployment was a lead only; every sentence here is
    re-backed by checks on this address''s own source, selectors, version and the amended-EIP ref. Open: which accounts
    installed it, and the team (the published MEE validator deployments sit at other addresses; project left out
    rather than guessed).'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner-stored recovery lines, the code-refusing rotation and the amended-EIP reasoning settle the card; the entry-point version question honestly keeps it a candidate."
  claims: "f0323a5d31f5e8858260fbeb042cfaf80ea39e3ba25da71067362385889bdf26"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "82bef243dd56d846d16fb46716d919c41561f93a00c4853a6c98a3f61d1475d6"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rotate shows the account replaces its own key, and handleops-open shows it can bundle its own operation on EntryPoint v0.7: covered"
  claims: "82bef243dd56d846d16fb46716d919c41561f93a00c4853a6c98a3f61d1475d6"
related: []
---

## What happens

This validator accepts an operation only when its signature recovers to the owner key stored for the account. transferOwnership replaces that key. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d#code) checks each operation against the owner stored for its sender and recovers the signature with ECDSA.
- [transferOwnership](https://etherscan.io/address/0x068ea3e30788abafdc6fd0b38d20bd38a40a2b3d#code) writes the calling account's own owner entry and refuses an owner whose account holds code.

## Reviewer notes

### Mechanism

validateUserOp (lines 129-130) reads owner = smartAccountOwners[userOp.sender] and calls SuperTxEcdsaValidatorLib, which dispatches on the signature's type byte (lines 32-47). Each of the four libraries ends in EcdsaLib.isValidSignature: ECDSA recovery of the raw hash, then of its eth-signed form, must return the stored owner, else the operation fails. A failed signature returns the zero address (ECDSA.sol 128-144), and both setters require a non-zero owner, so it never matches a stored owner. The signed-message entry (line 206) checks the same stored owner the same way. onInstall (lines 56-61) writes the owner and transferOwnership (lines 77-80) replaces it; both write the caller's own entry and refuse a zero owner and one whose account holds code (extcodesize, lines 253-258). The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 ask to an owner with code: the signed-message entry runs the same comparison against the stored owner and never calls it (lines 199-206).
- Ruled out: A second operation path: all four signature types end in the same ECDSA comparison against the stored owner (lines 32-47).
- Ruled out: A passed-in owner: the smart-session entry checks an owner its caller passes in, and decides no account operation (lines 154-165).
- Ruled out: A failed recovery matching: it returns the zero address (ECDSA.sol 128-144), and both setters require a non-zero owner (lines 59 and 78).
- Ruled out: A fixed gas amount: the recovery is the ecrecover builtin with no gas constant (ECDSA.sol 142); the higher recovery price is the separate gas-limit row's subject, and no replay of this module is published.

### Questions

- Which smart accounts have installed this module and hold an owner key? The module emits no events; the study's tables name no account, and the census study's traces hold the addresses.
- Which team runs this deployment? The module is Biconomy's published MEE K1 Validator; this source carries no author line, and Biconomy's published deployments (v1.0.3, v1.1.0, v1.2.0) sit elsewhere.
- If an owner key's account takes real code, can the account still act through another validator, or is it locked? That depends on each account's other modules; this card's code does not show them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
