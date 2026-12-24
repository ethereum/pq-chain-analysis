---
id: chfdtoken-2451287d-signed-shortcut-lost
format: 2
title: DeCash CHFD holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; a delegator sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  name: CHFDToken
  project: decash
  code: verified
  code_url: https://etherscan.io/address/0xd12cadc1cdf334338b71a606eebde373ac836662#code
  proxy_of: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to send transfer and approve themselves, instead of signing, before their accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 357
  - 367
  has: ecrecover(
  says: a typed signature must recover with ecrecover to the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-eq
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  line: 366
  has: Invalid typed signature
  says: the call reverts when the recovered address is not the named signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer-sig
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1300
  - 1342
  has: Signature.Dest.transferMany
  says: transferManyViaSignature requires the signature of the account the tokens leave
  for:
  - evidence-1
  - evidence-3
  - what
- id: transfer1-sig
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1231
  - 1267
  has: Signature.Dest.transfer
  says: transferViaSignature requires the signature of the account the tokens leave
  for:
  - what
- id: approve-sig
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1374
  - 1410
  has: Signature.Dest.approve
  says: approveViaSignature requires the signature of the account that grants the allowance
  for:
  - evidence-1
  - what
- id: gate
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  line: 1734
  has: require(_isDelegator(_delegator), "Sender is not a delegator");
  says: the shared check of the signed functions refuses a sender that is not a delegator
  for:
  - evidence-2
  - justification
  - what
- id: gate-sender
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1316
  - 1322
  has: msg.sender,
  says: the signed function passes its own caller as the delegator to check
  for:
  - evidence-2
  - justification
  - what
- id: who-delegator
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  line: 650
  has: return _roleHas("delegator", _address) || _isOwner(_address);
  says: a delegator is an account listed with that role, or the owner
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1136
  - 1144
  has: return _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - whose
- id: direct-approve
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1164
  - 1172
  has: return _approve(msg.sender, _spender, _value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
- id: holder-refused
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  data: '0xbb448a22000000000000000000000000f939355c718725cf1cc5f35d5ecc359dfbbc257700000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000157c00000000000000000000000034806d45674d393e0a0dd30c4a3eb8a2d02402700000000000000000000000000000000000000000000000000000000062beb043cd26cf5d321b748130a3330fc5d20255a2b4ab4432e3b31764dee2808c19e6d700000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a081a1a5a631ee435b68d80148c1a15f7ddc54d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ab5e840000000000000000000000000000000000000000000000000000000000000004160ae5739b6892a553ac3ec77c5928672c164fef462c34972e8485d71ab9af9240f230bb794e8b7498cfeaba607052a1223ea7bfa8e54c3d400d193c3ccc78de91b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf939355c718725cf1cc5f35d5ecc359dfbbc2577'
  reverts_with: Sender is not a delegator
  says: a holder that sends a signed transfer itself is refused as not a delegator
  for:
  - evidence-2
  - what
- id: delegator-passes
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  data: '0xbb448a22000000000000000000000000f939355c718725cf1cc5f35d5ecc359dfbbc257700000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000157c00000000000000000000000034806d45674d393e0a0dd30c4a3eb8a2d02402700000000000000000000000000000000000000000000000000000000062beb043cd26cf5d321b748130a3330fc5d20255a2b4ab4432e3b31764dee2808c19e6d700000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a081a1a5a631ee435b68d80148c1a15f7ddc54d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ab5e840000000000000000000000000000000000000000000000000000000000000004160ae5739b6892a553ac3ec77c5928672c164fef462c34972e8485d71ab9af9240f230bb794e8b7498cfeaba607052a1223ea7bfa8e54c3d400d193c3ccc78de91b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  reverts_with: Request expired
  says: the same call from a listed delegator passes the pause, sender and fee-recipient checks and stops only at
    the old request's deadline
  for:
  - justification
  - what
- id: holder-transfer
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x7a081a1a5a631ee435b68d80148c1a15f7ddc54d'
  - '1'
  from: '0xf939355c718725cf1cc5f35d5ecc359dfbbc2577'
  is: 'true'
  says: the same holder can call transfer directly at the block
  for:
  - action
  - justification
  - what
- id: holder-approve
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x7a081a1a5a631ee435b68d80148c1a15f7ddc54d'
  - '1'
  from: '0xf939355c718725cf1cc5f35d5ecc359dfbbc2577'
  is: 'true'
  says: the same holder can call approve directly at the block
  for:
  - action
  - justification
  - what
- id: holder-balance
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf939355c718725cf1cc5f35d5ecc359dfbbc2577'
  is: '400000000'
  says: the signer of the cited transfer still holds 4,000,000.00 CHFD
  for:
  - evidence-3
  - whose
- id: holder-not-delegator
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isDelegator(address)(bool)
  args:
  - '0xf939355c718725cf1cc5f35d5ecc359dfbbc2577'
  is: 'false'
  says: that holder is not a delegator
  for:
  - notes
- id: d1-delegator
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isDelegator(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'true'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 passes the delegator check
  for:
  - evidence-3
- id: d1-balance
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: '0'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 holds no CHFD at the block
  for:
  - notes
- id: d2-delegator
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isDelegator(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'true'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 passes the delegator check
  for:
  - notes
- id: d2-balance
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: '0'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 holds no CHFD at the block
  for:
  - notes
- id: safe-delegator
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isDelegator(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf passes the delegator check
  for:
  - notes
- id: safe-balance
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: '0'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf holds no CHFD at the block
  for:
  - notes
- id: not-paused
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: name
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: name()(string)
  args: []
  is: DeCash CHFD
  says: the token calls itself DeCash CHFD
  for:
  - project
  - what
- id: supply
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: totalSupply()(uint256)
  args: []
  is: '411795701'
  says: 4,117,957.01 CHFD exist, in units of two decimals
  for:
  - whose
- id: decimals
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: decimals()(uint8)
  args: []
  is: '2'
  says: the token has two decimals
  for:
  - notes
- id: signed-tx
  tx: '0xd722f8f628e81e873aefb6aa3aff1f419f9bcdd13bb55a8fb0ecbc51ea1656ba'
  to: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  ok: true
  says: a signed transfer sent to this token in block 15,049,488 succeeded
  for:
  - evidence-3
- id: owner
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isOwner(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: the owner role is held by 0x4eae...57cf
  for:
  - notes
- id: owner-quorum
  call: '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a multisig that needs two approvals
  for:
  - notes
- id: add-role
  source: '0xe6d349aa5305221a5280bc0522f3db6efe21a7c8'
  file: CHFDRole.sol
  lines:
  - 447
  - 475
  has: onlySuperUser
  says: addRole, which lists delegators, is open to the owner or an admin
  for:
  - notes
- id: role-live
  call: '0x96ef11f704044ed3e0b6fb40276c118f419df531'
  fn: getAddress(bytes32)(address)
  args:
  - '0xbf7fd9264e5cad6f8219f196afd8baaf320e98bf4253efbc6fed2308346c363d'
  is: '0xe6d349aa5305221a5280bc0522f3db6efe21a7c8'
  says: the role contract in use is 0xe6d3...a7c8
  for:
  - notes
- id: proxy-upgrade
  source: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  file: CHFDProxy.sol
  lines:
  - 757
  - 764
  has: onlyLatestContract("upgrade", msg.sender)
  says: the proxy takes a new implementation from the registered upgrade contract
  for:
  - upgradeable
- id: upgrade-token
  source: '0x3c8eb573e0ac7a44799651135302853101cb111a'
  file: CHFDUpgrade.sol
  lines:
  - 472
  - 543
  has: proxy.upgrade(_contractAddress);
  says: upgradeContract replaces the token's implementation
  for:
  - upgradeable
- id: upgrade-gate
  source: '0x3c8eb573e0ac7a44799651135302853101cb111a'
  file: CHFDUpgrade.sol
  lines:
  - 477
  - 481
  has: onlySuperUser
  says: upgradeContract is open to the owner or an admin
  for:
  - upgradeable
- id: upgrade-live
  call: '0x96ef11f704044ed3e0b6fb40276c118f419df531'
  fn: getAddress(bytes32)(address)
  args:
  - '0x645b2cdbbead8cf0e06852a5f03c9da965f6979a48e2e9a268babb9661c022c5'
  is: '0x3c8eb573e0ac7a44799651135302853101cb111a'
  says: the upgrade contract in use is 0x3c8e...111a
  for:
  - upgradeable
- id: project
  source: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  file: CHFDProxy.sol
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
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  lines:
  - 1460
  - 1477
  has: _signer,
  says: transferFromViaSignature requires the signature of _signer, not of _from whose tokens move
  for:
  - evidence-1
- id: fee-line
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  line: 1274
  has: _addBalance(_feeRecipient, _fee);
  says: the fee goes to the fee recipient named in the signer's request, not to the sender
  for:
  - justification
  - what
- id: fee-gate
  source: '0xd12cadc1cdf334338b71a606eebde373ac836662'
  file: CHFDToken.sol
  line: 1735
  has: require(_isFeeRecipient(_feeRecipient), "Invalid fee recipient");
  says: the fee recipient named in the request must be a listed fee recipient
  for:
  - justification
  - what
- id: d1-fee
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'false'
  says: delegator 0x5f13...6b06 is not a fee recipient at the block
  for:
  - justification
  - what
- id: d2-fee
  call: '0x2451287d7bd2fad463095235ac706dfda2bcd69d'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'false'
  says: delegator 0xa5fe...cd93 is not a fee recipient at the block
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2451287d, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''that a delegator or the owner sends'' states use that is shown only for one delegator
    transfer; write ''that only a delegator or the owner can send'' (rule 25).; action: it must start with a verb
    (AGENTS.md, rule 14); write ''Tell holders, before their accounts take real code, to send transfer and approve
    themselves instead of signing.'' (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeCash CHFD: signed transfers and approvals that only a delegator or the owner can send; no-vouch.
    The refuter''s wording points are taken, and the sibling''s: one function takes the spender''s signature.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DeCash CHFD: signed transfers and approvals that only a delegator or the owner can send; no-vouch. The refuter's wording points are taken, and the sibl"
  claims: "12d5f8633de937e7528a94c01c660cdb6469911748804da27321c5c790bc1c46"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: a delegator or the owner sends and earns nothing, the fee goes to the fee recipient the signer names; no-vouch stays; checks ok on node"
  claims: "d149bbabb2c9c4fe7f863ae69ebf95c8f9f0681c9c91149d2b9f0f4b86942d11"
related: []
---

## What happens

DeCash CHFD holders can sign transfers and approvals that only a delegator or the owner can send. The sender earns nothing: the fee goes to the fee recipient the signer names. Once a holder's account takes real code, its signatures fail; direct calls and delegations keep working. The path is open.

## Evidence

- [The token's code](https://etherscan.io/address/0xd12cadc1cdf334338b71a606eebde373ac836662#code) accepts a signed transfer or approval only if the signature recovers to the named signer: the holder or, for a transfer by allowance, the approved spender.
- [The same code](https://etherscan.io/address/0xd12cadc1cdf334338b71a606eebde373ac836662#code) refuses a signed request from a sender that is neither a listed delegator nor the owner.
- [A signed transfer](https://etherscan.io/tx/0xd722f8f628e81e873aefb6aa3aff1f419f9bcdd13bb55a8fb0ecbc51ea1656ba) sent by a delegator succeeded; its signer still holds CHFD.

## Reviewer notes

### Mechanism

The proxy runs the token code at 0xd12c...6662 and keeps balances and roles in a separate storage contract, 0x96ef...f531. transferViaSignature, transferManyViaSignature, approveViaSignature and transferFromViaSignature (lines 1231-1491) first call _validateViaSignatureParams (1726-1738): not paused, sender is a delegator, fee recipient is listed, deadline and signature id are good. They then call Signature.requireSignature (from line 357), which compares ecrecover with the named signer in three message formats and has no ERC-1271 path. _isDelegator (650) accepts an account with the delegator role or the owner. addRole on the role contract 0xe6d3...a7c8 names delegators and is open to the owner or an admin. The owner is a 2-approval multisig, 0x4eae8803e70278db26cb8596ba72a7a1838057cf; it or an admin can also upgrade the token through 0x3c8e...111a. Delegators read at the block: 0x5f13...6b06, 0xa5fe...cd93 and the owner; none holds CHFD. The full list of delegators and admins was not read. A holder without that role cannot send the checking call, so it cannot run its own wallet code first. A delegator or the owner sends the call and earns nothing: the fee goes to the fee recipient the signer names, which must be listed (checks gate, gate-sender, fee-line, fee-gate); the two delegators other than the owner are not fee recipients (checks d1-fee, d2-fee). Under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. transfer, transferMany, approve and transferFrom do the same acts from the caller's own account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: requireSignature compares only ecrecover results.
- Ruled out: a holder that sends its own signed request: the cited call sent from its signer reverts with "Sender is not a delegator"; a delegator that also holds CHFD could, but the three delegators read hold none.
- Stays no-vouch: a delegator or the owner sends and earns nothing; the fee goes to the fee recipient the signer names, and the two delegators other than the owner are not fee recipients (checks gate, fee-line, fee-gate, d1-fee, d2-fee).
- Ruled out: a closed path: the token is not paused, and the cited call from a delegator stops only at its old deadline.
- Ruled out: locked funds: transfer and approve called by the same holder return true at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left, so nothing fails with nobody migrating.
- Ruled out: a second signature issue: the mint approvals are counted from callers, not from signatures.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: a delegator sends and earns nothing, and the fee goes to the recipient the signer names; stays no-vouch.
