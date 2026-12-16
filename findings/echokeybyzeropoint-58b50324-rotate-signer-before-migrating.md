---
id: echokeybyzeropoint-58b50324-rotate-signer-before-migrating
format: 2
title: Mint voucher signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher mints stop recovering if the signer takes real code; setPublicKey can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58b503242034c7a45498a5e2aac59460941707c7'
  name: EchoKeyByZeroPoint
  code: verified
  code_url: https://etherscan.io/address/0x58b503242034c7a45498a5e2aac59460941707c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setPublicKey with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x58b503242034c7a45498a5e2aac59460941707c7'
  file: EchoKeyByZeroPoint.sol
  line: 18
  has: contract EchoKeyByZeroPoint is
  says: the contract's declared name
  for:
  - name
- id: verify
  source: '0x58b503242034c7a45498a5e2aac59460941707c7'
  file: EchoKeyByZeroPoint.sol
  lines:
  - 81
  - 83
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher check compares the stored signer with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x58b503242034c7a45498a5e2aac59460941707c7'
  file: EchoKeyByZeroPoint.sol
  lines:
  - 122
  - 133
  has: require(_verifySignature(publicKey, hash, _voucher), "Invalid voucher");
  says: mint requires a voucher that passes the signer check, after requiring mint status true
  for:
  - what
- id: setter
  source: '0x58b503242034c7a45498a5e2aac59460941707c7'
  file: EchoKeyByZeroPoint.sol
  line: 231
  has: function setPublicKey(address _key) external onlyRole(ADMIN_ROLE)
  says: setPublicKey replaces the signer and is guarded by ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-role
  call: '0x58b503242034c7a45498a5e2aac59460941707c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xa0E9B24b5c1563873859fD8c1327271a6D8bd084'
  is: true
  says: one account reads as holding the role that guards setPublicKey
  for:
  - action
- id: signer-slot
  storage: '0x58b503242034c7a45498a5e2aac59460941707c7'
  slot: '0x11'
  is: '0x0000000000000000000000005973f9bafb090e25570d82e2a252fc6be2e0bea5'
  says: the slot of the stored signer reads this address
  for:
  - what
- id: signer-code
  code: '0x5973f9bafb090e25570d82e2a252fc6be2e0bea5'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x5973f9bafb090e25570d82e2a252fc6be2e0bea5'
  is: 0
  says: the signer account has sent no transactions at the block
  for:
  - what
- id: mint-status
  call: '0x58b503242034c7a45498a5e2aac59460941707c7'
  fn: readMintStatus()(bool)
  is: false
  says: mint status reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x58b50324, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Voucher mints stop recovering if the signer takes real code; setPublicKey
    can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires _verifySignature(publicKey,...) (EchoKeyByZeroPoint.sol:81-83,133); setPublicKey (231) replaces publicKey; signer slot 0x11 has no code, nonce 0; mintStatus false read"
  claims: "6511f403b215ab6b96de47e0b3afe881596cbea059a1eac55ce2c4e6b537372e"
related: []
---

## What happens

The mint function checks that a voucher recovers with ECDSA to the stored signer key. The signer reads as an account with no code and no sent transactions; mint status reads false.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x58b503242034c7a45498a5e2aac59460941707c7#code) compares the stored signer with the ECDSA recovery of the voucher.

## Reviewer notes

### Mechanism

mint (check mint) requires _verifySignature(publicKey, hash, _voucher) (check verify). setPublicKey replaces the signer and carries the ADMIN_ROLE guard (check setter); one account reads as holding that role (check admin-role). The signer is read from storage (check signer-slot).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The recovery in _verifySignature is one return statement over its lines (check verify); mint also requires mint status true (check mint), which reads false (check mint-status).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
