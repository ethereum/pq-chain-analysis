---
id: decashtoken-4a33e012-signed-shortcut-lost
format: 2
title: DeCash GBPD holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the delegator sends and its side is paid a fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  name: DeCashToken
  project: decash
  code: verified
  code_url: https://etherscan.io/address/0x5496fa28a401fa46a8da9deb9bad2531c4244939#code
  proxy_of: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to send transfer and approve themselves, instead of signing, before their accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 357
  - 367
  has: ecrecover(
  says: a typed signature must recover with ecrecover to the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-personal
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 368
  - 398
  has: ecrecover(
  says: a personal signature must recover with ecrecover to the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-hex
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 399
  - 430
  has: ecrecover(
  says: the third format must recover with ecrecover to the named signer too
  for:
  - evidence-1
  - justification
  - what
- id: transfer-sig
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1231
  - 1267
  has: Signature.Dest.transfer
  says: transferViaSignature requires the signature of the account the tokens leave
  for:
  - evidence-1
  - what
- id: approve-sig
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1374
  - 1410
  has: Signature.Dest.approve
  says: approveViaSignature requires the signature of the account that grants the allowance
  for:
  - evidence-1
  - what
- id: gate
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  line: 1734
  has: require(_isDelegator(_delegator), "Sender is not a delegator");
  says: the shared check of the signed functions refuses a sender that is not a delegator
  for:
  - evidence-2
  - what
- id: gate-sender
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1242
  - 1248
  has: msg.sender,
  says: transferViaSignature passes its own caller as the delegator to check
  for:
  - evidence-2
  - what
- id: gate-sender-approve
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1385
  - 1391
  has: msg.sender,
  says: approveViaSignature passes its own caller as the delegator to check
  for:
  - evidence-2
  - what
- id: who-delegator
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  line: 650
  has: return _roleHas("delegator", _address) || _isOwner(_address);
  says: a delegator is an account listed with that role, or the owner
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1136
  - 1144
  has: return _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: direct-approve
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1164
  - 1172
  has: return _approve(msg.sender, _spender, _value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: signer-refused
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  data: '0xd7841c040000000000000000000000007be0d56525d0c1ce0b204c7cf8586387ef2ec636000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cf00000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a5ab9a836119a94e3f9b82cbec4cb11bc8f4a69a88ffe0c25adc077e69f7a6027f843d10c31d4c11523319dc24dd357bca7962220c4191b8f8b1d2b12334e7261b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7be0d56525d0c1ce0b204c7cf8586387ef2ec636'
  reverts_with: Sender is not a delegator
  says: a signer that sends its own valid signed approval is refused as not a delegator
  for:
  - evidence-2
  - what
- id: signer-refused-transfer
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  data: '0x43c086630000000000000000000000007be0d56525d0c1ce0b204c7cf8586387ef2ec636000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cf00000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041c29dce2cc9aafbdc9f0bf78653bb61c93fad1aab28a5d3204a8631eb08787ecc6db0947f6f0c9cdc3f1a0f4a229728ae9c3286cf530856f21cb2d068b4ff7c961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7be0d56525d0c1ce0b204c7cf8586387ef2ec636'
  reverts_with: Sender is not a delegator
  says: a signer that sends its own valid signed transfer is refused as not a delegator
  for:
  - evidence-2
  - what
- id: delegator-passes
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  data: '0xd7841c040000000000000000000000007be0d56525d0c1ce0b204c7cf8586387ef2ec636000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cf00000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a5ab9a836119a94e3f9b82cbec4cb11bc8f4a69a88ffe0c25adc077e69f7a6027f843d10c31d4c11523319dc24dd357bca7962220c4191b8f8b1d2b12334e7261b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 0x
  says: the same signed approval sent by a listed delegator succeeds at the block
  for:
  - what
- id: delegator-passes-transfer
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  data: '0x43c086630000000000000000000000007be0d56525d0c1ce0b204c7cf8586387ef2ec636000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cf00000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041c29dce2cc9aafbdc9f0bf78653bb61c93fad1aab28a5d3204a8631eb08787ecc6db0947f6f0c9cdc3f1a0f4a229728ae9c3286cf530856f21cb2d068b4ff7c961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 0x
  says: a signed transfer of zero tokens sent by a listed delegator succeeds at the block
  for:
  - what
- id: mismatch
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  data: '0xd7841c040000000000000000000000007be0d56525d0c1ce0b204c7cf8586387ef2ec636000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cf00000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041c6768836a0f8aca1b35ee8e21ffa598a815b7a4017659e8bdf589f615218345c2b7ab52fed1d0f41118c7e350bdc876cedb909419cf2acaf9cdbd9bc08342b151b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  reverts_with: Invalid personal signature
  says: the same approval is refused when the recovered address is not the named signer
  for:
  - evidence-1
  - what
- id: signer-approve
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  is: 'true'
  says: an account with no role can call approve directly at the block
  from: '0x7be0d56525d0c1ce0b204c7cf8586387ef2ec636'
  for:
  - action
  - justification
  - what
- id: signer-transfer
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  is: 'true'
  says: an account with no role can call transfer directly at the block (zero tokens, as none exist)
  from: '0x7be0d56525d0c1ce0b204c7cf8586387ef2ec636'
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - evidence-3
  - what
- id: supply
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no GBPD exists at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: name()(string)
  args: []
  is: DeCash GBPD
  says: the token calls itself DeCash GBPD
  for:
  - project
  - what
- id: proxy-live
  call: '0x86dfb4f91ee414c0e85b14d44b7582b2f5bc0d8d'
  fn: getAddress(bytes32)(address)
  args:
  - '0xda3b5dcf09ed0abbcf53eaac9cb02a701252a5842c58f197c1c1e67ed7a4928d'
  is: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  says: the token's registry names this address as the proxy in use
  for:
  - evidence-3
- id: storage-link
  storage: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  slot: '0x0'
  is: '0x000000000000000000000086dfb4f91ee414c0e85b14d44b7582b2f5bc0d8d01'
  says: this address keeps its balances and roles in 0x86df...0d8d
  for:
  - notes
- id: mint
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1196
  - 1211
  has: onlySuperUser
  says: mint is open to the owner or an admin, so tokens can be issued later
  for:
  - evidence-3
- id: owner
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: isOwner(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: the owner role is held by 0x4eae...57cf
  for:
  - evidence-3
- id: owner-mint
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: mint(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  is: 'true'
  says: the owner can mint at the block
  from: '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  for:
  - evidence-3
- id: owner-quorum
  call: '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a multisig that needs two approvals
  for:
  - notes
- id: d1-delegator
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: isDelegator(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'true'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 passes the delegator check
  for:
  - notes
- id: d2-delegator
  call: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  fn: isDelegator(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'true'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 passes the delegator check
  for:
  - notes
- id: add-role
  source: '0x8f3906fd471b4fd49b88f420a516a90eacc513cc'
  file: DeCashRole.sol
  lines:
  - 447
  - 475
  has: onlySuperUser
  says: addRole, which lists delegators, is open to the owner or an admin
  for:
  - notes
- id: role-live
  call: '0x86dfb4f91ee414c0e85b14d44b7582b2f5bc0d8d'
  fn: getAddress(bytes32)(address)
  args:
  - '0xbf7fd9264e5cad6f8219f196afd8baaf320e98bf4253efbc6fed2308346c363d'
  is: '0x8f3906fd471b4fd49b88f420a516a90eacc513cc'
  says: the role contract in use is 0x8f39...13cc
  for:
  - notes
- id: proxy-upgrade
  source: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  file: DeCashProxy.sol
  lines:
  - 757
  - 764
  has: onlyLatestContract("upgrade", msg.sender)
  says: the proxy takes a new implementation from the registered upgrade contract
  for:
  - upgradeable
- id: upgrade-token
  source: '0xd688ea9aa54b5c383134e72b8b456ffa8cce8497'
  file: DeCashUpgrade.sol
  lines:
  - 472
  - 543
  has: proxy.upgrade(_contractAddress);
  says: upgradeContract replaces the token's implementation
  for:
  - upgradeable
- id: upgrade-gate
  source: '0xd688ea9aa54b5c383134e72b8b456ffa8cce8497'
  file: DeCashUpgrade.sol
  lines:
  - 477
  - 481
  has: onlySuperUser
  says: upgradeContract is open to the owner or an admin
  for:
  - upgradeable
- id: upgrade-live
  call: '0x86dfb4f91ee414c0e85b14d44b7582b2f5bc0d8d'
  fn: getAddress(bytes32)(address)
  args:
  - '0x645b2cdbbead8cf0e06852a5f03c9da965f6979a48e2e9a268babb9661c022c5'
  is: '0xd688ea9aa54b5c383134e72b8b456ffa8cce8497'
  says: the upgrade contract in use is 0xd688...8497
  for:
  - upgradeable
- id: project
  source: '0x4a33e0123e59a5874955b469ab2c0b626bbf3670'
  file: DeCashProxy.sol
  line: 4
  has: github.com/DeCash-Official/smart-contracts
  says: the verified source names DeCash's own repository
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - justification
  - what
- id: from-sig
  source: '0x5496fa28a401fa46a8da9deb9bad2531c4244939'
  file: DeCashToken.sol
  lines:
  - 1460
  - 1477
  has: _signer,
  says: transferFromViaSignature requires the signature of _signer, not of _from whose tokens move
  for:
  - evidence-1
- id: "pays"
  source: "0x5496fa28a401fa46a8da9deb9bad2531c4244939"
  file: "DeCashToken.sol"
  line: 1274
  has: "_addBalance(_feeRecipient, _fee);"
  says: "the signed fee goes to the fee recipient"
  for:
  - what
  - justification
- id: "listed"
  source: "0x5496fa28a401fa46a8da9deb9bad2531c4244939"
  file: "DeCashToken.sol"
  line: 1735
  has: "require(_isFeeRecipient(_feeRecipient), \"Invalid fee recipient\");"
  says: "that recipient must be on the list DeCash keeps"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a33e012, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: ''accepts a signed transfer or approval only if the signature recovers to the holder''
    is false for transferFromViaSignature (lines 1440-1491), which takes the approved spender''s signature; say
    ''only if the signature recovers to the named signer: the holder, or an approved spender for a transfer from
    another account'' (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeCash GBPD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch.
    Evidence corrected as the refuter asked: one function takes the spender''s signature.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DeCash GBPD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch. Evidence corrected as the refuter asked: one fun"
  claims: "30ae3b005749987f13922f745e24e07af7368623d1102222b067707af33a2f1f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the delegator sends the call and its side is paid a fee, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The delegator sends the call and its side is paid a fee, so by the sender ruling it can call the holder's wallet first: covered."
  claims: "d9e201dda2a0aa62f5c8678927a0d028a3243c17bbeb2e2f54ba3aa759c17962"
related: []
---

## What happens

DeCash GBPD lets holders sign transfers and approvals that only a listed delegator or the owner can send. The code pays the signed fee to a recipient DeCash lists, so that side loses if the signature fails and can call the holder's wallet first. No GBPD exists today; direct calls work.

## Evidence

- [The token's code](https://etherscan.io/address/0x5496fa28a401fa46a8da9deb9bad2531c4244939#code) accepts a signed transfer or approval only if the signature recovers to the named signer: the holder or, for a transfer by allowance, the approved spender.
- [The same code](https://etherscan.io/address/0x5496fa28a401fa46a8da9deb9bad2531c4244939#code) refuses a signed request from a sender that is neither a listed delegator nor the owner.
- [The token](https://etherscan.io/address/0x4a33e0123e59a5874955b469ab2c0b626bbf3670) is not paused and its supply is zero; its owner or an admin can still issue tokens.

## Reviewer notes

### Mechanism

The proxy runs the token code at 0x5496...4939 and keeps balances and roles in 0x86df...0d8d, whose registry names this address as the proxy in use. The four ViaSignature functions (lines 1231-1491) first call _validateViaSignatureParams (1726-1738): not paused, sender is a delegator, fee recipient is listed, deadline and signature id are good. They then call Signature.requireSignature (322-431), which compares ecrecover with the named signer in three formats and has no ERC-1271 path. _isDelegator (650) accepts the delegator role or the owner. addRole on 0x8f39...13cc names delegators and is open to the owner or an admin. The owner is a 2-approval multisig, 0x4eae...57cf; it or an admin can mint, and can upgrade the token through 0xd688...8497. Delegators read at the block: 0x5f13...6b06, 0xa5fe...cd93 and the owner. The full list of delegators and admins was not read. A holder without that role cannot send the checking call, so it cannot run its own wallet code first: that is why the card is unfixed. A holder that is itself a delegator could. transfer, transferMany, approve and transferFrom do the same acts from the caller's own account. The delegator sends the call and its side is paid a fee, so it loses by a failure and can call the holder's wallet first, whose code vouches. No signed call was ever sent here (XATU), so no fee was ever waived.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: requireSignature compares only ecrecover results.
- Ruled out: a signer that sends its own request: a valid approval and a valid zero transfer, signed with a throwaway test key, revert with "Sender is not a delegator" from the signer and succeed from a delegator.
- Ruled out: a closed path: the token is not paused and both signed calls succeed from a delegator. With no supply, a signed transfer of more than zero needs tokens to be issued first.
- Ruled out: a retired copy: the token's own registry still names this address as its proxy.
- Ruled out: locked funds: none exist, and transfer and approve need no signature.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left, so nothing fails with nobody migrating.
- Ruled out: a second signature issue: mint approvals are counted from callers, not from signatures.
- Ruled out: past use: an explorer's list shows five transactions for this address, its deployment and four set-up calls, none with a holder's signature; this is a lead, not a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
