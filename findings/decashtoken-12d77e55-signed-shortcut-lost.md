---
id: decashtoken-12d77e55-signed-shortcut-lost
format: 2
title: DeCash EURD holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers and approvals stop for a holder with real code; a delegator or the owner sends and earns nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  name: DeCashToken
  project: decash
  code: verified
  code_url: https://etherscan.io/address/0x6851b1f3dadb49b696b588cdad1e2e1f1277546c#code
  proxy_of: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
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
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 362
  - 371
  has: ecrecover(
  says: a typed signature must recover with ecrecover to the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-eq
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  line: 370
  has: Invalid typed signature
  says: the call reverts when the recovered address is not the named signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-personal
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 374
  - 402
  has: Invalid personal signature
  says: a personal-message signature must also recover to the named signer, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-string
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 405
  - 433
  has: Invalid stringHex signature
  says: the third format, a signed text hash, must also recover to the named signer, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: transfer-sig
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1235
  - 1271
  has: Signature.Dest.transfer
  says: transferViaSignature requires the signature of the account the tokens leave
  for:
  - evidence-1
  - what
- id: many-sig
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1304
  - 1346
  has: Signature.Dest.transferMany
  says: transferManyViaSignature requires the signature of the account the tokens leave
  for:
  - evidence-1
  - what
- id: approve-sig
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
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
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  line: 1738
  has: require(_isDelegator(_delegator), "Sender is not a delegator");
  says: the shared check of the signed functions refuses a sender that is not a delegator
  for:
  - evidence-2
  - what
- id: gate-sender
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1246
  - 1252
  has: msg.sender,
  says: the signed transfer passes its own caller as the delegator to check
  for:
  - evidence-2
  - what
- id: who-delegator
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  line: 654
  has: return _roleHas("delegator", _address) || _isOwner(_address);
  says: a delegator is an account listed with that role, or the owner
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1140
  - 1148
  has: return _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: direct-approve
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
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
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  data: '0x43c08663000000000000000000000000ea6548e4548a869550817e6fc07d41ddd84c66b50000000000000000000000005f137ef7fab5d221405c5cd8be5f63cd72646b06000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xea6548e4548a869550817e6fc07d41ddd84c66b5'
  reverts_with: Sender is not a delegator
  says: a holder that sends a signed transfer from its own account is refused as not a delegator
  for:
  - evidence-2
  - what
- id: delegator-passes
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  data: '0x43c086630000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000ea6548e4548a869550817e6fc07d41ddd84c66b5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000413107670bf019a48af5ecbb25f4a8140af821b838f5427985c217c0e9973357bf33f1d35079185311fe5f58b3d13cebc86da08a39467d50e3c06cf0ab7729ea741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 0x
  says: at the block, a listed delegator can send a validly signed transfer of zero tokens for a test key and it
    succeeds
  for:
  - what
- id: mismatch-refused
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  data: '0x43c08663000000000000000000000000ea6548e4548a869550817e6fc07d41ddd84c66b50000000000000000000000005f137ef7fab5d221405c5cd8be5f63cd72646b06000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004eae8803e70278db26cb8596ba72a7a1838057cfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  reverts_with: Invalid personal signature
  says: the same delegator is refused when the signature does not recover to the holder
  for:
  - what
- id: holder-transfer
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  - '1'
  is: 'true'
  says: the same holder can call transfer directly at the block
  from: '0xea6548e4548a869550817e6fc07d41ddd84c66b5'
  for:
  - action
  - justification
  - what
- id: holder-approve
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: approve(address,uint256)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  - '1'
  is: 'true'
  says: the same holder can call approve directly at the block
  from: '0xea6548e4548a869550817e6fc07d41ddd84c66b5'
  for:
  - action
  - justification
  - what
- id: holder-balance
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea6548e4548a869550817e6fc07d41ddd84c66b5'
  is: '282003540'
  says: one holder, 0xea65...66b5, has 2,820,035.40 EURD
  for:
  - evidence-3
  - whose
- id: holder-not-delegator
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isDelegator(address)(bool)
  args:
  - '0xea6548e4548a869550817e6fc07d41ddd84c66b5'
  is: 'false'
  says: that holder is not a delegator
  for:
  - evidence-3
  - what
- id: d1-delegator
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isDelegator(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'true'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 passes the delegator check
  for:
  - notes
- id: d1-balance
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: '0'
  says: 0x5f137ef7fab5d221405c5cd8be5f63cd72646b06 holds no EURD at the block
  for:
  - notes
- id: d2-delegator
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isDelegator(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'true'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 passes the delegator check
  for:
  - notes
- id: d2-balance
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: '0'
  says: 0xa5fea8c6eac423bb1aa0241b55a846b08482cd93 holds no EURD at the block
  for:
  - notes
- id: safe-delegator
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isDelegator(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf passes the delegator check
  for:
  - notes
- id: safe-balance
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: '0'
  says: 0x4eae8803e70278db26cb8596ba72a7a1838057cf holds no EURD at the block
  for:
  - notes
- id: not-paused
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: name
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: name()(string)
  args: []
  is: DeCash EURD
  says: the token calls itself DeCash EURD
  for:
  - project
  - what
- id: supply
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: totalSupply()(uint256)
  args: []
  is: '2798773100'
  says: 27,987,731.00 EURD exist, in units of two decimals
  for:
  - whose
- id: decimals
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: decimals()(uint8)
  args: []
  is: '2'
  says: the token has two decimals
  for:
  - notes
- id: direct-tx
  tx: '0x8cabb24608af10464baf5a01e27b991dbb12b8ceb7d847ccfb461e24c355806a'
  to: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  ok: true
  says: a call to this token in block 26,157,200 succeeded
  for:
  - evidence-3
- id: direct-tx-log
  logs: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26157200
  to: 26157200
  topics:
  - '0x00000000000000000000000005ca58b9338c9a6f467ade4c689994d38723b3d6'
  - '0x000000000000000000000000ea6548e4548a869550817e6fc07d41ddd84c66b5'
  count: 1
  says: that block holds one EURD transfer from 0x05ca...b3d6 to 0xea65...66b5
  for:
  - evidence-3
- id: owner
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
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
- id: admin
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isAdmin(address)(bool)
  args:
  - '0xb047f6a5298b0b449c5b08972cf3b088b8fe24b0'
  is: 'true'
  says: 0xb047...24b0 is an admin
  for:
  - notes
- id: add-role
  source: '0x6b5733047ec7dcdccab892da6b30be73030a7612'
  file: DeCashRole.sol
  lines:
  - 451
  - 475
  has: onlySuperUser
  says: addRole, which lists delegators, is open to the owner or an admin
  for:
  - notes
- id: store
  storage: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  slot: '0x0'
  is: '0x000000000000000000000070c70f1195a5d7544fa36eb70b58a89ab270daf001'
  says: the token keeps its balances and roles in the storage contract 0x70c7...daf0
  for:
  - notes
- id: role-live
  call: '0x70c70f1195a5d7544fa36eb70b58a89ab270daf0'
  fn: getAddress(bytes32)(address)
  args:
  - '0xbf7fd9264e5cad6f8219f196afd8baaf320e98bf4253efbc6fed2308346c363d'
  is: '0x6b5733047ec7dcdccab892da6b30be73030a7612'
  says: the role contract in use is 0x6b57...7612
  for:
  - notes
- id: proxy-live
  call: '0x70c70f1195a5d7544fa36eb70b58a89ab270daf0'
  fn: getAddress(bytes32)(address)
  args:
  - '0xda3b5dcf09ed0abbcf53eaac9cb02a701252a5842c58f197c1c1e67ed7a4928d'
  is: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  says: this address is the registered token proxy
  for:
  - notes
- id: proxy-upgrade
  source: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  file: DeCashProxy.sol
  lines:
  - 761
  - 768
  has: onlyLatestContract("upgrade", msg.sender)
  says: the proxy takes a new implementation from the registered upgrade contract
  for:
  - upgradeable
- id: upgrade-token
  source: '0xe3e0deac45bf2d96aa31a157a1358104272496c1'
  file: DeCashUpgrade.sol
  lines:
  - 476
  - 547
  has: proxy.upgrade(_contractAddress);
  says: upgradeContract replaces the token's implementation
  for:
  - upgradeable
- id: upgrade-gate
  source: '0xe3e0deac45bf2d96aa31a157a1358104272496c1'
  file: DeCashUpgrade.sol
  lines:
  - 481
  - 485
  has: onlySuperUser
  says: upgradeContract is open to the owner or an admin
  for:
  - upgradeable
- id: upgrade-live
  call: '0x70c70f1195a5d7544fa36eb70b58a89ab270daf0'
  fn: getAddress(bytes32)(address)
  args:
  - '0x645b2cdbbead8cf0e06852a5f03c9da965f6979a48e2e9a268babb9661c022c5'
  is: '0xe3e0deac45bf2d96aa31a157a1358104272496c1'
  says: the upgrade contract in use is 0xe3e0...96c1
  for:
  - upgradeable
- id: project
  source: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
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
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1464
  - 1481
  has: _signer,
  says: transferFromViaSignature requires the signature of _signer, not of _from whose tokens move
  for:
  - evidence-1
- id: fee-gate
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  line: 1739
  has: require(_isFeeRecipient(_feeRecipient), "Invalid fee recipient");
  says: the fee recipient must be a listed address named in the holder's signed request, not chosen by the sender
  for:
  - what
  - justification
- id: fee-line
  source: '0x6851b1f3dadb49b696b588cdad1e2e1f1277546c'
  file: DeCashToken.sol
  lines:
  - 1277
  - 1279
  has: _addBalance(_feeRecipient, _fee);
  says: any fee is credited to the holder-signed fee recipient, not to the sender
  for:
  - what
  - justification
- id: d1-fee
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0x5f137ef7fab5d221405c5cd8be5f63cd72646b06'
  is: 'false'
  says: the first non-owner delegator is not a fee recipient, so it cannot earn the fee
  for:
  - what
  - justification
- id: d2-fee
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0xa5fea8c6eac423bb1aa0241b55a846b08482cd93'
  is: 'false'
  says: the second non-owner delegator is not a fee recipient, so it cannot earn the fee
  for:
  - what
  - justification
- id: owner-fee
  call: '0x12d77e5599435103011ab6fdb1dd8514c16cb9ec'
  fn: isFeeRecipient(address)(bool)
  args:
  - '0x4eae8803e70278db26cb8596ba72a7a1838057cf'
  is: 'true'
  says: the owner, a delegator, is a listed fee recipient
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12d77e55, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeCash EURD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch.
    The refuter agreed; evidence says that one function takes the spender''s signature.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DeCash EURD, as CHFD: signed transfers and approvals only a delegator or the owner can send; no-vouch. The refuter agreed; evidence says that one funct"
  claims: "52854d4a51649c228ca07020f170c514515ae67e73b55e6a669f4b30af71f6a1"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed transfers and approvals stop for a holder with real code; a delegator or the owner sends and earns nothing.; checks re-ran on the node at the block"
  claims: "16436073ced10e1b21bad7cf59351f3c4a4191585a0be664d0aa7ce91e3fbc86"
related: []
---

## What happens

DeCash EURD holders can sign transfers and approvals that only a delegator or the owner can send; the sender earns nothing, and any fee goes to the fee recipient the holder signed. Real code on a holder's account makes the token refuse its signature. Direct calls and EIP-7702 delegations still work.

## Evidence

- [The token's code](https://etherscan.io/address/0x6851b1f3dadb49b696b588cdad1e2e1f1277546c#code) accepts a signed transfer or approval only if the signature recovers to the named signer: the holder or, for a transfer by allowance, the approved spender.
- [The same code](https://etherscan.io/address/0x6851b1f3dadb49b696b588cdad1e2e1f1277546c#code) refuses a signed request from a sender that is neither a listed delegator nor the owner.
- [A direct transfer](https://etherscan.io/tx/0x8cabb24608af10464baf5a01e27b991dbb12b8ceb7d847ccfb461e24c355806a) sent by a holder succeeded; its receiver holds EURD and is not a delegator.

## Reviewer notes

### Mechanism

The proxy runs the token code at 0x6851...546c and keeps balances and roles in a storage contract, 0x70c7...daf0. The four signed functions (lines 1235-1495) call _validateViaSignatureParams (1730-1742): not paused, sender is a delegator, fee recipient is listed, deadline and signature id are good. Signature.requireSignature (326-435) compares ecrecover with the named signer in three formats and has no ERC-1271 path. _isDelegator (653) accepts the delegator role or the owner. addRole on the role contract 0x6b57...7612 names delegators and is open to the owner or an admin. The owner is a 2-approval multisig, 0x4eae...57cf; it or an admin can upgrade the token through 0xe3e0...96c1. Delegators at the block: 0x5f13...6b06, 0xa5fe...cd93 and the owner; none holds EURD. Other delegators were not read. A holder without that role cannot send the checking call, so it cannot run its own wallet code first; that is why the card is unfixed. transfer, transferMany, approve and transferFrom do the same acts from the caller's own account. The sender is a delegator or the owner, a set party: the holder's signature names the fee and its recipient, and any fee goes to that listed fee recipient, not the sender (checks fee-gate, fee-line); the two non-owner delegators are not fee recipients (checks d1-fee, d2-fee), the owner is one (check owner-fee) but is a set party that can upgrade the token; under the owner's sender ruling it loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: requireSignature compares only ecrecover results (lines 346-434).
- Ruled out: a holder sending its own signed request: a holder's call reverts "Sender is not a delegator"; the three delegators read hold no EURD.
- Ruled out: a closed path or retired copy: the token is not paused, this is the registered proxy, and a validly signed zero-token transfer sent by a delegator succeeds in a read-only call.
- Ruled out: locked funds: transfer and approve called by the same holder return true at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left, so nothing fails with nobody migrating.
- Ruled out: a second signature issue: the mint approvals are counted from callers, not from signatures.
- Ruled out: past signed use: none was found in the few block ranges read, so the card cites none.
- Sender ruling: a delegator or the owner sends; the holder's signature names the fee and its recipient, credited to a listed fee recipient (checks fee-gate, fee-line); the two non-owner delegators are not fee recipients (checks d1-fee, d2-fee).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: a delegator or the owner sends, and any fee goes to the holder-signed fee recipient; stays no-vouch.
