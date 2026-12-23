---
id: walletsimple-bcdb686c-wallets-fixed-signers
format: 2
title: BitGo WalletSimple locks once all 3 signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; each spend needs one ECDSA co-signer, so it locks once
  all three do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code
  copies: 6
  family: 8b9aa9fc459401c3b863431efd6bfa0d
  upgradeable: 'no'
value:
  usd: 243
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a new wallet before the last signer still on a plain key moves its account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: the co-signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cosign
  source: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  file: WalletSimple.sol
  lines:
  - 219
  - 227
  has: if (otherSigner == msg.sender) {
  says: the recovered co-signer must be a signer other than the caller
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  file: WalletSimple.sol
  lines:
  - 121
  - 128
  has: public onlySigner {
  says: sendMultiSig is called by a signer
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  file: WalletSimple.sol
  lines:
  - 59
  - 65
  has: signers = allowedSigners;
  says: signers are set only in the constructor, exactly three
  for:
  - action
  - evidence-1
  - justification
  - what
- id: len
  call: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  fn: signers(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there is no fourth signer
  for:
  - justification
  - what
- id: safe
  call: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  fn: safeMode()(bool)
  is: 'false'
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  is: '134507508907850000'
  says: the wallet holds this ETH at the block
  for:
  - action
  - what
  - whose
- id: own0
  call: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0x26a688a18cfd7a108be38f63d2b311c3c4bf2894'
  says: signer 0 is 0x26a688a18cfd7a108be38f63d2b311c3c4bf2894
  for:
  - justification
  - what
  - whose
- id: own1
  call: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf'
  says: signer 1 is 0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf
  for:
  - justification
  - what
  - whose
- id: own2
  call: '0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f'
  fn: signers(uint256)(address)
  args:
  - '2'
  is: '0x3be87ae1ad0631c782ca95a4b377548c70fa5611'
  says: signer 2 is 0x3be87ae1ad0631c782ca95a4b377548c70fa5611
  for:
  - justification
  - what
  - whose
- id: code0
  code: '0x26a688a18cfd7a108be38f63d2b311c3c4bf2894'
  is: empty
  says: owner 0x26a688a18cfd7a108be38f63d2b311c3c4bf2894 has no code at the block
  for:
  - what
- id: code1
  code: '0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf'
  is: empty
  says: owner 0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf has no code at the block
  for:
  - what
- id: code2
  code: '0x3be87ae1ad0631c782ca95a4b377548c70fa5611'
  is: empty
  says: owner 0x3be87ae1ad0631c782ca95a4b377548c70fa5611 has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB12b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WalletSimple (0.1345 ETH): a signer calls and a distinct co-signer''s ECDSA signature is recovered;
    signers fixed. Re-rated HIGH to INFORMATIONAL, PQ-17 (the BitGo-family ruling): locks only once all three signers
    have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed signers lose; one signer sends sendMultiSig/sendMultiSigToken itself (onlySigner, WalletSimple.sol:128; a caller check, no recovery), and the second signer's wallet vouches for its signature in that transaction (recovery :265, must differ from the caller :224); ETH leaves by call.value with all gas to a signed destination (:135)."
related: []
---

## What happens

A spend needs one of three fixed signers to call and another to sign with ECDSA; all three have no code today. A signer with real code can still call. Once all three accounts take real code, nobody can co-sign and the 0.1345 ETH locks.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code) needs a signer as caller and a different signer recovered by ecrecover; signers are set only at creation.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken are onlySigner; verifyMultiSig recovers the other signer with ecrecover (line 265), requires it to be a signer and not msg.sender. Signers are written only in the constructor (exactly three). The caller can have real code; the co-signer cannot. So while one signer keeps a plain key it can co-sign for a caller with real code; funds lock only when all three have real code. Safe mode is off and only restricts destinations.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a spend by direct calls alone: every spend recovers one signature, so this is not a lost shortcut.
- Ruled out: flushForwarderTokens: moves forwarder tokens into this wallet, not out.
- Ruled out: a function to replace signers: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
