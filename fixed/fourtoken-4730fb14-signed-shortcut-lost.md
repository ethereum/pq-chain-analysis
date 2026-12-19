---
id: fourtoken-4730fb14-signed-shortcut-lost
format: 2
title: FOUR holders whose accounts take real code lose pre-signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses signed transfers by moving its account to real code; direct transfers keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  name: FourToken
  label: '4thTech: FOUR Token'
  code: verified
  code_url: https://etherscan.io/address/0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4ec155995211c8639375ae3106187bff3ff5db46'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Tell holders to send FOUR by direct transfer, not pre-signed transfers, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 553
  has: return _signer == ecrecover(
  says: isValidSignature accepts a signature only when ecrecover returns the named sender; it asks no contract
  for:
  - evidence-1
  - justification
  - what
- id: signed-one
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 428
  has: require(isValidSignature(_from, calcHash, _v, _r, _s));
  says: transferPreSigned moves the sender's tokens only with the sender's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 441
  has: balances[msg.sender] = balances[msg.sender].add(_fee);
  says: whoever submits the signed transfer receives the fee
  for:
  - what
- id: signed-many
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 500
  has: require(isValidSignature(_from, calcHash, _v, _r, _s));
  says: transferPreSignedMany uses the same ECDSA check
  for:
  - evidence-1
- id: bulk
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 473
  has: transferPreSigned(_from[i],
  says: transferPreSignedBulk settles each entry through transferPreSigned
  for:
  - evidence-1
- id: direct
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 145
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own balance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-guard
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 362
  has: function transfer(address _to, uint256 _value) public whenNotPaused returns (bool) {
  says: the direct transfer stops while the token is paused
  for:
  - evidence-2
  - what
- id: pause-guard
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 582
  has: bytes32 _s) public whenNotPaused returns (bool) {
  says: the signed transfer stops while the token is paused
  for:
  - evidence-2
  - what
- id: pause-setter
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  lines:
  - 339
  - 350
  has: function unpause() onlyOwner whenPaused public {
  says: only the owner pauses and unpauses the token
  for:
  - evidence-2
  - what
- id: symbol
  source: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  file: FourToken.sol
  line: 613
  has: string public symbol = 'FOUR';
  says: the token's symbol is FOUR
  for:
  - what
- id: no-1271
  selector: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: has-presigned
  selector: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  fn: transferPreSigned(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed transfer
  for:
  - evidence-1
- id: paused
  call: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block, so the signed and direct paths are live
  for:
  - what
- id: owner
  call: '0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0'
  fn: owner()(address)
  is: '0x4ec155995211c8639375ae3106187bff3ff5db46'
  says: this account is the owner, who can pause and unpause
  for:
  - what
- id: owner-code
  code: '0x4ec155995211c8639375ae3106187bff3ff5db46'
  is: empty
  says: the owner is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4730fb14, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): FOUR holders whose accounts take real code
    lose pre-signed transfers. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (FourToken.sol:552-559) is ecrecover only, no 1271 selector; transfer (140-150, 362) is the direct twin; paused() false and owner an EOA at the block"
  claims: "35b91711ea38b4a990707511dd8f1beb5d9c19ac0939e171dcdefb0b369aff4e"
related: []
---

## What happens

The FOUR token lets anyone settle a holder's transfer, for a fee, with the holder's ECDSA signature. A holder whose account takes real code loses this; a direct transfer still works, as does an EIP-7702 delegation. Transfers are not paused at the block; the owner can pause them.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0#code) and its batch forms accept a signature only if it recovers to the sender; no ERC-1271 path.
- [transfer](https://etherscan.io/address/0x4730fb1463a6f1f44aeb45f6c5c422427f37f4d0#code) moves the caller's own tokens with no signature; both paths stop while the owner pauses the token.

## Reviewer notes

### Mechanism

transferPreSigned (lines 416-447) hashes (0, this, from, to, value, fee, nonce), requires isValidSignature(from, hash, v, r, s) (line 428), a balance covering value plus fee, and an unused hash; it then moves value to the recipient and the fee to msg.sender. transferPreSignedMany (lines 487-522) does the same for many recipients with one signature (line 500); transferPreSignedBulk (lines 455-484) loops over transferPreSigned. isValidSignature (lines 552-559) compares from with ecrecover of the eth_sign-prefixed hash and nothing else. The overrides in PausableSignedTransferToken (lines 575-606) add whenNotPaused. The direct twin is BaseToken.transfer (lines 140-150), also whenNotPaused through PausableToken (line 362); approve and transferFrom stay open too. pause and unpause (lines 339-350) are onlyOwner; transferOwnership (lines 35-39) moves the owner role. The constructor starts the token paused (line 621).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidSignature (lines 552-559) only compares the ecrecover result, and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a rated issue: no fixed gas is given to the precompile (ecrecover is a plain Solidity call), and the signature is checked in the same call that uses it, so nobody relies on it earlier.
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the named sender, and that sender keeps the direct transfer, so it is a signed shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
