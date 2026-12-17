---
id: dzapzapcore-bdb49d88-rotate-signer-before-migrating
format: 2
title: DZap zaps stop if the verifier key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Zaps stop when the verifier key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  name: DZapZapCore
  project: dzap
  code: verified
  code_url: https://etherscan.io/address/0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a#code
  copies: 1
  admin: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier key with setVerifier before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapVerification.sol
  line: 21
  has: require(ECDSA.recover(digest, _signature) == _verifier, UnauthorizedSigner());
  says: each signature is recovered with ECDSA and must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapVerification.sol
  line: 45
  has: _verifySignature(zapVerifier, msgHash, _signature);
  says: the expected signer of a zap is the stored zapVerifier
  for:
  - evidence-1
  - justification
  - what
- id: zap-call
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 81
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, msg.sender, _deadline, _zapVerificationSignature);
  says: zap checks the verifier's signature
  for:
  - what
- id: batch-call
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 113
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, msg.sender, _deadline, _zapVerificationSignature);
  says: zapWithBatchDeposit checks the verifier's signature
  for:
  - what
- id: exec-call
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 148
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, _user, _zapDeadline, _zapVerificationSignature);
  says: executeZap checks the verifier's signature
  for:
  - what
- id: witness-call
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 197
  has: _handleZapVerification(_transactionId, zapDataHash, feeDataHash, _user, _zapDeadline, _zapVerificationSignature);
  says: executeZapWithWitness checks the verifier's signature
  for:
  - what
- id: set-fn
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapAdmin.sol
  line: 29
  has: function setVerifier(address _verifier) external onlyOwner {
  says: only the owner can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapAdmin.sol
  line: 31
  has: zapVerifier = _verifier;
  says: setVerifier replaces the stored verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  fn: zapVerifier()(address)
  is: '0x92e5d0beef9793c49051481630db2392fed55c89'
  says: the stored verifier key at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: verifiercode
  code: '0x92e5d0beef9793c49051481630db2392fed55c89'
  is: empty
  says: the verifier account has no code at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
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
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  is: 177
  says: the owner has sent 177 transactions
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature-check selector
  for:
  - notes
- id: team
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 32
  has: 'Author: DZap <https://dzap.io>'
  says: the verified source names DZap as its author
  for:
  - project
- id: deposit
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapZapCore.sol
  line: 83
  has: LibAsset.depositBatch(permit2, msg.sender, _inputTokens);
  says: a zap moves the caller's own tokens
  for:
  - notes
- id: gasless-user
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: contracts/zap/DZapVerification.sol
  line: 93
  has: _verifySignature(_user, msgHash, _userIntentSignature);
  says: the gasless path also checks the user's own ECDSA intent signature
  for:
  - notes
- id: ecdsa-recover
  source: '0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover builtin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bdb49d88, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): DZapZapCore requires every zap to carry an
    ECDSA signature recovering to its stored verifier key, checked with ecrecover; no ERC-1271 path. If the verifier
    account takes real code, zaps revert until the owner calls setVerifier; an EIP-7702 delegation keeps working.
    The verifier 0x92e5...5c89 and owner 0x4567...bc72 match the confirmed DZapZapCore card at 0xce2541ce, but this
    is a separate deployment (different code hash) with no proxies or copies; 0 transactions in 90 days, not paused,
    owner live (177 transactions). The gasless paths also check the user''s own ECDSA intent signature, a separate
    notice noted in ruled_out. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show all zap entry points verify ECDSA signature against stored verifier; owner live can setVerifier; no ERC-1271; not paused."
  claims: "c3e7e55d76ed5da70a2c97368642059857f2aab5bcd7be7436da3bce1d564183"
related: []
---

## What happens

DZap's zap contract needs an ECDSA signature from one verifier key kept in storage on every zap; it is not paused. If that key's account takes real code, its signature stops recovering and zaps revert until the owner calls setVerifier to replace it; an EIP-7702 delegation keeps working.

## Evidence

- [The verification code](https://etherscan.io/address/0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a#code) recovers each zap signature with ECDSA and requires it to equal the stored verifier key.
- [setVerifier](https://etherscan.io/address/0xbdb49d8852e91c262dcd9ee6ace91828c0b2583a#code) lets the [owner](https://etherscan.io/address/0x45679cdf728abdcdfce0f03a8f1d22ba49babc72) replace the key.
- The [stored verifier](https://etherscan.io/address/0x92e5d0beef9793c49051481630db2392fed55c89) is an ordinary account with no code at the block, and the contract is not paused.

## Reviewer notes

### Mechanism

_verifySignature (DZapVerification.sol line 21) requires ECDSA.recover(digest, signature) to equal the expected signer. _handleZapVerification passes the stored zapVerifier (line 45) and is called by all four entry points: zap and zapWithBatchDeposit with msg.sender, executeZap and executeZapWithWitness with _user (DZapZapCore.sol lines 81, 113, 148, 197). setVerifier (DZapAdmin.sol lines 29-33) is onlyOwner and replaces zapVerifier. At the block zapVerifier is 0x92e5d0beef9793c49051481630db2392fed55c89, an account with no code and nonce 0; the owner is 0x45679cdf728abdcdfce0f03a8f1d22ba49babc72, an account with no code and 177 transactions; the contract is not paused. ECDSA.recover uses Solidity's ecrecover builtin (ECDSA.sol line 148), which forwards all gas, and there is no ERC-1271 branch. Under EIP-8151 a recovery of an account holding real code returns nothing, so every zap reverts until the owner rotates the key; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a verifier with code: _verifySignature compares only the ECDSA recovery (DZapVerification.sol line 21), and the runtime code has no isValidSignature selector (0x1626ba7e absent).
- Ruled out: A fixed-gas recovery: the path calls OpenZeppelin ECDSA.recover, which uses Solidity's ecrecover builtin (ECDSA.sol line 148) and forwards all gas.
- Ruled out: A signature another party already acted on and this contract re-checks later: each zap verifies the verifier signature in the same call that uses it; no signature is stored.
- Ruled out: An unreachable owner: the owner is an account without code with 177 sent transactions, so setVerifier is callable.
- Ruled out: A closed path: the contract is not paused at the block, and the owner is a live account that can call setVerifier.
- Ruled out: The gasless paths executeZap and executeZapWithWitness also check the user's own ECDSA intent signature (DZapVerification.sol line 93); a user whose account takes real code loses that path but can still call zap directly. That is a separate notice on the user's signed shortcut, not this card.
- Ruled out: Activity: the row records 0 transactions in the 90 days to the block; nothing closes the path and the owner is live, so the finding stands.
- Ruled out: Copies: the dossier lists no other address running this code; this address is a standalone deployment, not a proxy implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
