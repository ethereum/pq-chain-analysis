---
id: coinbaseresolver-04657194-rotate-signer-before-migrating
format: 2
title: Stored signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the signer manager can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  name: CoinbaseResolver
  code: verified
  code_url: https://etherscan.io/address/0x0465719485db64e24d73d1619e03950830e4a5b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe11d762cc7b0448ed8c565734b742ce39bbb38a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with addSigners and removeSigners before moving its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  line: 16
  has: contract CoinbaseResolver is ERC165, Manageable, IExtendedResolver {
  says: the contract is named CoinbaseResolver
  for:
  - name
- id: ecdsa
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/ens-offchain-resolver/SignatureVerifier.sol
  line: 70
  has: address signer = ECDSA.recover(sigHash, sig);
  says: the response signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/ens-offchain-resolver/SignatureVerifier.sol
  lines:
  - 49
  - 73
  has: address signer = ECDSA.recover(sigHash, sig);
  says: verify, in full, recovers with ECDSA and returns the address
  for:
  - notes
- id: member
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  line: 193
  has: _signers.contains(signer),
  says: the recovered address must be in the stored set
  for:
  - justification
  - what
- id: add
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  lines:
  - 107
  - 110
  has: function addSigners(address[] calldata signersToAdd)
  says: addSigners adds signers
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  lines:
  - 119
  - 122
  has: function removeSigners(address[] calldata signersToRemove)
  says: removeSigners removes signers
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  lines:
  - 107
  - 111
  has: onlySignerManager
  says: addSigners carries the signer manager guard
  for:
  - action
  - justification
  - what
- id: guard2
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  lines:
  - 119
  - 123
  has: onlySignerManager
  says: removeSigners carries the signer manager guard
  for:
  - action
  - justification
  - what
- id: rwp
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/CoinbaseResolver.sol
  line: 183
  has: function resolveWithProof(bytes calldata response, bytes calldata extraData)
  says: the header of resolveWithProof
  for:
  - what
- id: exp
  source: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  file: contracts/ens-offchain-resolver/SignatureVerifier.sol
  lines:
  - 58
  - 61
  has: expires >= block.timestamp
  says: a response must not be expired
  for:
  - what
- id: mgr
  call: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  fn: signerManager()(address)
  is: '0xE11D762cc7B0448Ed8c565734B742Ce39BBB38A6'
  says: the signer manager reads this address
  for:
  - action
  - justification
  - what
- id: issigner
  call: '0x0465719485db64e24d73d1619e03950830e4a5b3'
  fn: isSigner(address)(bool)
  args:
  - '0x0ae910AFA602F5460c4A6eDEc98A4F429901fAE2'
  is: 'true'
  says: this address is in the stored signer set
  for:
  - what
- id: scode
  code: '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: empty
  says: the stored signer holds no code
  for:
  - what
- id: snonce
  nonce: '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: 0
  says: the stored signer has sent no transactions
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0465719485db64e24d73d1619e03950830e4a5b3'
  is: '0'
  says: its ETH balance reads 0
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
- who: r-0x04657194, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer moves to real code; the signer manager can
    replace it first.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked on
    was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rwp names resolveWithProof verbatim (line 183), guard2 covers removeSigners (lines 119-123), exp backs the expiry requirement, and justification 'Works until...' states the path is live, which no guard in the source contradicts."
  claims: "2aa7ff4d19ea8adefc2a76cedb89d1ecee7b5f0f2f25d49b43cd15a3c4970dba"
related: []
---

## What happens

resolveWithProof recovers the signer of an offchain response with ECDSA, requiring it not be expired, and requires it to be in the stored signer set. The stored signer has no code and has sent no transaction. The signer manager adds and removes signers.

## Evidence

- [SignatureVerifier.verify](https://etherscan.io/address/0x0465719485db64e24d73d1619e03950830e4a5b3#code) recovers the signer with ECDSA.recover.

## Reviewer notes

### Mechanism

rwp: the header of resolveWithProof. ecdsa: SignatureVerifier.verify ends in ECDSA.recover over the signed hash. exp: verify requires expires >= block.timestamp. member: resolveWithProof requires the recovered address to be in the stored set. add, remove: addSigners and removeSigners change the set. guard, guard2: each carries onlySignerManager. mgr: reads the signer manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa2: the whole verify function (lines 49-73) recovers once with ECDSA.recover and returns the address; no other branch is in it.
- Ruled out: bal: the ETH balance reads 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
