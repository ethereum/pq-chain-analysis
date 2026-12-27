---
id: walletsimple-187c0e0a-walletsimple-ecdsa-signers
format: 2
title: BitGo WalletSimple funds open to a quantum attacker with two signer keys
status: confirmed
severity: HIGH
justification: Fixed ECDSA signers; two signers must move funds to a post-quantum wallet BitGo provides.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x187c0e0aa33282096b39a33457939f1dc3ea8e0f'
  name:
  project: bitgo
  code: bytecode
  code_url: https://etherscan.io/address/0x187c0e0aa33282096b39a33457939f1dc3ea8e0f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 19172003
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-loss
action: Move the funds to a post-quantum-capable wallet, co-signed by two signers, once BitGo provides one.
evidence_level: bytecode
checks:
- id: c1
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: Co-signer is recovered with ecrecover.
  for:
  - evidence-1
  - justification
  - what
- id: s-only
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (!isSigner(msg.sender)) {
  line: 86
  says: Sender must be a signer.
  for:
  - what
- id: s-verify
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (!isSigner(otherSigner)) {
  line: 220
  says: Recovered co-signer must be a signer.
  for:
  - evidence-2
  - what
- id: s-call
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: if (!(toAddress.call.value(value)(data))) {
  line: 135
  says: Wallet executes the arbitrary call/transfer.
  for:
  - what
- id: s-ctor
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: signers = allowedSigners;
  line: 64
  says: Signers set in the constructor.
  for:
  - evidence-3
  - justification
- id: s-fixed
  source: "0xa43a5fa43f1c4fe1211508494ec85b6c72202a00"
  file: WalletSimple.sol
  has: Signers CANNOT be changed once they are set
  line: 55
  says: Signers are immutable.
  for:
  - action
  - evidence-3
  - justification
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
  data: "0x000000000000000000000000187c0e0aa33282096b39a33457939f1dc3ea8e0f"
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
  claims: "177c8ef827c58e936d409f01df7397214f5ab1d43e273354a5fb05b7326e72eb"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the runtime code is identical to the verified WalletSimple twin."
  claims: "3bf4d1d1ba6a39f6b2d1ccb0a6307806f84798c5c157869f94dc4a7d478440d4"
related: []
---

## What happens

This 2-of-3 multisig sends ETH and tokens when a signer submits the transaction and a second signer's ECDSA signature recovers via ecrecover. A quantum attacker who derives two signer keys can sign and submit a transfer of everything; signers cannot be changed.

## Evidence

- [recoverAddressFromSignature](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) returns the ecrecover result as the co-signer.
- [verifyMultiSig](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) reverts unless the recovered address is a signer.
- [constructor](https://etherscan.io/address/0xa43a5fa43f1c4fe1211508494ec85b6c72202a00#code) sets the signers once; the source states they cannot be changed.

## Reviewer notes

### Mechanism

sendMultiSig (line 121) and sendMultiSigToken (line 153) carry onlySigner (line 86: msg.sender must be in signers). Both call verifyMultiSig (line 196), which gets otherSigner from recoverAddressFromSignature (line 204), i.e. ecrecover (line 265), requires isSigner(otherSigner) (line 220) and otherSigner != msg.sender (line 224). sendMultiSig then does toAddress.call.value(value)(data) (line 135). Signers are set in the constructor (line 64) with no setter; comment line 55 says they cannot be changed. activateSafeMode (line 235) only limits destinations to signers, which an attacker holding a signer key is.

### Checks

- Etherscan shows source for 0x187c0e0aa33282096b39a33457939f1dc3ea8e0f only as a Similar Match of 0xa43a5fa43f1c4fe1211508494ec85b6c72202a00 (WalletSimple), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable; no admin.
- Ruled out: Safe mode does not stop an attacker holding a signer key.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that sends the wallet's value to the signed recipient (task #2225).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
