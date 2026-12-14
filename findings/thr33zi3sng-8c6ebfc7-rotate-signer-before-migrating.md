---
id: thr33zi3sng-8c6ebfc7-rotate-signer-before-migrating
format: 2
title: Contract signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signing works only while the signer's account has no real code; the admin can set a different signer
  until it signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  name: Thr33zi3sNG
  code: verified
  code_url: https://etherscan.io/address/0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde974b411f9f533aab0aacb08ffcfcf3bbbfba7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signer with setSigner before the signer's account takes real code, if the contract has not yet
  been signed.
evidence_level: source
checks:
- id: name
  source: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  file: contracts/token/Thr33zi3zNG.sol
  line: 10
  has: contract Thr33zi3sNG is
  says: the contract is named Thr33zi3sNG
  for:
  - name
- id: sign
  source: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  file: contracts/utils/Signable.sol
  lines:
  - 41
  - 43
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(expectedSaltedHash), signature_) == expectedSigner
  says: sign requires the caller and the recovered address to equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  file: contracts/libraries/ECDSA.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - justification
  - what
- id: setter
  source: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  file: contracts/utils/Signable.sol
  lines:
  - 22
  - 29
  has: function setSigner(address signer_, bytes32 saltedHash_) external {
  says: setSigner stores a new signer while the contract is unsigned
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  file: contracts/utils/NiftyPermissions.sol
  lines:
  - 57
  - 62
  has: require(_msgSender() == currentAdmin, ERROR_INVALID_MSG_SENDER);
  says: with an admin set, only the admin passes the sender guard
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  fn: admin()(address)
  is: '0xde974b411f9f533aab0aacb08ffcfcf3bbbfba7e'
  says: the admin at the block
  for:
  - action
  - what
- id: adminnonce
  nonce: '0xde974b411f9f533aab0aacb08ffcfcf3bbbfba7e'
  min: 1
  says: the admin account has sent transactions
  for:
  - action
- id: state
  call: '0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2'
  fn: signatureStatus()(bool,bool,address,bytes32)
  is:
  - false
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: not salted, not verified, no signer, no salted hash
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8c6ebfc7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a once-only signed call trusts one stored signer recovered with ECDSA only
    (no ERC-1271 branch); no signer is set and nothing was signed, so the path is dormant, and only the admin can
    set one; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sign (Signable.sol:41-43) needs caller and ECDSA.recover to equal the signer; setSigner (22-29) is admin-guarded while unverified; signatureStatus read shows nothing set (dormant)."
  claims: "662c302fedf344391cd771f7b09dac1f4a26bf10e8eda6afe473a04e292048ca"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: sign requires the caller and the ECDSA-recovered address to equal the stored signer (Signable.sol 41-43, ECDSA.sol 173), setSigner is admin-guarded and refused once the contract is signed (require(!signatureStatus.isVerified) read in the source), and signatureStatus at the block shows no signer and nothing signed, so the path is dormant and the admin (nonce 240) can still set a signer."
  claims: "662c302fedf344391cd771f7b09dac1f4a26bf10e8eda6afe473a04e292048ca"
related: []
---

## What happens

The contract is signed once: its signer calls sign with a signature that must recover to the signer. No signer is set and nothing is signed, so the path is dormant; the admin can set one. A signer whose account takes real code could no longer sign.

## Evidence

- [sign](https://etherscan.io/address/0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2#code) requires the caller to be the signer and the recovered address to equal the signer.
- [setSigner](https://etherscan.io/address/0x8c6ebfc76199f379e706af27ad68f5340cc5b4e2#code) lets the admin store a signer while the contract is unsigned.

## Reviewer notes

### Mechanism

sign (check sign) requires the caller to equal the stored signer and ECDSA.recover of the salted hash to equal it (check ecrecover shows the recovery). setSigner (check setter) replaces it while unsigned, guarded by the admin check (guard, admin). The status read (state) shows nothing set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: state shows no signer set and no signature, so the path is dormant, not live.
- Ruled out: adminnonce: the admin has sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
