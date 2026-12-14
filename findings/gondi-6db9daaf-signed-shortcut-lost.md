---
id: gondi-6db9daaf-signed-shortcut-lost
format: 2
title: Gondi offerers whose accounts take real code need ERC-1271 to keep signed orders
status: confirmed
severity: INFORMATIONAL
justification: Works until an offerer moves to real code without ERC-1271; it can still list orders by calling validate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  name: Gondi
  project: gondi
  code: verified
  code_url: https://etherscan.io/address/0x6db9daaf80c67cf4343d86ce490de6a1b0000000#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell offerers to give new account code ERC-1271 isValidSignature, or to list orders with validate from the
  account, before moving.
evidence_level: source
checks:
- id: team
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/Gondi.sol
  line: 9
  has: '@notice Gondi trade contract. This contract is a fork of the Seaport contract.'
  says: the verified source names the contract Gondi's trade contract, a fork of Seaport
  for:
  - project
  - what
- id: code
  code: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  is: contract
  bytes: 23978
  says: the address holds 23978 bytes of contract code
  for:
  - what
- id: ecr
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/SignatureVerification.sol
  lines:
  - 146
  - 155
  has: Ecrecover_precompile, // Call ecrecover precompile.
  says: the order signature goes to the ecrecover precompile with all remaining gas
  for:
  - notes
- id: ecdsa
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/SignatureVerification.sol
  line: 177
  has: success := and(eq(signer, recoveredSigner), gt(signer, 0))
  says: an ECDSA signature counts only if the recovered address is the offerer and not zero
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: fallback
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/SignatureVerification.sol
  line: 181
  has: if iszero(success) {
  says: when ECDSA does not match, the code tries ERC-1271
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/SignatureVerification.sol
  lines:
  - 211
  - 233
  has: mstore(selectorPtr, EIP1271_isValidSignature_selector)
  says: the offerer is called with isValidSignature and the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/Verifiers.sol
  lines:
  - 98
  - 104
  has: offererIsCaller := eq(offerer, caller())
  says: no signature is checked when the offerer itself is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: validate
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 856
  - 860
  has: orderStatus.isValidated = true;
  says: validate checks the offerer's signature, or its call, and marks the order validated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fill-basic
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 116
  - 117
  has: if (!orderStatus.isValidated) {
  says: a basic fill checks the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: fill
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 269
  - 271
  has: if (!orderStatus.isValidated) {
  says: the other fills check the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: validate-fn
  selector: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])
  says: the contract exposes validate
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  call: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  fn: pause()
  absent: true
  says: the contract has no pause() function
  for:
  - what
- id: born-before
  code: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  is: empty
  at: 23168852
  says: this address has no code at block 23,168,852
  for:
  - notes
- id: born
  code: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  is: contract
  at: 23168853
  says: this address has code from block 23,168,853
  for:
  - notes
- id: other-before
  code: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  is: empty
  at: 23184470
  says: the other Gondi trade contract has no code at block 23,184,470
  for:
  - notes
- id: other-born
  code: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  is: contract
  at: 23184471
  says: the other Gondi trade contract has code from block 23,184,471
  for:
  - notes
- id: other-name
  call: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  fn: name()(string)
  is: GONDI
  says: the other contract names itself GONDI
  for:
  - notes
- id: name-empty
  call: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  fn: name()(string)
  is: ''
  says: this contract's name() returns an empty string
  for:
  - notes
- id: info-16
  call: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  data: '0xf47b7740'
  is: '0x000000000000000000000000000000000000000000000000000000000000006084d39a45298b61c085024c0fe5df0783b8d09bbfa71c05387bd81d08725f835300000000000000000000000000000000f9490004c11cef243f5400493c00ad630000000000000000000000000000000000000000000000000000000000000003312e360000000000000000000000000000000000000000000000000000000000'
  says: this contract's information() reports version 1.6 (0x03 '1.6') with domain separator 0x84d39a45…8353
  for:
  - notes
- id: info-const
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: lib/seaport-types/src/lib/ConsiderationConstants.sol
  line: 49
  has: uint256 constant information_versionWithLength = 0x03312e36; // 1.6
  says: information() writes the inherited Seaport version constant 1.6
  for:
  - notes
- id: sign-version
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/Gondi.sol
  lines:
  - 48
  - 50
  has: return "1.0";
  says: Gondi's _version() returns 1.0
  for:
  - notes
- id: sign-hash
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/lib/ConsiderationBase.sol
  line: 197
  has: versionHash = keccak256(bytes(_version()));
  says: the EIP-712 domain's version hash, used for signed orders, is derived from _version(), which is 1.0
  for:
  - notes
- id: name-asm
  source: '0x6db9daaf80c67cf4343d86ce490de6a1b0000000'
  file: src/Gondi.sol
  lines:
  - 30
  - 34
  has: mstore(0x47, 0x474f4e4449)
  says: this contract's _name() writes GONDI in assembly at an offset that leaves the returned length zero
  for:
  - notes
- id: other-code
  code: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  is: contract
  bytes: 24113
  says: the later Gondi trade contract holds 24,113 bytes of contract code
  for:
  - notes
- id: other-team
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/Gondi.sol
  line: 9
  has: '@notice Gondi trade contract. This contract is a fork of the Seaport contract.'
  says: the later contract's verified source names it Gondi's trade contract
  for:
  - notes
- id: other-name-fix
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/Gondi.sol
  line: 30
  has: return _nameString();
  says: the later contract's _name() returns _nameString(), GONDI
  for:
  - notes
- id: other-ver-fix
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/GettersAndDerivers.sol
  line: 10
  has: uint256 constant information_versionWithLength = 0x03312e30; // 1.0
  says: the later contract's information() version constant is 1.0
  for:
  - notes
- id: other-info
  call: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  data: '0xf47b7740'
  is: '0x00000000000000000000000000000000000000000000000000000000000000600662317d0cbe20fc3d83e297d4bdbcddd0bf57e634e22bdd91c93ce2a680dd2200000000000000000000000000000000f9490004c11cef243f5400493c00ad630000000000000000000000000000000000000000000000000000000000000003312e300000000000000000000000000000000000000000000000000000000000'
  says: the later contract's information() reports version 1.0
  for:
  - notes
- id: other-ecdsa
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  line: 177
  has: success := and(eq(signer, recoveredSigner), gt(signer, 0))
  says: the later contract checks ECDSA the same way
  for:
  - notes
- id: other-fallback
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  line: 181
  has: if iszero(success) {
  says: the later contract falls back to ERC-1271 the same way
  for:
  - notes
- id: sep-10
  call: '0x00000000000000000000000000000000000000aa'
  data: '0x8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f4491445224fa7af94aa8b6e3652fe4e981ba3c19c6232f6e74e029cafd260a1ce6bbd6277e1bf288eed5e8d1780f9a50b239e86b153736bceebccf4ea79d90b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000006db9daaf80c67cf4343d86ce490de6a1b0000000'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x365f5f37365f205f5260205ff3'
  is: '0x84d39a45298b61c085024c0fe5df0783b8d09bbfa71c05387bd81d08725f8353'
  says: the EIP-712 hash with name GONDI, version 1.0, chain 1, this address is 0x84d39a45…8353, the separator information()
    reports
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
- who: r-6db9daaf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gondi trade contract (Seaport fork) 0x6db9daaf: checks an offerer''s order signature with ecrecover,
    using all remaining gas, then falls back to ERC-1271 isValidSignature. Under EIP-8151 an offerer whose account
    takes real code is accepted only if its code answers ERC-1271; validate called from the offerer''s own account
    still lists orders. No owner(), no pause(): live. Rated INFORMATIONAL, PQ-19 migration notice. A later Gondi
    copy 0x4c5dfd…60000000 holds 24,113 bytes of code from block 23,184,471 (empty at 23,184,470), 15,618 blocks
    after this address (code from 23,168,853). It names itself GONDI and its information() says 1.0. On this address
    name() is empty and information() says 1.6, but its domain separator works out to version 1.0, so orders here
    are signed as 1.0. Use of this copy is not established. A refuter objected; the author corrected the card, and
    the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish the live signed-order path, ERC-1271 fallback and surviving direct validate call; no duplicate is filed."
  claims: "ee22d7b1f954291d6d35200fb439be133bc87fef9e9172f714713894f20aa6cc"
related: []
---

## What happens

This Gondi trade contract fills orders an offerer signs: it tries ECDSA, then asks the offerer through ERC-1271. An offerer whose account takes real code that does not answer ERC-1271 loses signed orders; validate, called from its account, still lists them. The path is live: no owner or pause.

## Evidence

- [_assertValidSignature](https://etherscan.io/address/0x6db9daaf80c67cf4343d86ce490de6a1b0000000#code) tries ECDSA for the offerer, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0x6db9daaf80c67cf4343d86ce490de6a1b0000000#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.

## Reviewer notes

### Mechanism

The basic fill path (_validateBasicOrder) and the other fills (_validateOrder) check an order not yet validated with Verifiers._verifySignature (OrderValidator lines 116-117 and 269-271); validate does the same (lines 856-860). _verifySignature returns at once when the offerer is the caller (lines 98-104). Otherwise it derives the EIP-712 digest and calls SignatureVerification._assertValidSignature. For a 64- or 65-byte signature that calls the ecrecover precompile with all remaining gas (lines 146-155) and succeeds when the recovered address equals the offerer and is not zero (line 177). If not, it calls isValidSignature (ERC-1271) on the offerer with the full signature and the original digest (lines 181-233) and accepts the magic value. Under EIP-8151 ecrecover returns zero for an offerer with real code, so the ECDSA branch fails and only the ERC-1271 call decides; an offerer whose code lacks isValidSignature is refused, while an EIP-7702 delegation still recovers. The offerer can still validate its orders by calling validate itself, after which fills skip the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the precompile and isValidSignature both get all remaining gas, so nothing fails with nobody migrating.
- Ruled out: a second ECDSA-only path: every signature check goes through _assertValidSignature, which falls back to ERC-1271.
- Ruled out: a proxy, upgrade or owner: owner() reverts and there is no pause() function.
- Ruled out: a later copy as proof this one is out of use: a later Gondi trade contract at 0x4c5dfd2260d1b033494b70b92be417ea60000000 holds 24,113 bytes of code; it is empty at block 23,184,470 and has code at 23,184,471, 15,618 blocks after this address (empty at 23,168,852, code at 23,168,853). Its name() answers GONDI and its information() reports version 1.0; its signature check has the same lines. Here name() returns an empty string and information() reports version 1.6, while the domain separator it reports equals the EIP-712 hash of name GONDI, version 1.0, chain 1 and this address: orders here are signed as version 1.0. Use of this copy is not established; the later copy is its own card, and this card covers this address only.
- Ruled out: a scan, replay or copy lead: the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
