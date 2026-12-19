---
id: tradereactor-5760b0af-entry-by-own-signature-only
format: 2
title: Order owners need ECDSA keys to place orders; accounts with real code cannot
status: confirmed
severity: INFORMATIONAL
justification: An owner whose account takes real code can no longer sign an order this contract accepts.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5760b0aff34657795489d6053b80d68510ad6465'
  name: TradeReactor
  code: verified
  code_url: https://etherscan.io/address/0x5760b0aff34657795489d6053b80d68510ad6465#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/TradeReactor.sol
  line: 15
  has: contract TradeReactor is
  says: the contract's name
  for:
  - name
- id: signal
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/TradeReactor.sol
  line: 48
  has: function signalIntent(Intent calldata intent, bytes calldata signature) external
  says: signalIntent takes an intent and a signature
  for:
  - what
- id: verifies
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/TradeReactor.sol
  line: 49
  has: verify(intent, signature);
  says: signalIntent verifies the signature first
  for:
  - what
- id: vfn
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/TradeReactor.sol
  lines:
  - 161
  - 163
  has: verifyIntentSignature(intent, signature);
  says: verify checks the intent signature
  for:
  - what
- id: rec
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/IntentVerifier.sol
  lines:
  - 38
  - 50
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the whole verifyIntentSignature recovers with ecrecover and compares the result to the intent owner; it
    has no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5760b0aff34657795489d6053b80d68510ad6465'
  file: project/contracts/market/IntentVerifier.sol
  line: 49
  has: if (recoveredAddress != intent.owner) revert InvalidSigner();
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: okcall
  call: '0x5760b0aff34657795489d6053b80d68510ad6465'
  data: '0x4c49a8c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000c1cf58799feafa4164e15add6efe220a4b7e527a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419c0739d6cdc4539c0fd0fa59464c219911faa694f0363e42a6a988d5d8dd5cd2273fd5dcb0f78bd14042870f2c6b14c3a2b5612b756553904d13a587f2aa30b91b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: signalIntent with a valid signature of the owner (a throwaway key) succeeds
  for:
  - notes
- id: badcall
  call: '0x5760b0aff34657795489d6053b80d68510ad6465'
  data: '0x4c49a8c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000c1cf58799feafa4164e15add6efe220a4b7e527a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195a1fe5ba0da312b2360a13eb479c96a8812e6ea93cb4356601a0e855f8331db73f33695c5b525146778f42e6129641348659e5d1ebaa872f0ed81c51b4c5e6b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc1cf58799feafa4164e15add6efe220a4b7e527a'
  reverts_with: '0x815e1d64'
  says: called by the owner itself with another key's signature, signalIntent reverts with InvalidSigner
  for:
  - what
- id: stubcall
  call: '0x5760b0aff34657795489d6053b80d68510ad6465'
  data: '0x4c49a8c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000c1cf58799feafa4164e15add6efe220a4b7e527a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195a1fe5ba0da312b2360a13eb479c96a8812e6ea93cb4356601a0e855f8331db73f33695c5b525146778f42e6129641348659e5d1ebaa872f0ed81c51b4c5e6b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc1cf58799feafa4164e15add6efe220a4b7e527a'
  override:
    '0xc1cf58799feafa4164e15add6efe220a4b7e527a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x815e1d64'
  says: 'same call, with the owner address given code that answers the ERC-1271 magic value: still reverts with
    InvalidSigner'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x5760b0af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only: ''order'' is not a name in the code (it says intent); not wrong'
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: An owner whose account takes real code can no longer sign an order this
    contract accepts.; the refuter was agree, with these remarks the reader accepted as wording or stated limits:
    wording only: ''order'' is not a name in the code (it says intent); not wrong.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyIntentSignature (IntentVerifier.sol:38-50) uses ecrecover and reverts unless it equals intent.owner; signalIntent calls it; badcall/stubcall revert InvalidSigner with and without ERC-1271 code."
  claims: "92554069a959a00b1a5beb861ab219a114adc16674ed407829266153455a83cf"
related: []
---

## What happens

signalIntent accepts an order only with a signature that recovers to the order's owner. The recovery uses ecrecover. A call from the owner with another key's signature reverts, even if the owner address holds code that answers ERC-1271. An account that takes real code can no longer sign this way.

## Evidence

- [verifyIntentSignature](https://etherscan.io/address/0x5760b0aff34657795489d6053b80d68510ad6465#code) recovers with ecrecover and reverts unless the result is the order's owner.

## Reviewer notes

### Mechanism

rec: verifyIntentSignature recovers with ecrecover; cmp: it must equal the intent owner. signal, verifies, vfn: signalIntent calls verify, which calls it. badcall and stubcall differ only in code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: rec covers the whole function and stubcall shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
