---
id: securitizeonramp-c793b331-rotate-signer-before-migrating
format: 2
title: Signed call recovers a signer and reads its trust-service role
status: candidate
severity: INFORMATIONAL
justification: The recovered signer must hold a role; a role-holding signer that moves to real code stops counting.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc793b33120e5b74b601b00af8fe2d30167ceb923'
  name: SecuritizeOnRamp
  code: verified
  code_url: https://etherscan.io/address/0xe179bbe57979434e6fe2c62f948a980862f03171#code
  proxy_of: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  copies: 2
  family: 23a34cf0ec41f256df751f6e72add6c9
  upgradeable: 'yes'
  admin: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: the signer is recovered from the signature with ECDSA
  line: 199
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: signerRole != trustService.EXCHANGE() && signerRole != trustService.ISSUER()
  says: the recovered signer's role is compared with the exchange and issuer roles
  lines:
  - 203
  - 204
  for:
  - evidence-1
  - justification
  - what
- id: fn
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: function executePreApprovedTransaction(
  says: the signed function's header
  line: 188
  for:
  - evidence-1
- id: whole
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: Address.functionCall(address(this), txData.data);
  says: the whole signed function is read as one range
  lines:
  - 188
  - 209
  for:
  - notes
- id: imp
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
  says: ECDSA is imported from the OpenZeppelin cryptography folder
  line: 32
  for:
  - notes
- id: name
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: contract SecuritizeOnRamp is ISecuritizeOnRamp, EIP712Upgradeable, BaseContract {
  says: the contract's declaration
  line: 34
  for:
  - name
- id: no1271
  bytecode: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the implementation code
  for:
  - notes
- id: trustline
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: IDSTrustService trustService = IDSTrustService(dsToken.getDSService(dsToken.TRUST_SERVICE()));
  says: the trust service is read from dsToken by its TRUST_SERVICE id
  line: 202
  for:
  - what
- id: dstoken
  call: '0xc793b33120e5b74b601b00af8fe2d30167ceb923'
  fn: dsToken()(address)
  is: '0x51c2d74017390cbbd30550179a16a1c28f7210fc'
  says: the contract's dsToken address
  for:
  - what
- id: tsid
  call: '0x51c2d74017390cbbd30550179a16a1c28f7210fc'
  fn: TRUST_SERVICE()(uint256)
  is: '1'
  says: dsToken's TRUST_SERVICE id is 1
  for:
  - what
- id: trust
  call: '0x51c2d74017390cbbd30550179a16a1c28f7210fc'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0xec0f580a0fe6ea53654537d34788aebad70a6370'
  says: dsToken's service 1 is this trust service
  for:
  - what
- id: issuer
  call: '0xec0f580a0fe6ea53654537d34788aebad70a6370'
  fn: getRole(address)(uint8)
  args:
  - '0x5be5868436c0c9c32ab9f2270324238d475197ce'
  is: '2'
  says: this account holds role 2 in the trust service
  for:
  - notes
- id: issuerid
  call: '0xec0f580a0fe6ea53654537d34788aebad70a6370'
  fn: ISSUER()(uint8)
  is: '2'
  says: role 2 is the issuer role
  for:
  - what
- id: exchange
  call: '0xec0f580a0fe6ea53654537d34788aebad70a6370'
  fn: EXCHANGE()(uint8)
  is: '4'
  says: the exchange role is 4
  for:
  - what
- id: seencode
  code: '0x5be5868436c0c9c32ab9f2270324238d475197ce'
  is: empty
  says: the issuer-role account has no code at the block
  for:
  - notes
- id: seennonce
  nonce: '0x5be5868436c0c9c32ab9f2270324238d475197ce'
  is: 0
  says: that account has sent no transaction
  for:
  - notes
- id: nopause
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: ) public whenNotPaused {
  says: the signed function carries the whenNotPaused modifier
  line: 191
  for:
  - what
- id: paused
  call: '0xc793b33120e5b74b601b00af8fe2d30167ceb923'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: navp
  call: '0xc793b33120e5b74b601b00af8fe2d30167ceb923'
  fn: navProvider()(address)
  is: '0xd4a747da629af31ccc1e2a8aa21f6c6fb796a87b'
  says: the contract's nav provider address
  for:
  - what
- id: ratesrc
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: if (navProvider.rate() <= 0) {
  says: a modifier of the subscribe step reverts when the nav provider's rate is not above zero
  lines:
  - 112
  - 113
  for:
  - what
- id: rate
  call: '0xd4a747da629af31ccc1e2a8aa21f6c6fb796a87b'
  fn: rate()(uint256)
  is: '1040522468'
  says: the nav provider's rate is above zero at the block
  for:
  - what
- id: subcall
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: Address.functionCall(address(this), txData.data);
  says: the signed function runs the subscribe step by a call to its own address
  line: 208
  for:
  - notes
- id: subhead
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: function subscribe(
  says: the subscribe step's header
  line: 123
  for:
  - notes
- id: minline
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  has: validateMinSubscriptionAmount(_liquidityAmount)
  says: the subscribe step carries the minimum-amount modifier
  line: 139
  for:
  - what
- id: minamt
  call: '0xc793b33120e5b74b601b00af8fe2d30167ceb923'
  fn: minSubscriptionAmount()(uint256)
  is: '1000000000'
  says: the minimum subscription amount reads 1000000000
  for:
  - what
- id: setrole
  source: '0xe179bbe57979434e6fe2c62f948a980862f03171'
  file: '@securitize/digital_securities/contracts/trust/IDSTrustService.sol'
  line: 71
  has: function setRole(
  says: the trust service interface declares setRole
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc793b331, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered signer must hold a role; a role-holding signer that moves
    to real code stops counting. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recover (l.199), role vs EXCHANGE/ISSUER (l.203-204), trust service via dsToken, paused false, rate and minimum amount reads all match their checks."
  claims: "7150f66e37a7394ab08ba5b489ed17d9b761b04b9a4bf4258b902e1723b98a14"
related: []
---

## What happens

The signed call recovers its signer with ECDSA and reads that account's role in the trust service its dsToken names; the issuer or exchange role passes. Paused reads false, the nav rate reads above zero and the minimum amount reads 1000000000.

## Evidence

- [executePreApprovedTransaction](https://etherscan.io/address/0xc793b33120e5b74b601b00af8fe2d30167ceb923#code) recovers the signer with ECDSA, then reads its role.

## Reviewer notes

### Mechanism

fn, whole, ecdsa, role: the signed function recovers with ECDSA and compares the recovered account's role. imp: ECDSA comes from the OpenZeppelin folder. no1271: the implementation code lacks the isValidSignature selector. issuer, seencode, seennonce: an account that holds role 2 has no code and has sent no transaction. subcall, subhead: the signed function calls the subscribe step on its own address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: setrole: the interface declares setRole; who may call it on the trust service is not read.

### Questions

- Who may call setRole on the trust service, and so replace a role holder? Its code is not verified in the sources available.
- Does the subscribe step run for a real signed request? Its investor registration, its transfers and its block limit depend on the request and on state not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
