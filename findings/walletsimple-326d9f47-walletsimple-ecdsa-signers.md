---
id: walletsimple-326d9f47-walletsimple-ecdsa-signers
format: 2
title: Quantum attacker with two ECDSA signer keys can drain BitGo wallet
status: confirmed
severity: HIGH
justification: Two ECDSA signer keys move all funds; signers are fixed, so owners must move funds to a new BitGo
  wallet.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x326d9f47ba49bbaac279172634827483af70a601'
  name:
  project: bitgo
  code: bytecode
  code_url: https://etherscan.io/address/0x326d9f47ba49bbaac279172634827483af70a601#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 20664449
  whose: users
  basis: held
activity:
  txs_90d: 123
impact: funds-loss
action: Provide a post-quantum-capable wallet and have the signers co-sign moving the funds into it.
evidence_level: bytecode
checks:
- id: c1
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: co-signer address is recovered with ECDSA ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: s-onlysigner
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: ) public onlySigner {
  line: 128
  says: sendMultiSig is callable only by a signer
  for:
  - evidence-1
  - justification
  - what
- id: s-issigner
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (!isSigner(otherSigner)) {
  line: 220
  says: recovered co-signer must be a wallet signer
  for:
  - evidence-2
  - justification
  - what
- id: s-notself
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (otherSigner == msg.sender) {
  line: 224
  says: co-signer must differ from the sender
  for:
  - evidence-2
- id: s-ctor
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: signers = allowedSigners;
  line: 64
  says: signers set in the constructor
  for:
  - evidence-3
  - what
- id: s-fixed
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: Signers CANNOT be changed once they are set
  line: 55
  says: signer set is immutable
  for:
  - action
  - evidence-3
  - justification
  - what
- id: s-call
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (!(toAddress.call.value(value)(data))) {
  line: 135
  says: wallet sends value to the chosen address
  for:
  - what
- id: whose
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  line: 135
  has: 'if (!(toAddress.call.value(value)(data))) {'
  says: the wallet sends its held value only to the address its signers approve, so its funds are the owners'
  for:
  - whose
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000326d9f47ba49bbaac279172634827483af70a601"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x3980451255e493e58008161f3645447b7f50756ea57a9af29b3dae54da936f0d"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000a43a5fa43f1c4fe1211508494ec85b6c72202a00"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x3980451255e493e58008161f3645447b7f50756ea57a9af29b3dae54da936f0d"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what, whose]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
- study: eip-8151-impact
  who: Claude (source read, one real transaction replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the wallet sends its held value only to the address its signers approve, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e9827a78b179557151a2e8cc90d35e517931b90c01112eec14908c795a001fc3"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the runtime code is identical to the verified WalletSimple twin."
  claims: "d7a550a30bb04370055d664a613e70aacce060cdb90858884aede2b40cec58e8"
related: []
---

## What happens

This 2-of-3 wallet sends ETH and tokens when a signer submits the transaction and a second signer's signature, checked with ecrecover, matches. Signers are set at deployment and cannot change, so a quantum attacker who recovers two signer keys can send all funds to itself.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) is restricted to signers and the co-signer comes from ecrecover over the operation hash.
- [verifyMultiSig](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) accepts the recovered address if it is a signer other than the sender.
- [The constructor](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) fixes three signers; the code states signers cannot be changed.

## Reviewer notes

### Mechanism

sendMultiSig (line 121) and sendMultiSigToken (line 153) carry onlySigner (msg.sender must be in signers, lines 85-90) and call verifyMultiSig (line 196), which sets otherSigner = recoverAddressFromSignature(operationHash, signature) (line 204), which returns ecrecover(operationHash, v, r, s) (line 265). It requires isSigner(otherSigner) (line 220) and otherSigner != msg.sender (line 224), then the wallet does toAddress.call.value(value)(data) (line 135) or an ERC-20 transfer (line 167). Signers are written only in the constructor (line 64, exactly 3); no function changes them. activateSafeMode (line 235) only limits destinations to signer addresses, which an attacker holding a signer key controls.

### Checks

- Etherscan shows source for 0x326d9f47ba49bbaac279172634827483af70a601 only as a Similar Match of 0xa43a5fa43f1c4fe1211508494ec85b6c72202a00 (WalletSimple), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: No upgrade path or admin.
- Ruled out: Safe mode does not protect against a stolen signer key.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that sends the wallet's value to the signed recipient (task #2225).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
