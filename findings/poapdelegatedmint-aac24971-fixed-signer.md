---
id: poapdelegatedmint-aac24971-fixed-signer
format: 2
title: POAP delegated mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting needs the fixed signer's ECDSA voucher; if that account takes real code, recovery is empty
  and mint reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  name: PoapDelegatedMint
  code: verified
  code_url: https://etherscan.io/address/0xaac2497174f2ec4069a98375a67d798db8a05337#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7c257324b69406964622cdd981db832d6370082'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new delegated mint with a new signer before the signer's account takes real code; keep the signer
  on an EOA or a delegation.
evidence_level: source
checks:
- id: compare
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  lines:
  - 814
  - 817
  has: return (_recoverSigner(message, _signed_message) == validSigner);
  says: a voucher passes only when its ECDSA recovery equals validSigner
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 815
  has: bytes32 message = keccak256(abi.encodePacked(_event_id, _receiver));
  says: the signed message binds the event id and the receiver
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 792
  has: return ecrecover(message, v, r, s);
  says: the recovery calls the ecrecover precompile and has no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  lines:
  - 780
  - 784
  has: validSigner = _validSigner;
  says: the constructor writes validSigner once at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-write
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 783
  has: owner = msg.sender;
  says: the constructor stores owner, which no function in the source reads
  for:
  - notes
- id: mint-public
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 819
  has: function mintToken(uint256 event_id, address receiver, bytes memory signedMessage) public returns (bool)
    {
  says: mintToken is public, so the minter sends the call
  for:
  - evidence-1
  - what
  - whose
- id: mint-revert
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 821
  has: require(_isValidData(event_id, receiver, signedMessage), "Invalid signed message");
  says: a failed signer check reverts the mint with Invalid signed message
  for:
  - justification
  - what
- id: processed
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  lines:
  - 823
  - 825
  has: processed[signedMessage] = true;
  says: each voucher signature is marked processed and cannot be used twice
  for:
  - notes
- id: mint-to-receiver
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 827
  has: return POAPToken.mintToken(event_id, receiver);
  says: a passing mint sends the POAP to the receiver named in the call
  for:
  - evidence-1
  - what
  - whose
- id: call-revert
  call: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: mintToken(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Invalid signed message
  says: a call from another address with an empty recovery reverts Invalid signed message
  for:
  - justification
  - what
  - whose
- id: valid-signer
  call: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: validSigner()(address)
  is: '0xa7c257324b69406964622cdd981db832d6370082'
  says: the fixed signer is 0xa7c257324b69406964622cdd981db832d6370082
  for:
  - evidence-2
  - what
- id: owner
  call: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: owner()(address)
  is: '0xa7c257324b69406964622cdd981db832d6370082'
  says: the owner is the same address as the signer
  for:
  - notes
- id: no-setter
  selector: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: setValidSigner(address)
  absent: true
  says: no setValidSigner function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-setter2
  selector: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - action
  - evidence-2
- id: no-upgrade
  selector: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function in the runtime code
  for:
  - notes
- id: no-proxy
  storage: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xa7c257324b69406964622cdd981db832d6370082'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xa7c257324b69406964622cdd981db832d6370082'
  is: 188
  says: the signer account has sent 188 transactions
  for:
  - evidence-2
- id: token-slot
  storage: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  slot: 1
  is: '0x00000000000000000000000022c1f6050e56d2876009903609a2cc3fef83b415'
  says: the POAP token stored at slot 1 is 0x22c1f6050e56d2876009903609a2cc3fef83b415
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaac2497174f2ec4069a98375a67d798db8a05337'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - action
  - justification
  - what
- id: poap-gate
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/Poap.sol
  line: 187
  has: public whenNotPaused onlyEventMinter(eventId) returns (bool)
  says: the POAP token's mint requires the event's minter or an admin
  for:
  - notes
- id: poap-admin
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isAdmin(address)(bool)
  args:
  - '0xa7c257324b69406964622cdd981db832d6370082'
  is: true
  says: the signer address is an admin of the POAP token contract
  for:
  - notes
- id: poap-admin-del
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isAdmin(address)(bool)
  args:
  - '0xaac2497174f2ec4069a98375a67d798db8a05337'
  is: false
  says: the delegated mint is not a POAP admin at the block
  for:
  - evidence-3
  - what
- id: poap-admin-signer
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isAdmin(address)(bool)
  args:
  - '0xa7c257324b69406964622cdd981db832d6370082'
  is: true
  says: the signer 0xa7c257... is a POAP admin at the block
  for:
  - evidence-3
  - what
- id: poap-minter-262
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isEventMinter(uint256,address)(bool)
  args:
  - 262
  - '0xaac2497174f2ec4069a98375a67d798db8a05337'
  is: false
  says: the delegated mint is not an event minter for event 262
  for:
  - evidence-3
  - what
- id: poap-minter-1
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isEventMinter(uint256,address)(bool)
  args:
  - 1
  - '0xaac2497174f2ec4069a98375a67d798db8a05337'
  is: false
  says: the delegated mint is not an event minter for event 1
  for:
  - evidence-3
  - what
- id: poap-mint-revert
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: mintToken(uint256,address)(bool)
  args:
  - 262
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  reverts_with: Sender is not Event Minter
  says: 'a POAP mint called from the delegated mint reverts: not an event minter'
  for:
  - evidence-3
  - what
- id: poap-paused
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: paused()(bool)
  is: false
  says: the POAP token is not paused at the block
  for:
  - what
- id: poap-gate-src
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/Poap.sol
  line: 187
  has: public whenNotPaused onlyEventMinter(eventId) returns (bool)
  says: the POAP token's mintToken is gated by onlyEventMinter
  for:
  - evidence-3
  - what
- id: poap-roles-src
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/PoapRoles.sol
  lines:
  - 68
  - 69
  has: require(isEventMinter(eventId, msg.sender), "Sender is not Event Minter");
  says: onlyEventMinter requires the caller to be an event minter
  for:
  - evidence-3
  - what
- id: poap-isem-src
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/PoapRoles.sol
  line: 89
  has: return isAdmin(account) || _minters[eventId].has(account);
  says: isEventMinter is an admin or the event's minter
  for:
  - evidence-3
  - what
- id: poap-addminter-src
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/PoapRoles.sol
  line: 99
  has: function addEventMinter(uint256 eventId, address account) public onlyEventMinter(eventId) {
  says: a POAP admin can add an event minter for any event
  for:
  - evidence-3
  - what
- id: poap-addadmin-src
  source: '0x4e90495f66fb04a5fba401967abd607e2ea0ab46'
  file: contracts/PoapRoles.sol
  line: 109
  has: function addAdmin(address account) public onlyAdmin {
  says: a POAP admin can add another admin
  for:
  - evidence-3
  - what
- id: poap-impl-slot
  storage: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000004e90495f66fb04a5fba401967abd607e2ea0ab46'
  says: the POAP proxy's implementation is 0x4e90495..., the source checked
  for:
  - notes
- id: tx-last
  tx: '0xec472ee5d641a7d453447b70f5a5457911d3d9ac1cf5679d7d00d543410855df'
  to: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  ok: false
  says: the last transaction to the delegated mint (block 20,453,370) failed
  for:
  - evidence-3
  - what
- id: owner-call
  call: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: owner()(address)
  is: '0xa7c257324b69406964622cdd981db832d6370082'
  says: the owner is the same address as the signer
  for:
  - notes
- id: name-call
  call: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  fn: name()(string)
  is: POAP Delegated Mint
  says: the contract's name is POAP Delegated Mint
  for:
  - notes
- id: ctor-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  lines:
  - 780
  - 784
  has: validSigner = _validSigner;
  says: the constructor sets validSigner once
  for:
  - notes
- id: ecrecover-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 792
  has: return ecrecover(message, v, r, s);
  says: the recovery uses ecrecover alone
  for:
  - notes
- id: compare-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  lines:
  - 814
  - 817
  has: return (_recoverSigner(message, _signed_message) == validSigner);
  says: the recovered address is compared with validSigner
  for:
  - notes
- id: hash-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 815
  has: bytes32 message = keccak256(abi.encodePacked(_event_id, _receiver));
  says: the signed message binds the event id and the receiver
  for:
  - notes
- id: mint-public-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 819
  has: function mintToken(uint256 event_id, address receiver, bytes memory signedMessage) public returns (bool)
    {
  says: mintToken is public
  for:
  - notes
- id: mint-revert-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 821
  has: require(_isValidData(event_id, receiver, signedMessage), "Invalid signed message");
  says: a failed signature check reverts the mint
  for:
  - notes
- id: mint-to-receiver-src
  source: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  file: PoapDelegatedMint.sol
  line: 827
  has: return POAPToken.mintToken(event_id, receiver);
  says: a passing mint calls the POAP token's mintToken for the receiver
  for:
  - notes
- id: sel-mint
  bytecode: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  has: 6302cce70b
  says: the runtime code carries mintToken's selector 0x02cce70b
  for:
  - notes
- id: gas-staticcall
  bytecode: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  has: 5afa
  says: the runtime forwards all gas to ecrecover (GAS then STATICCALL)
  for:
  - notes
- id: gas-call
  bytecode: '0xaac2497174f2ec4069a98375a67d798db8a05337'
  has: 5af1
  says: the runtime forwards all gas to the POAP token call (GAS then CALL)
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aac24971, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1: the card says the contract mints a POAP to the receiver, but at the block
    the POAP token refuses its mints: the delegated mint is not a POAP admin and not an event minter for any event
    ID 0-59,999, and its last transaction (block 20,453,370) reverted ''Sender is not Event Minter''; the card must
    state the dormancy (the signer 0xa7c257..., a POAP admin, can add it back with addAdmin/addEventMinter).; poap-admin
    check: the signer is a POAP admin, but the caller of POAPToken.mintTo (the card was edited after this answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PoapDelegatedMint (verified, not a proxy): mintToken is public and recovers each ECDSA voucher against
    the validSigner set only in the constructor (no setter or upgrade); users send the mint and cannot make the
    signer vouch. The contract is dormant at the block: the POAP token''s mintToken is onlyEventMinter(eventId)
    and the contract is neither an admin nor an event minter (its last transaction at block 20,453,370 reverted
    ''Sender is not Event Minter''); the signer is a POAP admin who can add the contract with addEventMinter or
    addAdmin, so the path is dormant, not closed. PQ-17 fixed-signer, INFORMATIONAL, liveness, unfixed: third-party,
    whose users. Refuter objected that the card did not state the dormancy and that the poap-admin check did not
    show the mint works; reader agreed, added the dormancy to What happens, Evidence and mechanism, added the POAP
    role/minter/revert checks and the last-transaction check, and rewrote the ruled_out line. Corrected draft accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: mintToken needs the fixed signer's ECDSA voucher and is dormant at the block (POAP token refuses mints, admin signer can re-add it); users cannot make it vouch."
  claims: "de8a1c3436734b81dc54251fb5058b5f08b67f4872f2354ccdba487f76534987"
related: []
---

## What happens

This contract mints a POAP to the receiver named in a voucher from its fixed signer. The POAP token refuses its mints now (not an event minter); the signer, a POAP admin, can add it. If the signer takes real code, recovery fails and mint reverts; users cannot make it vouch.

## Evidence

- [mintToken](https://etherscan.io/address/0xaac2497174f2ec4069a98375a67d798db8a05337#code) recovers each voucher with ECDSA and compares it with validSigner; it calls the POAP token's mintToken.
- [The constructor](https://etherscan.io/address/0xaac2497174f2ec4069a98375a67d798db8a05337#code) sets validSigner once; nothing replaces it, no upgrade; the signer has no code and 188 transactions.
- [At the block](https://etherscan.io/address/0xaac2497174f2ec4069a98375a67d798db8a05337) the POAP token refuses mints (not an event minter; last call reverted); the signer, a POAP admin, can add it.

## Reviewer notes

### Mechanism

mintToken (PoapDelegatedMint.sol 819-828) is public and takes (event_id, receiver, signedMessage). Line 821 requires _isValidData; lines 814-817 hash keccak256(abi.encodePacked(_event_id, _receiver)) and return _recoverSigner(message, _signed_message) == validSigner (line 816). _recoverSigner (lines 786-793) splits a 65-byte signature and calls ecrecover (line 792) with all gas; no ERC-1271 path. Lines 825-827 mark the signature processed and call POAPToken.mintToken(event_id, receiver); POAPToken is 0x22c1f605...b415 (slot 1). validSigner is written only in the constructor (line 781); no setter, upgrade or proxy. At the block validSigner is 0xa7c257...0082 (the deployer), no code, nonce 188. Under EIP-8151 ecrecover returns nothing for an account with real code, so the recovery is address(0) != validSigner and line 821 reverts 'Invalid signed message'. The minter sends mintToken; the signer's account is not called, so it cannot vouch; an EIP-7702 delegation still recovers. The contract is dormant at the block: the POAP token's mintToken is onlyEventMinter(eventId) (Poap.sol 187; PoapRoles.sol 68-69, 89), and the delegated mint is neither an admin nor an event minter for any event (0-59,999 checked); its last transaction (block 20,453,370) reverted 'Sender is not Event Minter'. The signer is a POAP admin and can add the contract with addEventMinter or addAdmin (PoapRoles.sol 99, 109): dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector in the runtime code; _recoverSigner calls ecrecover (line 792).
- Ruled out: A signer setter or upgrade: validSigner is written only in the constructor (line 781); setValidSigner, setSigner and upgradeTo are absent; the EIP-1967 slot is 0.
- Ruled out: A path closed for good: the POAP token refuses the contract's mints at the block (not an admin or event minter; last call reverted), but the signer is a POAP admin who can add it, so the path is dormant, not closed.
- Ruled out: The amended text covering this contract: users submit the voucher; mintToken never calls the signer's account, so it cannot vouch.
- Ruled out: An empty recovery accepted as a match: validSigner is non-zero; an empty recovery reverts 'Invalid signed message'.
- Ruled out: A fixed gas amount: ecrecover gets all remaining gas (line 792); no replay or scan lead.
- Ruled out: Another mint path without the signer: mintToken is the only function that calls POAPToken.mintToken; processed signatures cannot replay (line 823).
- Ruled out: Value and whose: value.usd is 0 and the contract holds 0 ETH; it moves no ETH or other tokens; users lose the POAP.
- Ruled out: A real transaction or replay: the dossier lists no use, scan or replay.
- Ruled out: Other tokens held: not read, so the card claims nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
