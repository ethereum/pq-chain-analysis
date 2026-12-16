---
id: dopsmartwallet-10006349-rotate-signer-before-migrating
format: 2
title: DOP deposits stop being approved if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x100063491afd897b58828b3d4fe738ab979e13df'
  name: DOPSmartWallet
  project: dop
  code: verified
  code_url: https://etherscan.io/address/0x591334078a5a67f1136fedbc0bd3bc9c19003517#code
  proxy_of: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8593da65d55ccdb9367377231925d0688efb5007'
value:
  usd: 223
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPLogic.sol
  line: 745
  has: if (signer != hash.recover(signature)) {
  says: the ECDSA recovery of the signature must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPLogic.sol
  lines:
  - 255
  - 259
  has: _validateSignature(signature, index, true);
  says: encryptApproved validates the signer's signature before encrypting the held deposit
  for:
  - evidence-1
  - what
- id: expired
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPLogic.sol
  lines:
  - 278
  - 286
  has: if (block.timestamp < deadline) {
  says: encryptExpired returns a held deposit once its deadline has passed, without a signature
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPLogic.sol
  line: 248
  has: function changeSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x100063491afd897b58828b3d4fe738ab979e13df'
  fn: owner()(address)
  is: '0x2aa82a0eec78184b6089643fef2f11c2595f46e5'
  says: the owner that can call changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x2aa82a0eec78184b6089643fef2f11c2595f46e5'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: signer
  call: '0x100063491afd897b58828b3d4fe738ab979e13df'
  fn: signer()(address)
  is: '0xd50667748f34edd56d74b041c0f89bf9aa7d45cf'
  says: the signer is set at the block
  for:
  - evidence-1
- id: signercode
  code: '0xd50667748f34edd56d74b041c0f89bf9aa7d45cf'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
- id: unshield
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPLogic.sol
  line: 719
  has: token.safeTransfer(recipient, base);
  says: the pool's tokens are paid out to note holders, so they are users' funds
  for:
  - whose
- id: team
  source: '0x591334078a5a67f1136fedbc0bd3bc9c19003517'
  file: contracts/logic/DOPSmartWallet.sol
  line: 25
  has: /// @author DOP Team
  says: the verified source names the DOP team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-10006349, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DOP wallet proxy: a held deposit enters the pool only with the stored signer''s ECDSA approval
    (encryptApproved, DOPLogic.sol:745); no ERC-1271 path. The owner, a live 2-of-3 Safe, replaces the signer with
    changeSigner, so it breaks only if the signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was
    LOW), impact liveness since encryptExpired returns held deposits after the holding period without a signature.
    The pool''s Groth16 issue is its own card. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (DOPLogic.sol:745) compares an ECDSA recovery to signer; changeSigner (248, onlyOwner, 2-of-3 Safe) and encryptExpired (278-286) hold; node matches notes"
  claims: "7c9471193fee9ea54200e060ccb1e1e46046623ca2a551b99e55e240c591ab36"
related: []
---

## What happens

DOP's private wallet adds a held deposit to its shielded pool only when a stored signer approves it with an ECDSA signature. If the signer's account moves to real code, approvals stop. Depositors still get tokens back after the deadline, and the owner can replace the signer.

## Evidence

- [encryptApproved](https://etherscan.io/address/0x591334078a5a67f1136fedbc0bd3bc9c19003517#code) finalizes a deposit only if the ECDSA recovery of the signature equals the stored signer.
- [changeSigner](https://etherscan.io/address/0x591334078a5a67f1136fedbc0bd3bc9c19003517#code) lets the owner, a 2-of-3 Safe, replace the signer; encryptExpired returns a deposit after its deadline.

## Reviewer notes

### Mechanism

initEncrypt moves a depositor's tokens into a new vault and records a holding with a deadline. encryptApproved (DOPLogic.sol 255-262) checks the caller is the holder (line 548), then _validateSignature (742-748) recovers an ECDSA signature over (sender, index, approved) and requires it to equal the stored signer (line 745); only then are the tokens moved into the pool and the commitment inserted. encryptRejected needs the same signature. encryptExpired (278-288) returns the vault's tokens to the holder once the deadline has passed, with no signature. changeSigner (248-250, onlyOwner) replaces the signer. At block 26,438,999 the signer is 0xd506...45cf, an account with no code and nonce 0 (it signs off chain); the owner is a Safe with threshold 2 of 3 owners. lastEventBlock is 23,860,270; totalHoldings is 208, and holding 200 is still pending with a past deadline. The proxy is upgradeable by its ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature uses ECDSA recover only (line 745), no isValidSignature call in the source.
- Ruled out: a key that is unset or already a contract: signer() is 0xd50667748f34edd56d74b041c0f89bf9aa7d45cf with empty code at the block.
- Ruled out: funds locked by the change: encryptExpired returns held deposits to the holder without a signature after the deadline (lines 278-288).
- Ruled out: the Groth16 BN254 verifier of the same pool is a separate finding (dopsmartwallet-10006349-shielded-pool-groth16).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
