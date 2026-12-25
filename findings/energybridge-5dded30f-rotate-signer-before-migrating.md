---
id: energybridge-5dded30f-rotate-signer-before-migrating
format: 2
title: Energy Web bridge authors must be replaced before moving to real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  name: EnergyBridge
  project: energy-web
  code: verified
  code_url: https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code
  proxy_of: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace an author through removeAuthor and addAuthor with a fresh key before that author's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 569
  has: t1AddressToId[ecrecover(msgHash, v, r, s)]
  says: each confirmation is recovered with ecrecover and mapped to an author id by its address
  for:
  - evidence-1
  - justification
  - what
- id: explicit
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 635
  - 637
  has: For lowers all confirmations are explicit
  says: for lowers every confirmation is a recovered signature
  for:
  - evidence-1
  - what
- id: claim
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 548
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: a lower (claim or revert) is verified against the authors' confirmations
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 574
  has: required = (numActiveAuthors * 2 + 2) / 3;
  says: two thirds of the active authors, rounded up, must confirm
  for:
  - evidence-1
  - what
- id: active
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: numActiveAuthors()(uint256)
  is: 13
  says: 13 authors are active at the block, so 9 confirmations are required
  for:
  - what
- id: lowering
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: loweringEnabled()(bool)
  is: true
  says: lowering is enabled at the block
  for:
  - what
- id: paused
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: remove
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 236
  - 263
  has: function removeAuthor(
  says: removeAuthor revokes an author when the other authors confirm
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 207
  - 231
  has: function addAuthor(
  says: addAuthor adds a new author with a new key when the authors confirm
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minimum
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 250
  has: if (numActiveAuthors <= MINIMUM_AUTHOR_SET) revert NotEnoughAuthors();
  says: a removal is refused at four or fewer active authors
  for:
  - action
- id: upgrade
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 442
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {
  says: the owner can upgrade the implementation
  for:
  - evidence-2
- id: owner
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: owner()(address)
  is: '0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a'
  says: the owner at the block
  for:
  - evidence-2
- id: threshold
  call: '0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 owner signatures
  for:
  - evidence-2
- id: lift
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 527
  has: IERC20(token).safeTransferFrom(lifter, address(this), amount);
  says: the tokens held are those users lifted into the bridge
  for:
  - whose
- id: held
  call: '0xb66a5d30d04f076e78ffb0d045c55846fdcde928'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  is: 67753390796054356371457813
  says: the bridge holds about 67.75 million EWT (18 decimals)
  for:
  - what
  - whose
- id: ewt
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: EWT()(address)
  is: '0xb66a5d30d04f076e78ffb0d045c55846fdcde928'
  says: the bridge's core token is EWT
  for:
  - project
- id: ewtname
  call: '0xb66a5d30d04f076e78ffb0d045c55846fdcde928'
  fn: name()(string)
  is: Energy Web Token
  says: the bridge's core token names Energy Web
  for:
  - project
- id: setter
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 207
  - 220
  has: '_verifyConfirmations(false, proofHash, confirmations);'
  says: 'addAuthor adds an author only after the current authors'' confirmations pass'
  for:
  - notes
- id: open-submit
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 376
  has: 'function claimLower(bytes calldata lowerProof) external whenNotPaused nonReentrant {'
  says: 'claimLower has no caller check, only pause and reentrancy guards'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5dded30f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EnergyBridge proxy: lowers pay out only with ECDSA signatures from 9 of 13 active authors (all codeless,
    no ERC-1271), so five migrations stop lowers until the owner replaces authors with removeAuthor and addAuthor;
    holds about 67.75M EWT (unpriced). INFORMATIONAL PQ-17, project energy-web. Refuter agreed; noted that a replacement
    author needs an unused T2 key. No corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lowers need (13*2+2)/3=9 ecrecover-only author signatures (EnergyBridge.sol:569,574,635-637); removeAuthor/addAuthor rotate authors (207-263); node shows 13 active, unpaused, 3-of-5 Safe owner."
  claims: "551cec257d971e4106b4a4e39f548fc09f7cba8353accf2c37292977ba09bc4a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: open-submit (claimLower, any caller) pays users' lifted EWT on 9 of 13 author ECDSA signatures; only author-confirmed add/remove or an owner upgrade replace an author; no owner sweep"
  claims: "4244c5198dc16a91c270ecd73f0c72fcbe164478bcea2a78d4f9c9a2b11b3a75"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "079dd0f061d4fb4895b7cbb6f14f1a0badbb99b6771f6da5611d9c49a0adcb4c"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' EWT locks; the live owner Safe can upgrade and 9 of 13 authors can rotate keys; checks re-ran at the block."
  claims: "079dd0f061d4fb4895b7cbb6f14f1a0badbb99b6771f6da5611d9c49a0adcb4c"
related: []
---

## What happens

Anyone may claim a lower here; it pays tokens from the 67.75 million EWT held when 9 of 13 active authors sign with ECDSA. An author whose account takes real code cannot vouch, as its code does not run in that transaction. Only the authors' confirmations or an owner upgrade replace an author.

## Evidence

- [claimLower](https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code) needs ECDSA signatures from two thirds of the active authors and maps each recovered address to an author.
- [removeAuthor and addAuthor](https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code) replace an author when the others confirm; the owner, a Safe that needs 3 owner signatures, can also upgrade the bridge.

## Reviewer notes

### Mechanism

claimLower (line 376) and revertLower call _processLower, which calls _verifyConfirmations(true, ...) (line 548). For lowers every confirmation is an explicit signature (lines 635-638); _recoverAuthorId (line 569) maps the ecrecover result through t1AddressToId, so a signer whose account has real code recovers nothing and maps to id 0, which is never an author. The required count is (numActiveAuthors*2+2)/3 (line 574): 9 with 13 active authors at the block. With five active authors migrated, eight remain and lowers fail with BadConfirmations. For addAuthor, removeAuthor, publishRoot and triggerGrowth the sender's own author id counts without a signature (line 641), so a migrated author still confirms those by sending the transaction itself. An author's T1 address is linked to its id for good and its T2 key cannot change (line 226), so rotating means removeAuthor (refused at 4 or fewer active authors, line 250) and addAuthor of a new author with a fresh T1 and T2 key. The owner, a Safe that needs 3 owner signatures, can upgrade the UUPS implementation (line 442). Amended text: claimLower takes any caller (open-submit); the author's code never runs there to vouch, and only addAuthor and removeAuthor with the authors' confirmations (setter, remove) or the owner's upgrade (upgrade) replace an author.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for authors with code: _recoverAuthorId (line 569) uses ecrecover only.
- Ruled out: a signature-rechecked finding: a user's lower proof carries authors' signatures checked later on chain, but checkLower (lines 328-330) says a proof whose confirmations fall short is regenerated by the current authors, so a migrating author makes the user wait, not lose.
- Ruled out: a closed path: at the block the bridge is not paused, lowering is enabled and 13 authors are active.
- Ruled out: permitLift calls the token's own permit; that is the token's signed shortcut, and lift (line 306) is a direct path beside it.
- Ruled out: an unused implementation: this address is the proxy in use, with owner, authors and EWT balance of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
