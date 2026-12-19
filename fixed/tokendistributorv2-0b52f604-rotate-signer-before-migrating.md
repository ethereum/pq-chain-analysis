---
id: tokendistributorv2-0b52f604-rotate-signer-before-migrating
format: 2
title: The claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored signer's signature is refused once its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  name: TokenDistributorV2
  code: verified
  code_url: https://etherscan.io/address/0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3#code
  copies: 4
  family: 7643d54d1e1e7b41668a93f85f5437b8
  upgradeable: 'no'
  admin: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: contract TokenDistributorV2 is Ownable {
  says: the contract is declared as TokenDistributorV2
  line: 11
  for:
  - name
- id: verify-header
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: function _verify(
  says: the function _verify is declared
  line: 108
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: address signer = ecrecover(_getEthSignedMessageHash(_message), v,r,s);
  says: the signature is recovered with ecrecover
  line: 112
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: return  (signer == signerValidator,_isPartial);
  says: the recovered address is compared with signerValidator
  line: 113
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: return  (signer == signerValidator,_isPartial);
  says: 'the whole _verify body: message check, signature split, recovery and comparison'
  lines:
  - 108
  - 114
  for:
  - notes
- id: claim-header
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: function initClaim(
  says: the function initClaim is declared
  line: 193
  for:
  - evidence-2
  - what
- id: claim-guard
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: if(_distrib.isRefundable){
  says: initClaim verifies the signature when the pool's isRefundable is set
  line: 203
  for:
  - evidence-2
  - what
- id: claim-verify
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: (_signingOk,_isPartial) = _verify(_sender,_poolId,_message, _signature);
  says: initClaim calls _verify
  line: 204
  for:
  - evidence-2
  - what
- id: claim-require
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: require(_signingOk,"Signer not authorized");
  says: initClaim requires the comparison to pass
  line: 205
  for:
  - notes
- id: setter-header
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: function setNewSignerValidator(address _signerValidator) external onlyAdmin {
  says: setNewSignerValidator is declared with the onlyAdmin modifier
  line: 134
  for:
  - what
- id: setter-write
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: signerValidator =_signerValidator;
  says: the setter assigns signerValidator
  line: 136
  for:
  - what
- id: modifier-header
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: modifier onlyAdmin(){
  says: the modifier onlyAdmin is declared
  line: 69
  for:
  - what
- id: modifier-body
  source: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  file: contracts/TokenDistributorV2.sol
  has: require(isAdmin[_msgSender()] || _msgSender() == owner(), "Only admin authorized");
  says: onlyAdmin requires the caller to be an admin or the owner
  line: 70
  for:
  - what
- id: no-1271
  bytecode: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: signer
  call: '0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3'
  fn: signerValidator()(address)
  is: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  is: empty
  says: the stored signer has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  is: 0
  says: the stored signer has sent no transaction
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
- who: r-0x0b52f604, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer''s signature is refused once its account takes real code.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecdsa/compare (lines 112-113) back the recovery and comparison; claim-guard/claim-verify (203-204) back the isRefundable condition; signer, signer-code, signer-nonce back the stored signer having no code and no transaction; setter-header and modifier-body back the onlyAdmin setter. Rule 6 is met: the card states what it read and leaves which pools are refundable, and how an admin reaches the setter, as open questions of a candidate."
  claims: "32bacf3e9c3b9dd496ae7abc889679077518a7a9c9e8a492af047b213ab55a20"
related: []
---

## What happens

initClaim compares the recovered address with signerValidator for a pool with isRefundable set. Which pools have it set is not read. signerValidator is an address with no code that has sent no transaction. setNewSignerValidator is declared with the onlyAdmin modifier.

## Evidence

- [_verify](https://etherscan.io/address/0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3#code) recovers the signature with ECDSA and compares the address with signerValidator.
- [initClaim](https://etherscan.io/address/0x0b52f6047298c4d8254caaf1c6d0c1eaa8e7fbf3#code) verifies the signature when the pool has isRefundable set.

## Reviewer notes

### Mechanism

claim-verify shows initClaim calls _verify; ecdsa and compare are the recovery and comparison; whole is the whole _verify body; claim-require requires the result. signer, signer-code and signer-nonce read the current signer. setter-write and modifier-body show where signerValidator is replaced and the guard line.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: no-1271 shows the final ERC-1271 selector is not in the runtime code; whole shows the _verify body has the recovery and the comparison.

### Questions

- claim-guard shows the signature is verified only when a pool's isRefundable is set; which pools are set was not read, so whether the signed path can run was not read.
- How an admin or the owner reaches setNewSignerValidator was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
