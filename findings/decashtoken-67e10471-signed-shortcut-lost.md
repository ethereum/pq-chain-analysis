---
id: decashtoken-67e10471-signed-shortcut-lost
format: 2
title: DeCash USDD holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; a delegator sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  name: DeCashToken
  project: decash
  code: verified
  code_url: https://etherscan.io/address/0x5a574642f95d58d008e7b95fb372ced3681b9509#code
  proxy_of: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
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
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 361
  - 371
  has: ecrecover(
  says: a typed signature must recover with ecrecover to the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-eq
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  line: 370
  has: Invalid typed signature
  says: the call reverts when the recovered address is not the named signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer-sig
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1304
  - 1346
  has: Signature.Dest.transferMany
  says: transferManyViaSignature requires the signature of the account the tokens leave
  for:
  - evidence-1
  - evidence-3
  - what
- id: transfer1-sig
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1235
  - 1271
  has: Signature.Dest.transfer
  says: transferViaSignature requires the signature of the account the tokens leave
  for:
  - what
- id: approve-sig
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1378
  - 1414
  has: Signature.Dest.approve
  says: approveViaSignature requires the signature of the account that grants the allowance
  for:
  - evidence-1
  - what
- id: gate
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  line: 1738
  has: require(_isDelegator(_delegator), "Sender is not a delegator");
  says: the shared check of the signed functions refuses a sender that is not a delegator
  for:
  - evidence-2
  - justification
  - what
- id: gate-sender
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1320
  - 1326
  has: msg.sender,
  says: the signed function passes its own caller as the delegator to check
  for:
  - evidence-2
  - justification
  - what
- id: who-delegator
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  line: 654
  has: return _roleHas("delegator", _address) || _isOwner(_address);
  says: a delegator is an account listed with that role, or the owner
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1140
  - 1148
  has: return _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - whose
- id: direct-approve
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1168
  - 1176
  has: return _approve(msg.sender, _spender, _value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
- id: holder-refused
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  data: '0xbb448a22000000000000000000000000d165cb55f386f498749b582e9f302e5eeb9d339600000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000177000000000000000000000000034806d45674d393e0a0dd30c4a3eb8a2d02402700000000000000000000000000000000000000000000000000000000060a51e91d6d83bd401b3b31d77aa9b04d7988077fe95d20ccb508fb9c38ad446b6afc7ce00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f8d2e11e4e036907d9ed4d437ef893eacd61ba4600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000416d5c79818e8e81e553a6b1251df27fda021aafe2e8755dd3f74adcfd5852d0e2661267f53e2b3dd5e3194e8c48ff7f573d27366ea6ec8be7014ef69b3c9fbdf61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd165cb55f386f498749b582e9f302e5eeb9d3396'
  reverts_with: Sender is not a delegator
  says: a holder that sends a signed transfer itself is refused as not a delegator
  for:
  - evidence-2
  - what
- id: delegator-passes
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  data: '0xbb448a22000000000000000000000000d165cb55f386f498749b582e9f302e5eeb9d339600000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000177000000000000000000000000034806d45674d393e0a0dd30c4a3eb8a2d02402700000000000000000000000000000000000000000000000000000000060a51e91d6d83bd401b3b31d77aa9b04d7988077fe95d20ccb508fb9c38ad446b6afc7ce00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f8d2e11e4e036907d9ed4d437ef893eacd61ba4600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000416d5c79818e8e81e553a6b1251df27fda021aafe2e8755dd3f74adcfd5852d0e2661267f53e2b3dd5e3194e8c48ff7f573d27366ea6ec8be7014ef69b3c9fbdf61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  reverts_with: Request expired
  says: the same call from a listed delegator passes the pause, sender and fee-recipient checks and stops only at
    the old request's deadline
  for:
  - justification
  - what
- id: holder-transfer
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xf8d2e11e4e036907d9ed4d437ef893eacd61ba46'
  - '1'
  from: '0xd165cb55f386f498749b582e9f302e5eeb9d3396'
  is: 'true'
  says: the same holder can call transfer directly at the block
  for:
  - action
  - justification
  - what
- id: holder-approve
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: approve(address,uint256)(bool)
  args:
  - '0xf8d2e11e4e036907d9ed4d437ef893eacd61ba46'
  - '1'
  from: '0xd165cb55f386f498749b582e9f302e5eeb9d3396'
  is: 'true'
  says: the same holder can call approve directly at the block
  for:
  - action
  - justification
  - what
- id: holder-balance
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd165cb55f386f498749b582e9f302e5eeb9d3396'
  is: '28000'
  says: the signer of the cited transfer still holds 280.00 USDD
  for:
  - evidence-3
  - whose
- id: holder-not-delegator
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isDelegator(address)(bool)
  args:
  - '0xd165cb55f386f498749b582e9f302e5eeb9d3396'
  is: 'false'
  says: that holder is not a delegator
  for:
  - notes
- id: d1-delegator
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isDelegator(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'true'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 passes the delegator check
  for:
  - evidence-3
- id: d1-balance
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: '0'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 holds no USDD at the block
  for:
  - notes
- id: d2-delegator
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isDelegator(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'true'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 passes the delegator check
  for:
  - notes
- id: d2-balance
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: '0'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 holds no USDD at the block
  for:
  - notes
- id: safe-delegator
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isDelegator(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf passes the delegator check
  for:
  - notes
- id: safe-balance
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: '0'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf holds no USDD at the block
  for:
  - notes
- id: not-paused
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: name
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: name()(string)
  args: []
  is: DeCash USDD
  says: the token calls itself DeCash USDD
  for:
  - project
  - what
- id: supply
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: totalSupply()(uint256)
  args: []
  is: '5161539000'
  says: 51,615,390.00 USDD exist, in units of two decimals
  for:
  - whose
- id: decimals
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: decimals()(uint8)
  args: []
  is: '2'
  says: the token has two decimals
  for:
  - notes
- id: signed-tx
  tx: '0x26a411d67b26cd1fdaefbc008c357f12dd6ffbd385c9bf3ea7f219d0eeabff71'
  to: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  ok: true
  says: a signed transfer sent to this token in block 12,458,941 succeeded
  for:
  - evidence-3
- id: owner
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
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
  source: '0x838c9450197deb0112c514137145017b1a3ef874'
  file: DeCashRole.sol
  lines:
  - 451
  - 479
  has: onlySuperUser
  says: addRole, which lists delegators, is open to the owner or an admin
  for:
  - notes
- id: role-live
  call: '0xdea69ca3cde4107955e063b1b54b31c602e05355'
  fn: getAddress(bytes32)(address)
  args:
  - '0xbf7fd9264e5cad6f8219f196afd8baaf320e98bf4253efbc6fed2308346c363d'
  is: '0x838c9450197deb0112c514137145017b1a3ef874'
  says: the role contract in use is 0x838c...f874
  for:
  - notes
- id: storage
  storage: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  slot: '0x0'
  is: '0x0000000000000000000000dea69ca3cde4107955e063b1b54b31c602e0535501'
  says: the token's storage contract is 0xdea6...5355
  for:
  - notes
- id: proxy-live
  call: '0xdea69ca3cde4107955e063b1b54b31c602e05355'
  fn: getAddress(bytes32)(address)
  args:
  - '0xda3b5dcf09ed0abbcf53eaac9cb02a701252a5842c58f197c1c1e67ed7a4928d'
  is: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  says: this address is the registered proxy, which the token code requires
  for:
  - notes
- id: proxy-upgrade
  source: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  file: DeCashProxy.sol
  lines:
  - 761
  - 768
  has: onlyLatestContract("upgrade", msg.sender)
  says: the proxy takes a new implementation from the registered upgrade contract
  for:
  - upgradeable
- id: upgrade-token
  source: '0xde18ab7adfc6ec541dbb3adec90a0eacb9137485'
  file: DeCashUpgrade.sol
  lines:
  - 476
  - 547
  has: proxy.upgrade(_contractAddress);
  says: upgradeContract replaces the token's implementation
  for:
  - upgradeable
- id: upgrade-gate
  source: '0xde18ab7adfc6ec541dbb3adec90a0eacb9137485'
  file: DeCashUpgrade.sol
  lines:
  - 481
  - 485
  has: onlySuperUser
  says: upgradeContract is open to the owner or an admin
  for:
  - upgradeable
- id: upgrade-live
  call: '0xdea69ca3cde4107955e063b1b54b31c602e05355'
  fn: getAddress(bytes32)(address)
  args:
  - '0x645b2cdbbead8cf0e06852a5f03c9da965f6979a48e2e9a268babb9661c022c5'
  is: '0xde18ab7adfc6ec541dbb3adec90a0eacb9137485'
  says: the upgrade contract in use is 0xde18...7485
  for:
  - upgradeable
- id: project
  source: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  file: DeCashProxy.sol
  line: 8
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
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  lines:
  - 1464
  - 1481
  has: _signer,
  says: transferFromViaSignature requires the signature of _signer, not of _from whose tokens move
  for:
  - evidence-1
- id: fee-line
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  line: 1278
  has: _addBalance(_feeRecipient, _fee);
  says: the fee goes to the fee recipient named in the signer's request, not to the sender
  for:
  - justification
  - what
- id: fee-gate
  source: '0x5a574642f95d58d008e7b95fb372ced3681b9509'
  file: DeCashToken.sol
  line: 1739
  has: require(_isFeeRecipient(_feeRecipient), "Invalid fee recipient");
  says: the fee recipient named in the request must be a listed fee recipient
  for:
  - justification
  - what
- id: d1-fee
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'false'
  says: delegator 0x5f13...6b06 is not a fee recipient at the block
  for:
  - justification
  - what
- id: d2-fee
  call: '0x67e1047187d72e164f98ba644883bfe6f3c080ab'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'false'
  says: delegator 0xa5fe...cd93 is not a fee recipient at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67e10471, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeCash USDD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch.
    The refuter agreed; evidence says that one function takes the spender''s signature.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DeCash USDD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch. The refuter agreed; evidence says that one funct"
  claims: "a8584592ba7f3db4c961a19b7cba34a1d1112366705fe50c1555d2b77ee8041c"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: a delegator or the owner sends and earns nothing, the fee goes to the fee recipient the signer names; no-vouch stays; checks ok on node"
  claims: "1e71b098732ef63855e73eb3946cad0bcc577ae518b54d24547370feffa40f99"
related: []
---

## What happens

DeCash USDD holders can sign transfers and approvals that only a delegator or the owner can send. The sender earns nothing: the fee goes to the fee recipient the signer names. Once a holder's account takes real code, its signatures fail; direct calls and delegations keep working. The path is open.

## Evidence

- [The token's code](https://etherscan.io/address/0x5a574642f95d58d008e7b95fb372ced3681b9509#code) accepts a signed transfer or approval only if the signature recovers to the named signer: the holder or, for a transfer by allowance, the approved spender.
- [The same code](https://etherscan.io/address/0x5a574642f95d58d008e7b95fb372ced3681b9509#code) refuses a signed request from a sender that is neither a listed delegator nor the owner.
- [A signed transfer](https://etherscan.io/tx/0x26a411d67b26cd1fdaefbc008c357f12dd6ffbd385c9bf3ea7f219d0eeabff71) sent by a delegator succeeded; its signer still holds USDD.

## Reviewer notes

### Mechanism

The proxy runs the token code at 0x5a57...9509 and keeps balances and roles in a separate storage contract, 0xdea6...5355. transferViaSignature, transferManyViaSignature, approveViaSignature and transferFromViaSignature (1235-1495) first call _validateViaSignatureParams (1730-1742): not paused, sender is a delegator, fee recipient is listed, deadline and signature id are good. They then call Signature.requireSignature (from line 326), which compares ecrecover with the named signer in three message formats and has no ERC-1271 path. _isDelegator (654) accepts an account with the delegator role or the owner. addRole on the role contract 0x838c...f874 names delegators and is open to the owner or an admin. The owner is a 2-approval multisig, 0x4eae8803...57cf; it or an admin can also upgrade the token through 0xde18...7485. Delegators read at the block: 0x5f13...6b06, 0xa5fe...cd93 and the owner; none holds USDD. The full list of delegators and admins was not read. A holder without that role cannot send the checking call, so it cannot run its own wallet code first. A delegator or the owner sends the call and earns nothing: the fee goes to the fee recipient the signer names, which must be listed (checks gate, gate-sender, fee-line, fee-gate); the two delegators other than the owner are not fee recipients (checks d1-fee, d2-fee). Under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. transfer, transferMany, approve and transferFrom do the same acts from the caller's own account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: requireSignature compares only ecrecover results.
- Ruled out: a holder that sends its own signed request: the cited call from its signer reverts with "Sender is not a delegator"; a delegator that also holds USDD could, but the three delegators read hold none.
- Stays no-vouch: a delegator or the owner sends and earns nothing; the fee goes to the fee recipient the signer names, and the two delegators other than the owner are not fee recipients (checks gate, fee-line, fee-gate, d1-fee, d2-fee).
- Ruled out: a closed path or a retired copy: the token is not paused, this address is the registered proxy, and the cited call from a delegator stops only at its old deadline.
- Ruled out: locked funds: transfer and approve called by the same holder return true at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left, so nothing fails with nobody migrating.
- Ruled out: a second signature issue: the mint approvals are counted from callers, not from signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: a delegator sends and earns nothing; the fee goes to the recipient the signer names; stays no-vouch.
