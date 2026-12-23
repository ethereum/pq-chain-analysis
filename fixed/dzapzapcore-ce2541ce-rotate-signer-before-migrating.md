---
id: dzapzapcore-ce2541ce-rotate-signer-before-migrating
format: 2
title: DZap zaps stop if the verifier key moves to real code before it is rotated
status: confirmed
severity: INFORMATIONAL
justification: Zaps stop when the verifier key's account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  name: DZapZapCore
  project: dzap
  code: verified
  code_url: https://etherscan.io/address/0xce2541ce645a1b232ff2fead53dcd9f369e86ba4#code
  copies: 1
  admin: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the verifier key with setVerifier before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapVerification.sol
  line: 21
  has: require(ECDSA.recover(digest, _signature) == _verifier, UnauthorizedSigner());
  says: the signature is recovered with ECDSA and must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapVerification.sol
  line: 45
  has: _verifySignature(zapVerifier, msgHash, _signature);
  says: the expected signer of a zap is the stored zapVerifier
  for:
  - evidence-1
  - justification
  - what
- id: zap
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapZapCore.sol
  line: 81
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, msg.sender, _deadline, _zapVerificationSignature);
  says: zap asks for the verifier's signature
  for:
  - what
- id: gasless
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapZapCore.sol
  line: 148
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, _user, _zapDeadline, _zapVerificationSignature);
  says: executeZap asks for the verifier's signature too
  for:
  - what
- id: set
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapAdmin.sol
  lines:
  - 29
  - 33
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapZapCore.sol
  line: 83
  has: LibAsset.depositBatch(permit2, msg.sender, _inputTokens);
  says: a zap moves the caller's own tokens
  for:
  - notes
- id: verifier
  call: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  fn: zapVerifier()(address)
  is: '0x92e5d0beef9793c49051481630db2392fed55c89'
  says: the stored verifier key
  for:
  - what
- id: verifiercode
  code: '0x92e5d0beef9793c49051481630db2392fed55c89'
  is: empty
  says: the verifier key is an account without code
  for:
  - what
- id: owner
  call: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  fn: owner()(address)
  is: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  says: the owner who can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  is: empty
  says: the owner is an account without code, so it can sign
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: team
  source: '0xce2541ce645a1b232ff2fead53dcd9f369e86ba4'
  file: contracts/zap/DZapZapCore.sol
  line: 32
  has: 'Author: DZap <https://dzap.io>'
  says: the source names DZap as its author
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce2541ce, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DZap zaps stop if the verifier key moves to real code before it is rotated. DZap''s zap contract
    needs an ECDSA signature from one stored verifier key, an ordinary account today, on every zap; it is not paused.
    If that key''s account takes real code, zaps fail until the owner calls setVerifier; an EIP-7702 delegation
    keeps working. Replace the verifier key with setVerifier before its account takes real code. INFORMATIONAL PQ-17
    (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows
    whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 32 of contracts/zap/DZapZapCore.sol in the verified source reads \"Author: DZap <https://dzap.io>\"."
  claims: "4ea665c97e9cac31a762369c552baa8ef05924e787283e02a0a9f23a2d8c0a47"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dzap: DZapZapCore.sol:32 reads \"Author: DZap <https://dzap.io>\"; all 12 checks and the header facts hold on the node"
  claims: "2047ea0860f50a308999dac22d66df6fb1b37330ca3c93c4a8c840c7a3ecdc1a"
related: []
---

## What happens

DZap's zap contract needs an ECDSA signature from one stored verifier key, an ordinary account today, on every zap; it is not paused. If that key's account takes real code, zaps fail until the owner calls setVerifier; an EIP-7702 delegation keeps working.

## Evidence

- [The verification code](https://etherscan.io/address/0xce2541ce645a1b232ff2fead53dcd9f369e86ba4#code) recovers the signature with ECDSA and compares it with the stored verifier.
- [setVerifier](https://etherscan.io/address/0xce2541ce645a1b232ff2fead53dcd9f369e86ba4#code) lets the [owner](https://etherscan.io/address/0x45679cdf728abdcdfce0f03a8f1d22ba49babc72), an ordinary account, replace the key.

## Reviewer notes

### Mechanism

_verifySignature (DZapVerification.sol line 21) requires ECDSA.recover(digest, signature) to equal the expected signer. _handleZapVerification passes the stored zapVerifier (line 45) and is called by zap and zapWithBatchDeposit (msg.sender) and executeZap and executeZapWithWitness (_user), so every zap path needs the verifier's signature. setVerifier (DZapAdmin.sol lines 29-33) is onlyOwner and replaces zapVerifier. At the block the verifier 0x92e5...c55 and the owner 0x4567...bc72 are accounts without code; the contract holds nothing and is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: _verifySignature only compares the ECDSA recovery (DZapVerification.sol line 21).
- Ruled out: the owner is unreachable: the owner is an account with 177 sent transactions, so setVerifier is callable.
- Ruled out: the gasless paths executeZap and executeZapWithWitness also need the user's own ECDSA intent signature (line 93 of DZapVerification.sol for executeZap); a user whose account takes real code loses those paths but can call zap directly. That is a separate notice on the signed shortcut, not this card.
- Ruled out: the recovery in the verifier path is not a fixed-gas call: it is OpenZeppelin ECDSA.recover.
- Team: line 32 of contracts/zap/DZapZapCore.sol in the verified source reads "Author: DZap <https://dzap.io>".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
