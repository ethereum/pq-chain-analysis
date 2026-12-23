---
id: mlm-a634a300-fixed-signer
format: 2
title: Referrers' signed invites stop working once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a registered referrer takes real code; its signed invites then fail and no function
  replaces its key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  name: MLM
  code: verified
  code_url: https://etherscan.io/address/0xa634a300a17718c8ef3bff6ffdb53f540c5542eb#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell registered referrers to have their invitees register before moving their accounts to real code; a registered
  key cannot be replaced.
evidence_level: source
checks:
- id: entry
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 258
  has: function useInvite(bytes32 inviteId, bytes memory signature) external nonReentrant {
  says: useInvite is the invite entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 323
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the invite signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 265
  has: require(_address_data[referrer].registered, "Referrer not registered");
  says: the recovered address must be a registered account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 266
  has: require(msg.sender != referrer, "You cannot refer yourself");
  says: the referrer cannot be the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller-unreg
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 262
  has: require(!address_data.registered, "Already registered");
  says: the caller must not be registered, and the referrer is registered, so the referrer cannot send useInvite
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setref
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  lines:
  - 271
  - 272
  has: address_data.referrers = referrer; address_data.registered = true;
  says: a passing call records the caller under the referrer and marks the caller registered
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ctor
  source: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  file: MLM.sol
  line: 176
  has: _address_data[msg.sender].registered = true;
  says: the constructor registers the deployer
  for:
  - action
  - evidence-3
  - justification
- id: no-1271
  bytecode: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-3
- id: zero-data
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: getAddressData(address)(bool,address,uint256,uint256[5],uint32[5],bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
  - false
  says: the zero address is not a registered account
  for:
  - what
- id: invite-unused
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: getUsedInvite(bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: false
  says: the invite id used in the revert check is unused at the block
  for:
  - what
- id: dead-fresh
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: getAddressData(address)(bool,address,uint256,uint256[5],uint32[5],bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
  - false
  says: the caller in the revert check is unregistered and has no referrer at the block
  for:
  - what
- id: revert-unreg
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: useInvite(bytes32,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Referrer not registered
  says: a call with an unused invite and a signature that recovers no address reverts with Referrer not registered
  for:
  - what
- id: owner
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced at the block
  for:
  - action
  - admin
  - justification
- id: supply
  call: '0xa634a300a17718c8ef3bff6ffdb53f540c5542eb'
  fn: totalSupply()(uint256)
  is: '406254381763485664638946310'
  says: the token has 406,254,381.76 MLM in supply at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa634a300, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MLM is an ERC-20 token whose useInvite registers a caller under a referrer whose ecrecover signature
    must recover to a registered account. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed third-party:
    the invitee sends and loses the registration, the referrer keeps its registered status and funds, and the referrer
    cannot send useInvite (msg.sender != referrer) and cannot make its account vouch. registered is written only
    true and the owner is renounced, so only a new deployment replaces the key. The refuter agreed; the reader corrected
    the author''s no-vouch to third-party per #4368 and rewrote What happens to name the invitee''s loss.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: useInvite recovers the invite signer with ecrecover and requires it to be a registered account; a referrer whose account takes real code makes recovery empty and reverts the invite, so the invitee loses the registration while the referrer keeps its status and funds (unfixed third-party); registered is written only true, ownership is renounced, and there is no ERC-1271 path."
  claims: "f9168a0f32a9baf148cf86bf3d8b9bdac89d4b21f05f3fb7a289adcfc8830882"
related: []
---

## What happens

useInvite registers a caller under a referrer whose ECDSA signer must be registered. If the referrer's account takes real code, recovery returns nothing and the invite fails; the invitee loses. The invitee sends it and cannot make the referrer's account vouch; an EIP-7702 delegation still works.

## Evidence

- [useInvite](https://etherscan.io/address/0xa634a300a17718c8ef3bff6ffdb53f540c5542eb#code) recovers the invite signer with ecrecover and requires the recovered address to be a registered account.
- [useInvite](https://etherscan.io/address/0xa634a300a17718c8ef3bff6ffdb53f540c5542eb#code) requires an unregistered caller other than the referrer, so the referrer cannot send the call itself.
- [The contract](https://etherscan.io/address/0xa634a300a17718c8ef3bff6ffdb53f540c5542eb#code) registers the deployer in its constructor and a caller on a passing invite; it has no ERC-1271 check.

## Reviewer notes

### Mechanism

MLM.sol is a verified ERC-20 token with a referral program. useInvite (lines 258-319) is the only caller of _recoverSigner (line 264). It requires the caller's referrers field empty, the invite id unused and the caller unregistered (lines 260-262); recovers the signer with ecrecover (line 323); then requires _address_data[referrer].registered (line 265) and msg.sender != referrer (line 266). Passing marks the invite used, records the caller's referrer and sets registered true (lines 267-272), then pays tokenback and referral rewards (lines 274-317). registered is written only true, in the constructor (line 176) and useInvite (line 272); the owner is renounced (owner() is zero) and the code has no ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so _recoverSigner returns address(0); the zero address is not registered (getAddressData(0) is false), so line 265 reverts Referrer not registered. The referrer is registered and cannot be the caller (lines 262, 266), so it cannot send useInvite; the invitee sends it and cannot make the referrer's account vouch. A referrer whose account takes real code therefore can no longer invite and the invitee loses the registration: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source calls only ecrecover (line 323), and the runtime code holds neither 1626ba7e nor 20c13b0b.
- Ruled out: a direct path for the referrer: useInvite is the only writer of a caller's referrers and registered (lines 271-272), and requires msg.sender != referrer (line 266) and an unregistered caller (line 262).
- Ruled out: a function replacing a registered key: registered is written only true (lines 176, 272), and ownership is renounced (owner() returns zero).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (line 323), which forwards the remaining gas.
- Ruled out: an empty answer taken as a match: the zero address is not registered (getAddressData(0) is false), so an empty recovery reverts with Referrer not registered.
- Ruled out: a break with nobody migrating: the recovery forwards all gas and works today for a registered account without real code; nothing breaks until a registered referrer's account takes real code.
- Ruled out: a path closed for good: useInvite has no owner gate or pause, and the token has a supply of 406,254,381.76 MLM at the block.
- Ruled out: other addresses running this code: the dossier lists none (copies 1, no family); not a proxy.
- Ruled out: a signer with code today: the deployer is registered by the constructor but its address is not recoverable from storage after ownership was renounced, so no specific registered referrer is named; the card concerns a registered referrer that takes real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
