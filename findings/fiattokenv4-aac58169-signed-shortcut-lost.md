---
id: fiattokenv4-aac58169-signed-shortcut-lost
format: 2
title: Permit approvals rest on an ECDSA signature compared with the owner
status: candidate
severity: INFORMATIONAL
justification: permit compares an ECDSA-recovered address with the owner; approve is declared as the direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  name: FiatTokenV4
  code: verified
  code_url: https://etherscan.io/address/0xbb9102a6fc26fa3101890d3faa3834136a2ee790#code
  proxy_of: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  copies: 2
  family: 4607e73287f2d84adc1faa3540edb545
  upgradeable: 'yes'
  admin: '0x6daa90292923b6d825ef594fe20373a3ad48bb3a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV4.sol
  line: 35
  has: contract FiatTokenV4 is FiatTokenV3 {
  says: the implementation's contract line
  for:
  - name
- id: impl
  storage: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000bb9102a6fc26fa3101890d3faa3834136a2ee790'
  says: the address holds the implementation in its ZeppelinOS implementation slot
  for:
  - proxy_of
- id: admin
  storage: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000006daa90292923b6d825ef594fe20373a3ad48bb3a'
  says: the ZeppelinOS admin slot holds this address
  for:
  - admin
- id: permit-head
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV2.sol
  line: 190
  has: function permit(
  says: permit is declared
  for:
  - evidence-1
  - what
- id: permit-call
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV2.sol
  line: 199
  has: _permit(owner, spender, value, deadline, v, r, s);
  says: permit calls the internal permit function
  for:
  - evidence-1
- id: permit-body
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/EIP2612.sol
  lines:
  - 61
  - 86
  has: _approve(owner, spender, value);
  says: the whole internal permit function ends in the approval
  for:
  - what
- id: deadline
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/EIP2612.sol
  line: 70
  has: 'require(deadline >= now, "FiatTokenV2: permit is expired");'
  says: the deadline line
  for:
  - notes
- id: cmp
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: the recovered address is compared with the owner argument
  for:
  - evidence-2
  - justification
  - what
- id: act
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: the approval line of the permit
  for:
  - evidence-2
  - what
- id: eip712
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/util/EIP712.sol
  line: 85
  has: return ECRecover.recover(digest, v, r, s);
  says: the EIP-712 helper returns the ECRecover result
  for:
  - what
- id: ecrec
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/util/ECRecover.sol
  line: 70
  has: address signer = ecrecover(digest, v, r, s);
  says: the library calls ecrecover
  for:
  - justification
  - what
- id: appr-head
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v1/FiatTokenV1.sol
  line: 208
  has: function approve(address spender, uint256 value)
  says: approve is declared
  for:
  - evidence-3
  - what
- id: appr-act
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v1/FiatTokenV1.sol
  line: 216
  has: _approve(msg.sender, spender, value);
  says: approve sets the allowance for the caller
  for:
  - evidence-3
  - justification
  - what
- id: twa-head
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV2.sol
  line: 99
  has: function transferWithAuthorization(
  says: a second signed function is declared
  for:
  - notes
- id: rwa-head
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV2.sol
  line: 137
  has: function receiveWithAuthorization(
  says: a third signed function is declared
  for:
  - notes
- id: caa-head
  source: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  file: contracts/v2/FiatTokenV2.sol
  line: 170
  has: function cancelAuthorization(
  says: a fourth signed function is declared
  for:
  - notes
- id: no1271
  bytecode: '0xbb9102a6fc26fa3101890d3faa3834136a2ee790'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code does not contain the bytes 1626ba7e
  for:
  - notes
- id: paused
  call: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: ok
  call: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xdd9ceb086335fe51e2364482a7c8bF8A2b6EdDdb'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5697d60553f940b37ccc4b472acc95084676701f992e6a90b991ba60cebbb887'
  - '0x0026050b816fc15b7f278e55c452b19ff59e03b1be6fcf2a858c10179a41cc1b'
  says: permit called with a valid signature from a fresh key returns
  is: []
  for:
  - what
- id: bad
  call: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xdd9ceb086335fe51e2364482a7c8bF8A2b6EdDdb'
  - '0x1111111111111111111111111111111111111111'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5697d60553f940b37ccc4b472acc95084676701f992e6a90b991ba60cebbb887'
  - '0x0026050b816fc15b7f278e55c452b19ff59e03b1be6fcf2a858c10179a41cc1b'
  reverts_with: 'EIP2612: invalid signature'
  says: the same call with a changed value reverts
  for:
  - what
- id: nocode
  call: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5697d60553f940b37ccc4b472acc95084676701f992e6a90b991ba60cebbb887'
  - '0x0026050b816fc15b7f278e55c452b19ff59e03b1be6fcf2a858c10179a41cc1b'
  reverts_with: 'EIP2612: invalid signature'
  says: a signature that is not the named owner's is refused
  for:
  - notes
- id: stub
  call: '0xaac58169276bdc15f63da879e8e20a13ea23523c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x5697d60553f940b37ccc4b472acc95084676701f992e6a90b991ba60cebbb887'
  - '0x0026050b816fc15b7f278e55c452b19ff59e03b1be6fcf2a858c10179a41cc1b'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'EIP2612: invalid signature'
  says: the same call with ERC-1271-answering code at the owner address is refused the same way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xaac58169, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: cold read: the card gives no action, so what the team can do is unanswered (empty is allowed, not
    wrong)'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares an ECDSA-recovered address with the owner; approve is declared
    as the direct call. (candidate); the refuter was agree, with these remarks the reader accepted as wording or
    stated limits: cold read: the card gives no action, so what the team can do is unanswered (empty is allowed,
    not wrong).'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FiatTokenV2.sol:190-199) -> _permit compares EIP712.recover/ecrecover with owner (EIP2612.sol:81, ECRecover.sol:70) and _approve; approve (FiatTokenV1.sol:208-216) is the direct twin."
  claims: "b4a6ad62e429aa7cc9ec656421df5f81d8bb93fa16d6aa7b32c00fd053b10579"
related: []
---

## What happens

permit recovers an ECDSA signer and requires it to equal the owner before approving. The holder's own approve call is declared in the same token. paused() reads false; a valid permit call returns and a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xbb9102a6fc26fa3101890d3faa3834136a2ee790#code) calls the internal function that recovers the signer.
- [The recovered address](https://etherscan.io/address/0xbb9102a6fc26fa3101890d3faa3834136a2ee790#code) is compared with the owner before the approval is set.
- [approve](https://etherscan.io/address/0xbb9102a6fc26fa3101890d3faa3834136a2ee790#code) sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit-call reaches the internal permit (permit-body), which compares the recovered address with the owner (cmp) and then approves (act); the recovery is ecrec via eip712. A signature that is not the owner's is refused with and without ERC-1271-answering code at the owner address (nocode, stub); the runtime code does not contain 1626ba7e (no1271).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for owners with code: nocode and stub give the same refusal; no1271 reads the selector bytes absent.

### Questions

- Whether the owner argument of permit is on the blacklist is a caller input and was not read.
- transferWithAuthorization, receiveWithAuthorization and cancelAuthorization are declared (twa-head, rwa-head, caa-head); their guards and direct twins were not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
