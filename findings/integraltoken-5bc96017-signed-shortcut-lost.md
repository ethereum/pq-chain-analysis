---
id: integraltoken-5bc96017-signed-shortcut-lost
format: 2
title: Signed delegation stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed delegation is lost for an account that takes real code; the direct delegate call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  name: IntegralToken
  code: verified
  code_url: https://etherscan.io/address/0x5bc96017dccaca53601d92125c5c6db81d000da5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff030beb0335432e156a0ee55bd87850eaad228e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate with the direct delegate call, not delegateWithSignature, once the account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: contract IntegralToken is Votes
  says: the contract's declaration line
  line: 21
  for:
  - name
- id: ecr
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateWithSignature recovers the signer with ecrecover
  line: 222
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: require(signatory != address(0), 'IT_INVALID_SIGNATURE');
  says: a zero recovery result is refused
  line: 223
  for:
  - evidence-1
  - justification
  - what
- id: fn
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: function delegateWithSignature(
  says: the signed function and its parameters
  lines:
  - 206
  - 213
  for:
  - action
  - what
- id: nonce
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: require(nonce == nonces[signatory]++, 'IT_INVALID_NONCE');
  says: the nonce is the recovered signer's own
  line: 224
  for:
  - what
- id: exp
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: require(block.timestamp <= expiry, 'IT_SIGNATURE_EXPIRED');
  says: the signature expires
  line: 215
  for:
  - what
- id: direct
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  has: function delegate(address newDelegate) external {
  says: delegate sets a delegate for the caller with no signature
  lines:
  - 190
  - 194
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ok
  call: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 0
  - 4294967295
  - 27
  - '0xfe369971f7f9957d148ec3511d0069231526f574e5f6ce41db08674f976a502a'
  - '0x386092cc28e93e35bc186aa02bfc677b35a21b7e4e06809837cbc82dd2114672'
  is: []
  says: at the block a valid signature from a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 0
  - 4294967295
  - 27
  - '0xfe369971f7f9957d148ec3511d0069231526f574e5f6ce41db08674f976a502a'
  - '0x386092cc28e93e35bc186aa02bfc677b35a21b7e4e06809837cbc82dd2114672'
  is: []
  override:
    '0x1902dd4ba0b3f7c3bb9105104a2d6a3f379f8667':
      code: '0x60006000fd'
  says: the same call still succeeds when the recovered key's account is given code that reverts on any call
  for:
  - notes
- id: badsig
  call: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 0
  - 4294967295
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x386092cc28e93e35bc186aa02bfc677b35a21b7e4e06809837cbc82dd2114672'
  reverts_with: IT_INVALID_SIGNATURE
  says: a signature that recovers nothing reverts with the contract's own message
  for:
  - what
- id: badnonce
  call: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 1
  - 4294967295
  - 27
  - '0xfe369971f7f9957d148ec3511d0069231526f574e5f6ce41db08674f976a502a'
  - '0x386092cc28e93e35bc186aa02bfc677b35a21b7e4e06809837cbc82dd2114672'
  reverts_with: IT_INVALID_NONCE
  says: a wrong nonce reverts with the contract's own message
  for:
  - what
- id: directok
  call: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  fn: delegate(address)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  from: '0x1902dd4ba0b3f7c3bb9105104a2d6a3f379f8667'
  is: []
  override:
    '0x1902dd4ba0b3f7c3bb9105104a2d6a3f379f8667':
      code: '0x60006000fd'
  says: delegate called from an address that holds code succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: kcode
  code: '0x1902dd4ba0b3f7c3bb9105104a2d6a3f379f8667'
  is: empty
  says: the throwaway key's account has no code at the block
  for:
  - notes
- id: knonce
  nonce: '0x1902dd4ba0b3f7c3bb9105104a2d6a3f379f8667'
  is: 0
  says: the throwaway key has sent no transaction
  for:
  - notes
- id: sigset
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  line: 225
  has: _delegateFrom(signatory, newDelegate);
  says: the signed function passes the recovered signer and the new delegate to _delegateFrom
  for:
  - what
- id: setbody
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  lines:
  - 196
  - 204
  has: delegates[from] = newDelegate;
  says: _delegateFrom stores the new delegate for the account it is given
  for:
  - evidence-2
  - what
- id: dirset
  source: '0x5bc96017dccaca53601d92125c5c6db81d000da5'
  file: IntegralToken.sol
  line: 193
  has: _delegateFrom(msg.sender, newDelegate);
  says: delegate passes the caller and the new delegate to the same internal function
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5bc96017, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''sets the delegate'' has no check; cite line 225 _delegateFrom(signatory, newDelegate)
    and the _delegateFrom body; evidence-2: ''sets a delegate for the caller'' needs the line 193 _delegateFrom(msg.sender,
    newDelegate) cited, so ''same act'' is shown by both bodies; wording: ''At the block a valid signature is accepted''
    is fine but the stub/directok checks use code overrides, not a real account with code (the card was edited after
    this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 signed-shortcut-lost: delegateWithSignature acts for the ECDSA-recovered delegator
    and delegate does the same act for the caller; the refuter objected only to wording, which the author fixed
    with source checks.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateWithSignature recovers via ecrecover (IntegralToken.sol:222), delegate is the unsigned twin (190-194), stub shows no ERC-1271, ok shows the path is live at the block."
  claims: "dd46f8bf8a7ecac038df0d2751aef78ee0500091ad5a10aaae433a8861130efa"
related: []
---

## What happens

delegateWithSignature recovers the delegator with ecrecover and sets the delegate. An account that takes real code is no longer recovered, so its signature is refused; delegate called from that account still works. At the block a valid signature is accepted.

## Evidence

- [delegateWithSignature](https://etherscan.io/address/0x5bc96017dccaca53601d92125c5c6db81d000da5#code) recovers the signer with ecrecover and refuses a zero result.
- [delegate](https://etherscan.io/address/0x5bc96017dccaca53601d92125c5c6db81d000da5#code) sets a delegate for the caller with no signature.

## Reviewer notes

### Mechanism

fn, ecr, zero: the signed function recovers the delegator with ecrecover and refuses a zero result. nonce, exp: the nonce is the recovered signer's and the signature expires. stub: with the recovered key's account holding code that reverts on any call, the same call still succeeds. ok, badsig, badnonce: a valid signature is accepted and the two refusals carry the contract's messages. direct, directok: delegate needs no signature and succeeds from an address that holds code. sigset, dirset, setbody: both functions end in the same internal function, which stores the delegate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (a stored signer): ecr and nonce show the delegator is the recovered address, not a stored key, so the row's issue does not fit and PQ-19 is proposed.
- Ruled out: an ERC-1271 path: stub shows the recovered account is not called on this path.
- Ruled out: the throwaway key: kcode and knonce show it has no code and sent nothing, so ok is a plain valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
