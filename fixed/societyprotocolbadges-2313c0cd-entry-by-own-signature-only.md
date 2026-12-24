---
id: societyprotocolbadges-2313c0cd-entry-by-own-signature-only
format: 2
title: Society Protocol inviters whose accounts take real code can no longer invite
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the invitee loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2313c0cddc233c92d16c2cfe17df5fdcce556763'
  name: SocietyProtocolBadges
  project: society-protocol
  code: verified
  code_url: https://etherscan.io/address/0x924f6bc77089e1aa0333bcf4a9f698112734a3c2#code
  proxy_of: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell inviters to sign their pending invites, and have them accepted, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: accept
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  lines:
  - 615
  - 620
  has: function acceptInvite(
  says: acceptInvite takes the inviter, a nonce, an expiry and the inviter's signature from the caller
  for:
  - action
  - what
  - whose
- id: recover
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  line: 635
  has: if (ECDSA.recover(digest, signature) != inviter) revert InvalidSignature();
  says: the signature must recover with ECDSA to the inviter, with no other way to check it
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: invitee
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  lines:
  - 627
  - 633
  has: msg.sender,
  says: the caller of acceptInvite is the invitee named in the signed invite, so the invitee sends the call
  for:
  - justification
  - what
- id: self
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  line: 621
  has: if (inviter == msg.sender) revert SelfInvitation();
  says: the inviter cannot call acceptInvite itself
  for:
  - evidence-1
  - what
  - justification

- id: record
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  lines:
  - 637
  - 639
  has: hasInvited[inviter][msg.sender] = true;
  says: on success the invite is recorded for the inviter and the calling invitee
  for:
  - action
  - evidence-1
  - what
  - justification

- id: used
  call: '0x2313c0cddc233c92d16c2cfe17df5fdcce556763'
  fn: nextTokenId()(uint256)
  is: '106'
  says: 96 badges have been created after the reserved ids up to 10
  for:
  - notes
- id: init
  storage: '0x2313c0cddc233c92d16c2cfe17df5fdcce556763'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2313c0cddc233c92d16c2cfe17df5fdcce556763'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: team
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  line: 13
  has: /// @title Society Protocol Badges
  says: the verified source names Society Protocol
  for:
  - project
- id: domain
  source: '0x924f6bc77089e1aa0333bcf4a9f698112734a3c2'
  file: contracts/Accounts/SocietyProtocolBadges.sol
  line: 220
  has: __EIP712_init("SocietyProtocol", "1");
  says: the signing domain is named SocietyProtocol
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2313c0cd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is ''Fixed by: vouch'', but the card has no `unfixed`. Its own evidence (the inviter
    cannot send) points to `unfixed: no-vouch`: the check runs in the invitee''s transaction, where the inviter''s
    code runs first only through the invitee''s own code. The card should state that, or move to fixed/.; what-2:
    this states the original EIP-8151 result without the amended text. It should say that the inviter''s vouch helps
    only when its code runs first in the invitee''s transaction, which an inv (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Society Protocol badges: acceptInvite records an invite only if the signature recovers to the inviter
    through ECDSA (lines 635, 637-639); the invitee sends it, with msg.sender in the signed digest (check invitee,
    lines 627-633), and the inviter cannot call it (check self, line 621); 0 ETH held. PQ-21 INFORMATIONAL migration
    notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone
    else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule;
    this resolves the refuter''s no-vouch objection in its favour.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Society Protocol badges: acceptInvite records an invite only if the signature recovers to the inviter through ECDSA (lines 635, 637-639); the invitee sends it, with msg.sender in the signed digest (check invitee, lines 627-633), and the inviter cannot call it (check self, line 621); 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule; this resolves the refuter's no-vouch objection in its favour."
  claims: "032c3ba68f06d1a7766f4811444c8284e0a3c23fc8694f69d1821139ade72882"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the invitee sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the invitee loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "e30fd38d92a0b9e05ec7c169aa1e51f3cad936c23f970034678936f94681a11f"

related: []
---

## What happens

Society Protocol's badges record an invite when the invitee calls with the inviter's ECDSA signature. The invitee sends the call and loses the invite if the inviter's signature fails, so it can call the inviter's wallet first. An EIP-7702 delegation still works.

## Evidence

- [acceptInvite](https://etherscan.io/address/0x924f6bc77089e1aa0333bcf4a9f698112734a3c2#code) records the invite only if the signature recovers to the inviter, and the inviter cannot call it itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for SocietyProtocolBadges (UUPS). acceptInvite(inviter, nonce, expiry, signature), lines 615-642, is called by the invitee. It reverts if the inviter is the caller (line 621), builds an EIP-712 digest of (inviter, msg.sender, nonce, expiry) and requires ECDSA.recover(digest, signature) == inviter (line 635). On success it marks the nonce used and writes hasInvited[inviter][invitee] and the invitee list (lines 637-639). These are the only writes of hasInvited and _invitees in the contract, so no direct call or admin function records an invite. Under EIP-8151 alone an inviter whose account has real code no longer recovers, so its invites stop being recorded. The invitee needs no signature, so an invitee with real code is not affected. The invitee sends the call and loses by it (the invite is not recorded); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The contract holds no ETH; hasInvited gates nothing else in this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an inviter with code: acceptInvite uses only ECDSA.recover (line 635) and the contract has no isValidSignature or SignatureChecker call.
- Ruled out: a direct path: hasInvited and _invitees are written only in acceptInvite (lines 638-639), and the inviter cannot call it (line 621).
- Ruled out: an unused implementation: the proxy is initialized (slot 0xf0c5...a00 is 1) and nextTokenId is 106 at the block.
- Ruled out: something breaking by itself: the dossier has no replays or recoveries; OpenZeppelin ECDSA.recover forwards all gas to the precompile, so no fixed gas amount.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
