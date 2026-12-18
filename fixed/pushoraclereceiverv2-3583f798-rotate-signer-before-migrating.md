---
id: pushoraclereceiverv2-3583f798-rotate-signer-before-migrating
format: 2
title: Push oracle's intent signers must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the live owner can authorise another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  name: PushOracleReceiverV2
  code: verified
  code_url: https://etherscan.io/address/0x3583f79886aa6fcbd5d2575b3d27311399d447a6#code
  copies: 14
  family: 2e761ac4fcb61e4217cedc53b8a3230f
  upgradeable: 'no'
  admin: '0x26c95f6718153717e3df05e19d607eb24e117551'
value:
  usd: 596
  basis: held
activity:
  txs_90d: 110
impact: liveness
action: Before an authorised signer's account takes real code, authorise a key without code with setSignerAuthorization
  and revoke the old one.
evidence_level: source
checks:
- id: src-intent-open
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/PushOracleReceiverV2.sol
  lines:
  - 225
  - 228
  has: external payable override validateAddress(paymentHook) nonReentrant {
  says: 'handleIntentUpdate has no caller gate: any relayer submits signed intents'
  for:
  - what
- id: auth-check
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/PushOracleReceiverV2.sol
  line: 527
  has: if (!authorizedSigners[intent.signer]) {
  says: the intent's named signer must be authorised
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/PushOracleReceiverV2.sol
  line: 536
  has: if (OracleIntentUtils.recoverSigner(hash, intent.signature) != intent.signer) {
  says: the recovered address must equal the named signer
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/PushOracleReceiverV2.sol
  lines:
  - 505
  - 507
  has: emit IntentRejected(hashForEvent, intent.symbol, intent.signer, reason);
  says: a failed intent is rejected and the price is not stored
  for:
  - what
- id: ecrecover
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/libs/OracleIntentUtils.sol
  line: 111
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner is a plain ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 fallback
  for:
  - notes
- id: set-src
  source: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  file: contracts/PushOracleReceiverV2.sol
  lines:
  - 303
  - 307
  has: authorizedSigners[_signer] = _isAuthorized;
  says: the owner sets or clears a signer's authorisation
  for:
  - action
  - justification
- id: owner
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  fn: owner()(address)
  args: []
  is: '0x26c95f6718153717e3df05e19d607eb24e117551'
  says: the owner is 0x26c95f67…7551
  for:
  - action
  - justification
- id: code-owner
  code: '0x26c95f6718153717e3df05e19d607eb24e117551'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: nonce-owner
  nonce: '0x26c95f6718153717e3df05e19d607eb24e117551'
  is: 77
  says: the owner has nonce 77, a live key
  for:
  - justification
- id: set-owner
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  data: '0x741e39ee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x26c95f6718153717e3df05e19d607eb24e117551'
  is: 0x
  says: the owner can authorise a new signer
  for:
  - action
  - justification
- id: set-other
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  data: '0x741e39ee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot
  for:
  - action
- id: auth-6f8b
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x6f8b0911b1c77de54e113e326ed4bac69da5c51c'
  is: 'true'
  says: 0x6f8b0911…c51c is authorised
  for:
  - evidence-2
  - what
- id: auth-391b
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x391b514989a4e5218c821066bb65887147ccd7ec'
  is: 'true'
  says: 0x391b5149…d7ec is authorised
  for:
  - what
- id: code-6f8b
  code: '0x6f8b0911b1c77de54e113e326ed4bac69da5c51c'
  is: empty
  says: 0x6f8b0911…c51c has no code
  for:
  - evidence-2
- id: code-391b
  code: '0x391b514989a4e5218c821066bb65887147ccd7ec'
  is: empty
  says: 0x391b5149…d7ec has no code
  for:
  - what
- id: nonce-6f8b
  nonce: '0x6f8b0911b1c77de54e113e326ed4bac69da5c51c'
  is: 0
  says: the signer sends no transactions; a relayer submits its intents
  for:
  - evidence-2
- id: nonce-391b
  nonce: '0x391b514989a4e5218c821066bb65887147ccd7ec'
  is: 0
  says: the other signer sends no transactions either
  for:
  - notes
- id: intent-log-6f8b
  logs: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  topic: '0x2650c7785ae31a8c40f6045aea9d3b47c04ec29b96698e93579310b65a3622cf'
  topics:
  - null
  - null
  - '0x0000000000000000000000006f8b0911b1c77de54e113e326ed4bac69da5c51c'
  from: 26432001
  to: 26434000
  count: 1
  says: an intent signed by 0x6f8b0911…c51c was stored at block 26,433,464
  for:
  - notes
- id: mailbox-zero
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  fn: trustedMailBox()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no trusted mailbox is set
  for:
  - notes
- id: ism-zero
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  fn: interchainSecurityModule()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no security module is set
  for:
  - notes
- id: handle-closed-owner
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  data: '0x56d5d47500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000074254432f55534400000000000000000000000000000000000000000000000000'
  from: '0x26c95f6718153717e3df05e19d607eb24e117551'
  reverts_with: '0x4b9257bc'
  says: handle with an unsigned payload reverts UnauthorizedMailbox even from the owner
  for:
  - notes
- id: set-mbox-owner
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  data: '0x7c418c5800000000000000000000000026c95f6718153717e3df05e19d607eb24e117551'
  from: '0x26c95f6718153717e3df05e19d607eb24e117551'
  is: 0x
  says: the owner could set itself as trusted mailbox
  for:
  - notes
- id: set-ism-owner
  call: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  data: '0x0e72cc0600000000000000000000000026c95f6718153717e3df05e19d607eb24e117551'
  from: '0x26c95f6718153717e3df05e19d607eb24e117551'
  is: 0x
  says: the owner could set a non-zero security module
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  is: '330046067652604307'
  says: the receiver holds 0.33 ETH
  for:
  - notes
- id: upd-log
  logs: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  topic: '0x2650c7785ae31a8c40f6045aea9d3b47c04ec29b96698e93579310b65a3622cf'
  from: 26390365
  to: 26390365
  min: 1
  says: the receiver emitted IntentBasedUpdateReceived in that block
  for:
  - evidence-2
- id: tx-update
  tx: '0x12905761cfacd27f93f22a9190b13f3e64c02d811705d489138f61716fc564fc'
  to: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  ok: true
  says: a real handleIntentUpdate sent by relayer 0x2ffc12c2…9136 with an intent signed by 0x6f8b0911…c51c succeeded
  for:
  - evidence-2
  - what
- id: log-391b-none
  logs: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  topic: '0x2650c7785ae31a8c40f6045aea9d3b47c04ec29b96698e93579310b65a3622cf'
  topics:
  - null
  - null
  - '0x000000000000000000000000391b514989a4e5218c821066bb65887147ccd7ec'
  from: 26432001
  to: 26434000
  count: 0
  says: no 0x391b-signed update in the same range
  for:
  - notes
- id: log-391b-last
  logs: '0x3583f79886aa6fcbd5d2575b3d27311399d447a6'
  topic: '0x2650c7785ae31a8c40f6045aea9d3b47c04ec29b96698e93579310b65a3622cf'
  topics:
  - null
  - null
  - '0x000000000000000000000000391b514989a4e5218c821066bb65887147ccd7ec'
  from: 26382001
  to: 26384000
  count: 1
  says: '0x391b''s last stored update found, at block 26,383,191 (dossier scan.recovered: last 26,383,191; 0x6f8b
    from 26,390,365)'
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
- who: r-3583f798-4, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''the other authorised key keeps prices fresh'' is not shown and overstates: 0x391b...d7ec
    is authorised and without code, but its last stored update found is at block 26,383,191 and 0x6f8b...c51c has
    signed since; write ''the other authorised key, 0x391b...d7ec, can still sign (last stored update found at block
    26,383,191); prices stay fresh only if DIA signs with it or a new key''.; whose (header): ''whose funds not
    established'' leaves the reader unable to say whose money is involved; the 0 (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PushOracleReceiverV2 (14 addresses): relayed DIA price intents are stored only if plain ecrecover
    matches an authorised signer (no ERC-1271); a migrated key''s intents are rejected (IntentRejected); the other
    authorised key can still sign; the owner''s mailbox route needs two setting changes, so not the automation ruling
    (a removal drafted under it was not backed by the second refuter); the live owner can setSignerAuthorization.
    Fee float owner-withdrawable (whose unset). LOW -> INFORMATIONAL PQ-17, liveness. The second refuter''s what-2
    fix was applied by the reader; its whose suggestion was declined (owner withdraw shows control).'
related: []
---

## What happens

Relayers submit price intents that this oracle receiver stores only if their ECDSA signature recovers to a signer the owner authorises. A key whose account takes real code has its intents rejected; the other authorised key (last update found at block 26,383,191) can still sign; delegations work.

## Evidence

- [_validateIntentStatus](https://etherscan.io/address/0x3583f79886aa6fcbd5d2575b3d27311399d447a6#code) needs an authorised signer and an ECDSA recovery equal to it.
- [A real update](https://etherscan.io/tx/0x12905761cfacd27f93f22a9190b13f3e64c02d811705d489138f61716fc564fc), sent by a relayer, was signed by 0x6f8b0911…c51c, an authorised signer with no code.

## Reviewer notes

### Mechanism

handleIntentUpdate and handleBatchIntentUpdates have no caller gate (lines 225-228); relayers such as 0x2ffc12c2…9136 send them. _processIntent calls _validateIntentStatus: the intent's named signer must be in authorizedSigners (line 527) and OracleIntentUtils.recoverSigner, a plain ecrecover of the EIP-712 hash (OracleIntentUtils line 111), must equal it (line 536). A failed check emits IntentRejected and stores nothing (lines 505-507). Under EIP-8151 a signer with real code recovers nothing, so its intents are rejected. setSignerAuthorization (lines 303-308) is onlyOwner; the owner 0x26c95f67…7551 has no code and nonce 77. Two authorised signers recovered in the two-week window, 0x6f8b0911…c51c (last stored update at block 26,433,464) and 0x391b5149…d7ec; both have no code and nonce 0. handle() is closed at the block: trustedMailBox and interchainSecurityModule are zero and it reverts UnauthorizedMailbox even from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: An ERC-1271 route: recoverSigner is a plain ecrecover (OracleIntentUtils line 111) and the code holds no 0x1626ba7e.
- Ruled out: A direct path for the same update: handle() reverts for every caller at the block; the owner could reach its unsigned branch only after two setting changes (setTrustedMailBox to itself and setInterchainSecurityModule to a non-zero address), a reconfiguration like rotating the signer.
- Ruled out: A dead owner: the owner has no code and nonce 77; setSignerAuthorization succeeds from it and reverts from another address.
- Ruled out: A fault under EIP-8151 alone: ecrecover gets no fixed gas amount and both authorised signers have no code.
- Ruled out: Whose money: the receiver holds 0.33 ETH that pays the protocol fee per update; the owner's retrieveLostTokens moves it, which shows control, not ownership, so whose is left empty.
- Ruled out: Copies: the code runs at 14 addresses, each with its own owner and signers; this card covers this address only.
- Ruled out: The old LOW rating: the signer holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
