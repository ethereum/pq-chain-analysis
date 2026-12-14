---
id: upgradeblestormsender-8dc7cb38-signed-shortcut-lost
format: 2
title: Multisender holders whose accounts take real code lose signed sends
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct sends still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  name: UpgradebleStormSender
  code: verified
  code_url: https://etherscan.io/address/0x8dc7cb384a7118536dda3ff8f29f505b39032cfa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc693ffc9ab3ea42c254a873a933593c4ea47e16d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to multisend their tokens themselves with multisendToken once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  line: 316
  has: return ecrecover(digest, uint8(v), r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approver
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  lines:
  - 320
  - 323
  has: bytes32 messageHash = hash(msg.sender, timestamp);
  says: the signed message names the caller and an expiry; an expired one recovers nothing
  for:
  - evidence-1
  - what
- id: sig-holder
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  line: 599
  has: address tokenHolder = getApprover(_timestamp, _signature);
  says: the recovered address is the token holder
  for:
  - evidence-1
  - justification
  - what
- id: sig-require
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  line: 602
  has: the signature is invalid or has expired
  says: a zero recovery reverts
  for:
  - what
- id: sig-pull
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  lines:
  - 611
  - 615
  has: tokenHolder,
  says: the holder's approved tokens are pulled by transferFrom
  for:
  - evidence-1
  - what
- id: direct
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  lines:
  - 457
  - 473
  has: msg.sender,
  says: multisendToken pulls the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: no-pause-fn
  selector: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: fee-check
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  lines:
  - 447
  - 450
  has: require(msg.value >= contractFee, "no fee");
  says: a send must pay the fee unless the holder has VIP access
  for:
  - what
- id: fee
  call: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: fee()(uint256)
  is: '1'
  says: the fee is 1 wei at the block
  for:
  - what
- id: setfee
  source: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  file: UpgradebleStormSender.sol
  line: 438
  has: function setFee(uint256 _newStep) public onlyOwner {
  says: only the owner can change the fee
  for:
  - what
- id: owner
  call: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: owner()(address)
  is: '0xc693ffc9ab3ea42c254a873a933593c4ea47e16d'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xc693ffc9ab3ea42c254a873a933593c4ea47e16d'
  is: empty
  says: the owner is an externally owned account
  for:
  - what
- id: owner-live
  nonce: '0xc693ffc9ab3ea42c254a873a933593c4ea47e16d'
  min: 119
  says: the owner has sent transactions
  for:
  - what
- id: init
  call: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: initialized()(bool)
  is: true
  says: the address is initialized itself
  for:
  - notes
- id: no-impl
  call: '0x8dc7cb384a7118536dda3ff8f29f505b39032cfa'
  fn: implementation()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the address points at no implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8dc7cb38, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UpgradebleStormSender: a holder''s ECDSA signature lets another account multisend its approved tokens,
    no ERC-1271; a holder whose account takes real code loses that and keeps direct multisendToken. INFORMATIONAL
    PQ-19; live (no pause; the 1-wei fee is owner-set). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: multisendTokenWithSignature takes the holder from ecrecover (lines 316, 599) with no 1271; multisendToken (457-473) pulls the caller's own tokens; no pause, fee 1 wei, owner live"
  claims: "1c96dd02c1faf6579e43bdfee7c38b3af60b0e75bdd3c6f9a161c03c8580bb27"
related: []
---

## What happens

Token holders multisend their approved tokens themselves, or sign with ECDSA so another caller does it; holders whose accounts take real code lose the signed way, while an EIP-7702 delegation keeps working. The signed path is live: it has no pause, and its 1-wei fee only the owner can change.

## Evidence

- [multisendTokenWithSignature](https://etherscan.io/address/0x8dc7cb384a7118536dda3ff8f29f505b39032cfa#code) takes the holder from an ECDSA recovery of a signature over the caller and an expiry; it never asks the holder's account.
- [multisendToken](https://etherscan.io/address/0x8dc7cb384a7118536dda3ff8f29f505b39032cfa#code) pulls the caller's own approved tokens with no signature.

## Reviewer notes

### Mechanism

getApprover (lines 319-325) returns zero for an expired timestamp, else recovers with ecrecover (line 316) an EIP-712 digest over the caller and the timestamp. multisendTokenWithSignature (line 599) and multisendTokenForBurnersWithSignature (line 563) take that address as the token holder, revert if it is zero, charge the fee against the holder (_checkFee, lines 447-450) and pull the holder's approved tokens with transferFrom (lines 611-615). multisendToken (lines 470-473) and multisendTokenForBurners pull the caller's own tokens with no signature. setFee (line 438) is onlyOwner; fee() is 1 wei at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: an unused implementation: the address is initialized itself (initialized() is true), its owner is set, and its implementation() slot is zero; it is not a proxy.
- Ruled out: a pause: the code has no paused() or pause() selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
