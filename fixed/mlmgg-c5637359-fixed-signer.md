---
id: mlmgg-c5637359-fixed-signer
format: 2
title: Referrers lose referrals if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a referrer with real code; the invitee sends and loses its registration, so it calls that wallet first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  name: MLMgg
  code: verified
  code_url: https://etherscan.io/address/0xc56373599b4676af44c8af5a8e963639afb642a6#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell registered referrers to send their invites before moving to real code; no function replaces their keys.
evidence_level: source
checks:
- id: src-invite
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 256
  - 317
  has: address referrer = _recoverSigner(inviteId, signature); require(_address_data[referrer].registered, "Referrer
    not registered");
  says: useInvite recovers the referrer from the signature and requires the recovered account to be registered
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-referrer-rewards
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 275
  - 306
  has: address_data_ref.count_levels[i]=address_data_ref.count_levels[i]+1;
  says: useInvite counts the referral for the referrer and credits balancelevels or mints MLM rewards from unregisteredRewards
  for:
  - justification
  - notes
  - what
- id: src-ecdsa
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 319
  - 322
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the recovered address is ecrecover over the invite id and the signature
  for:
  - evidence-1
  - justification
  - what
- id: src-split
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 326
  - 339
  has: require(sig.length == 65, "Invalid signature length");
  says: the signature must be 65 bytes and is split into v, r and s
  for:
  - evidence-1
  - what
- id: src-guards
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 258
  - 260
  has: require(address_data.referrers == address(0), "Referrer already set"); require(!_invites_data[inviteId].usedInvite,
    "Invite already used"); require(!address_data.registered, "Already registered");
  says: the caller must have no referrer, the invite must be unused and the caller unregistered
  for:
  - evidence-1
  - what
- id: src-set
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  lines:
  - 269
  - 270
  has: address_data.referrers = referrer; address_data.registered = true;
  says: useInvite sets the caller's referrer and registers it once
  for:
  - action
  - evidence-1
  - what
- id: src-constructor
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  line: 174
  has: _address_data[msg.sender].registered = true;
  says: the constructor registers the deployer
  for:
  - action
  - evidence-1
  - what
- id: src-no-owner-gate
  source: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  file: MLMgg.sol
  line: 256
  has: function useInvite(bytes32 inviteId, bytes memory signature) external nonReentrant {
  says: useInvite has only the reentrancy guard, no owner or pause modifier
  for:
  - what
- id: ecdsa-gas
  bytecode: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  has: 6001868484846040515f81526020016040526040516122b39493929190615440565b6020604051602081039080840390855afa15
  says: the runtime calls precompile 1 with GAS then STATICCALL, forwarding all remaining gas
  for:
  - notes
- id: precompile-invite
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9056efb6b084782eed09361094def2dac11ac2c0d2eab5dc3f5771281d4f88d0000000000000000000000000000000000000000000000000000000000000001b0946fa7fac366884920e48d95432bc4dbf1b4af7aa41504a93723409372875e7328e5e82b5eaa5b61f6b9d974b53ca588909a79205659fff9a0a6eccd3956f4e'
  is: '0x000000000000000000000000737b75746f955b0a28ede456f255c64cfa756791'
  says: ecrecover over the invite id and signature of the last invite returns referrer 0x737b75746f955b0a28ede456f255c64cfa756791
  for:
  - evidence-2
- id: tx-invite
  tx: '0x2a0dcd36854c44fa03fff2ad4df06e8976c571eda93aef44ea739103de361be9'
  to: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  ok: true
  says: the last invite transaction succeeded at block 20,012,091
  for:
  - evidence-2
  - what
- id: log-invite
  logs: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  topic: '0xcb83450e474903b818782580e24db257c5ea13f1ea94f531de777ad3a625b414'
  from: 20012091
  to: 20012091
  count: 1
  has: 0946fa7fac366884920e48d95432bc4dbf1b4af7aa41504a93723409372875e7
  says: the transaction emitted usedInvitesChanged with the 65-byte signature
  for:
  - evidence-2
- id: referrer-registered
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getAddressData(address)((bool,address,uint256,uint256[5],uint32[5],bool))
  args:
  - '0x737b75746f955b0a28ede456f255c64cfa756791'
  is:
  - true
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - - '0'
    - '51575702532306506760055'
    - '0'
    - '0'
    - '0'
  - - '3'
    - '1'
    - '0'
    - '0'
    - '0'
  - true
  says: the referrer recovered from the last invite is a registered account with no referrer at the block
  for:
  - evidence-3
  - justification
  - what
- id: referrer-storage
  storage: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  slot: '0x056b79de7f61fc184158fbb5ed0e7bda8a5f16ccfdefda1dfc869d355fca482d'
  is: 1
  says: 'the referrer''s record slot is 1: registered with no referrer at the block'
  for:
  - evidence-1
  - what
- id: referrer-code
  code: '0x737b75746f955b0a28ede456f255c64cfa756791'
  is: empty
  says: the referrer has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: referrer-nonce
  nonce: '0x737b75746f955b0a28ede456f255c64cfa756791'
  is: 15
  says: the referrer has sent 15 transactions
  for:
  - notes
- id: invitee-registered
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getAddressData(address)((bool,address,uint256,uint256[5],uint32[5],bool))
  args:
  - '0x9da26b4e6c8a8e553aee271311564da6b59f51b9'
  is:
  - true
  - '0x000000000000000000000000737b75746f955b0a28ede456f255c64cfa756791'
  - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - true
  says: the invitee of the last invite is registered under referrer 0x737b75746f955b0a28ede456f255c64cfa756791 at
    the block
  for:
  - evidence-2
  - what
- id: invitee-code
  code: '0x9da26b4e6c8a8e553aee271311564da6b59f51b9'
  is: empty
  says: the invitee has no code at the block
  for:
  - notes
- id: invite-used
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getUsedInvite(bytes32)(bool)
  args:
  - '0x9056efb6b084782eed09361094def2dac11ac2c0d2eab5dc3f5771281d4f88d0'
  is: true
  says: the invite from the last transaction is marked used at the block
  for:
  - evidence-2
- id: invite-referral
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getInviteReferral(bytes32)(address)
  args:
  - '0x9056efb6b084782eed09361094def2dac11ac2c0d2eab5dc3f5771281d4f88d0'
  is: '0x9da26b4e6c8a8e553aee271311564da6b59f51b9'
  says: the invite records the invitee 0x9da2... as its referral
  for:
  - evidence-2
- id: zero-unregistered
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getAddressData(address)((bool,address,uint256,uint256[5],uint32[5],bool))
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - false
  says: the zero address is not registered at the block
  for:
  - justification
  - what
- id: reverts-unregistered
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: useInvite(bytes32,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Referrer not registered
  says: an unregistered caller with a fresh invite and a signature that recovers nothing reverts 'Referrer not registered'
  for:
  - justification
  - what
- id: caller-unregistered
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getAddressData(address)((bool,address,uint256,uint256[5],uint32[5],bool))
  args:
  - '0x00000000000000000000000000000000000000aa'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - - '0'
    - '0'
    - '0'
    - '0'
    - '0'
  - false
  says: the caller used for the revert check has no referrer and is not registered
  for:
  - notes
- id: fresh-invite
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: getUsedInvite(bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: false
  says: the invite id used for the revert check is unused at the block
  for:
  - notes
- id: owner-zero
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() returns the zero address: ownership is renounced'
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: owner-slot
  storage: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  slot: 0
  is: 0
  says: the owner slot is zero at the block
  for:
  - admin
- id: no-1271
  selector: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: total-supply
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: totalSupply()(uint256)
  is: '396124259716711053879709550'
  says: the token's total supply at the block is 396,124,259.72 MLM
  for:
  - evidence-3
- id: referrer-balance
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x737b75746f955b0a28ede456f255c64cfa756791'
  is: '325270783827811804372334541'
  says: the referrer holds 325,270,783.83 MLM at the block
  for:
  - evidence-3
- id: contract-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc56373599b4676af44c8af5a8e963639afb642a6'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: contract-mlm
  call: '0xc56373599b4676af44c8af5a8e963639afb642a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc56373599b4676af44c8af5a8e963639afb642a6'
  is: '0'
  says: the contract holds no MLM at the block
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5637359, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MLMGG 0xc5637359: useInvite accepts only an ECDSA signature over the invite id from a registered
    referrer (ecrecover), with no owner or pause guard and no ERC-1271 path; the referrer is registered, has no
    code and nonce 15, and no function replaces a referrer. Migration notice (PQ-17, INFORMATIONAL, impact liveness,
    unfixed third-party): if a registered referrer''s account takes real code its invites revert and the submitting
    invitee loses the registration while the referrer does not lose; the contract holds no ETH or MLM. Fix: have
    referrers keep their accounts EOAs or EIP-7702 delegations, or deploy a contract that registers invitees without
    a referrer signature, before they take real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: useInvite recovers the referrer by ecrecover and requires it registered, no setter or upgrade, the path is live and the referrer code-free; invitees lose, third-party"
  claims: "2d4b076b3f0d9aeba0075b6eae405e5f3e0b2f6d04a105142cb834d62ca8a8d0"
- who: "siriusthemaster:grok-20261223-4571, Grok"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,438,999 including MLMgg.sol lines 275-306: useInvite counts referrals and credits balancelevels or mints MLM rewards to the referrer, while the invitee submits the call (msg.sender != referrer), so the referrer loses referrals/rewards and cannot vouch (unfixed: no-vouch) and the invitee needs another referrer's invite."
  claims: "5d2a6c660947d86ed2fab997f76df9d35feab219d39d3e5d97c231909091b2b0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the invitee sends the call and loses its registration when the referrer's signature fails, so it calls the referrer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The invitee sends the call and loses its registration if the referrer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "77f629e4e41fd1c22049504145c0eba995597a416b7ac6d948de03293340f74b"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src-invite and src-set show the invitee sends useInvite and loses its registration when the referrer's signature fails: covered"
  claims: "77f629e4e41fd1c22049504145c0eba995597a416b7ac6d948de03293340f74b"
related: []
---

## What happens

useInvite registers a caller only when ECDSA recovers a registered referrer from the invite; the referrer earns reward shares. The invitee sends the call and loses its registration if that signature fails, so it can call the referrer's wallet first, which vouches.

## Evidence

- [The verified source](https://etherscan.io/address/0xc56373599b4676af44c8af5a8e963639afb642a6#code) recovers the referrer with ecrecover and requires the recovered account to be registered; registration is set once and never replaced.
- [Transaction 0x2a0dcd…](https://etherscan.io/tx/0x2a0dcd36854c44fa03fff2ad4df06e8976c571eda93aef44ea739103de361be9) registered invitee 0x9da2… under referrer 0x737b… at block 20,012,091.
- [The referrer 0x737b…](https://etherscan.io/address/0x737b75746f955b0a28ede456f255c64cfa756791) holds 325.3 million MLM, is registered and has no code at the block; the token's supply is 396.1 million MLM and ownership is renounced.

## Reviewer notes

### Mechanism

Verified ERC-20 token (22,365 bytes, no proxy or upgrade path). useInvite (MLMgg.sol 256-317) requires an unregistered caller with no referrer and an unused inviteId, recovers the referrer via ecrecover(inviteId, v, r, s) (319-322; split 326-339), checks _address_data[referrer].registered (263) and msg.sender != referrer (264), and sets the caller's referrer and registered flag (269-270). Registration is written only in the constructor (174) and useInvite (270), with no owner or pause guard (owner() is zero). When unregisteredRewards != 0 (275-306), useInvite increments the referrer's count_levels and credits balancelevels or mints MLM rewards to the referrer. Under EIP-8151 ecrecover returns zero for an account with real code, reverting at line 263. The invitee sends the call and loses its registration when the referrer's signature fails, so it can call the referrer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector is in runtime.
- Ruled out: fixed gas amount: runtime calls precompile 1 with GAS then STATICCALL.
- Ruled out: replacing a referrer: set only in constructor and useInvite (unregistered caller); no clear, owner, or upgrade path.
- Ruled out: dormant path: no pause or cap; referrer 0x737b75746f955b0a28ede456f255c64cfa756791 is registered with no code and nonce 15; empty recovery reverts 'Referrer not registered'.
- Ruled out: later re-check: signature is checked once inside useInvite.
- Ruled out: EIP-7702 delegation: still recovers; only real code stops recovery.
- Ruled out: direct call without signature: only useInvite sets referrers, and msg.sender != referrer.
- Ruled out: other copies: none in dossier.
- Ruled out: holdings: contract holds 0 ETH and 0 MLM.
- Ruled out: no replay in dossier; rests on verified source and block reads.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: set unfixed to no-vouch, updated What happens, justification, Mechanism and Checks for referrer referral/reward loss (MLMgg.sol 275-306), and re-verified (#4571).
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
