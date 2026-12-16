---
id: spermrace-7fd92ee3-rotate-signer-before-migrating
format: 2
title: Race entry signatures fail if the operator's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Entries fail only if the operator key takes real code; the owner can replace that key or turn the
  check off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  name: SpermRace
  code: verified
  code_url: https://etherscan.io/address/0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point setOperatorAddress at another key, or turn entry signatures off, before the operator's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  lines:
  - 271
  - 274
  has: return signedHash.recover(signature) == operatorAddress;
  says: the signature is recovered with ECDSA and compared with the stored operator address only
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  lines:
  - 276
  - 283
  has: if (enforceRaceEntrySignature) {
  says: the signature is required only while enforceRaceEntrySignature is set
  for:
  - what
- id: entry
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  line: 77
  has: function enterRace(uint[] calldata tokenIds, bytes[] calldata signatures) external payable enforceSignatureEntry(tokenIds,
    signatures)
  says: race entry runs the signature modifier
  for:
  - what
- id: bet
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  line: 98
  has: enforceSignatureEntry(eggTokenIds, signatures)
  says: placing a bet runs the signature modifier
  for:
  - what
- id: rotate
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  lines:
  - 148
  - 150
  has: function setOperatorAddress(address _address) external onlyOwner { operatorAddress = _address; }
  says: the owner replaces the operator key
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  file: SpermRace.sol
  lines:
  - 267
  - 269
  has: function setEnforceRaceEntrySignature (bool _enableSignature) external onlyOwner { enforceRaceEntrySignature
    = _enableSignature; }
  says: the owner turns the signature requirement on or off
  for:
  - action
- id: operator
  storage: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  slot: 10
  is: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  says: operatorAddress (slot 10) is the owner's address
  for:
  - action
  - what
- id: owner
  call: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  fn: owner()(address)
  is: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  says: the owner
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: empty
  says: the owner and operator account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: 160
  says: the owner has sent 160 transactions, a live key
  for:
  - evidence-2
- id: rotate-call
  call: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  fn: setOperatorAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: []
  says: the owner's call to replace the operator succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: toggle-call
  call: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  fn: setEnforceRaceEntrySignature(bool)()
  args:
  - false
  from: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: []
  says: the owner's call to turn the signature check off succeeds at the block
  for:
  - action
  - justification
- id: flags
  storage: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  slot: 1
  is: '0x01a1e7921277ce21c2c2226a46e172c310391d378f'
  says: slot 1 packs the Sperm Game address, inProgress = 1 and enforceRaceEntrySignature = 0
  for:
  - what
- id: closed
  call: '0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96'
  fn: enterRace(uint256[],bytes[])()
  args:
  - []
  - []
  reverts_with: Race is in progress
  says: race entry reverts at the block because a race is in progress
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7fd92ee3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): SpermRace entries and bets need an ECDSA signature from operatorAddress
    (slot 10, the owner''s keyless account) when the entry check is on; the owner (nonce 160) can setOperatorAddress,
    toggle the check and endRace, all passing at the block. Dormant, not closed: check off and a race in progress.
    Holds 0 ETH. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "52fd4c2b5d93d55ec79da8f91309e55c39b93c45556d600b68b02f784eceef7e"
related: []
---

## What happens

SpermRace can require each race entry and bet to carry an ECDSA signature by one stored operator key, which is the owner's. If that account takes real code, entries fail; an EIP-7702 delegation keeps working. At this block the check is off and a race is running, so entries are closed.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96#code) compares the recovered signer with the stored operator address only, with no ERC-1271 path.
- [setOperatorAddress](https://etherscan.io/address/0x7fd92ee3144ee499e1160e0550bf95fe6ad18f96#code) lets the owner, a key that has sent 160 transactions, replace the operator.

## Reviewer notes

### Mechanism

enterRace (line 77) and placeBet (line 98) run the enforceSignatureEntry modifier (lines 276-285): when enforceRaceEntrySignature is set, each token id needs a signature whose ECDSA recovery equals operatorAddress (isValidSignature, lines 271-274, an eth_sign prefix over keccak of the token id). There is no ERC-1271 branch, so once the operator's account holds real code its signatures never match. The owner (onlyOwner, a direct call that still works from an account with code) can replace the operator with setOperatorAddress (lines 148-150) or turn the check off with setEnforceRaceEntrySignature (lines 267-269); both calls succeed from the owner at the block. Storage layout: slot 0 Ownable _owner; slot 1 packs spermGameContract (Sperm Game), inProgress (byte 20 = 1) and enforceRaceEntrySignature (byte 21 = 0); slot 10 operatorAddress = the owner, an account with no code. With inProgress set, enterRace reverts with Race is in progress until the owner calls endRace, so the signed path is dormant, not closed: the live owner can reopen it and turn signatures on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: isValidSignature (lines 271-274) has none.
- Ruled out: a fixed gas amount: the recovery is the library's ecrecover call with no gas constant, so nothing breaks under the change with nobody migrating.
- Ruled out: path closed for good: the owner is a live account with no code that can call endRace and setEnforceRaceEntrySignature, so the dormant path can reopen.
- Ruled out: a rated finding: no party holds an operator signature the contract re-checks after acting on it; signatures only gate new entries.
- Ruled out: the study's LOW rating: a key holder that must move its own account to real code before anything breaks is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
