---
id: nexushub-cd80aad6-entry-by-own-signature-only
format: 2
title: Urbit ID owners whose accounts take real code cannot join a nexus
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the inviter or leader sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  name: NexusHub
  code: verified
  code_url: https://etherscan.io/address/0xcd80aad618ba89061c00413ff050e9418309bb17#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell ID owners to sign joins with a management proxy that has no real code before their own accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  line: 437
  has: address signer = ECDSA.recover(digest, signature);
  says: onboardExistingUrbitID recovers the joining signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  lines:
  - 438
  - 440
  has: bool ok = (signer == i_azimuth.getOwner(existingUrbitId))
  says: the signer must be the joining ID's Azimuth owner or its management proxy, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: proxy-ok
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  line: 439
  has: (i_azimuth.isManagementProxy(existingUrbitId, signer));
  says: a signature of the ID's management proxy is accepted in place of the owner's
  for:
  - action
- id: member
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  line: 445
  has: _isMember[nexusKey][existingUrbitId] = true;
  says: a valid signature makes the ID a member of the nexus
  for:
  - what
- id: sender
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  lines:
  - 179
  - 188
  has: if (msg.sender != n.nexusInviter &&
  says: permissionedAccess admits only the nexus inviter, the leader ID's owner, or its management proxy when allowed
  for:
  - evidence-2
  - what
  - justification

- id: gated
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  lines:
  - 403
  - 414
  has: permissionedAccess(nexusKey)
  says: onboardExistingUrbitID is gated by permissionedAccess, so the joining owner does not send it
  for:
  - evidence-2
  - what
  - justification

- id: escrow
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  lines:
  - 292
  - 299
  has: IERC20(i_urbitToken).safeTransferFrom(msg.sender, address(this), amount);
  says: URBIT the hub holds is deposited by nexus inviters and leaders and credited to their nexus
  for:
  - whose
- id: held
  call: '0x4d94edd101b0d7f534c81b0074a19b7ee1fb1f90'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd80aad618ba89061c00413ff050e9418309bb17'
  is: '18000000000000000000'
  says: the hub holds 18 URBIT at the block
  for:
  - whose
- id: member-line
  source: '0xcd80aad618ba89061c00413ff050e9418309bb17'
  file: src/NexusHub.sol
  line: 445
  has: _isMember[nexusKey][existingUrbitId] = true;
  says: onboardExistingUrbitID marks the ID a member and pays the sender nothing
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
- who: r-cd80aad6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NexusHub: onboardExistingUrbitID adds an existing Urbit ID only with an ECDSA signature from the
    ID''s owner or management proxy (line 439; no ERC-1271), and only the nexus inviter, the leader''s owner or
    an allowed management proxy sends it; 18 unpriced URBIT of escrow leaves without any signature, and rageQuitNexus
    is a direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule
    (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until
    the owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. NexusHub: onboardExistingUrbitID adds an existing Urbit ID only with an ECDSA signature from the ID's owner or management proxy (line 439; no ERC-1271), and only the nexus inviter, the leader's owner or an allowed management proxy sends it; 18 unpriced URBIT of escrow leaves without any signature, and rageQuitNexus is a direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "b8319564f2c0c31ed3608cc73770712c8602d548bd374ce462f963e2c6cd2a78"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the inviter or leader sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "c84f49d93e49a0c6a520cd7fe96108ac24f271ba966741391e8092c3c5a3879d"
related: []
---

## What happens

This hub adds an existing Urbit ID to a nexus only with an ECDSA signature of the ID's owner or management proxy, sent by the nexus's inviter or leader. The inviter or leader earns nothing, so the signer cannot vouch. An owner can still join by naming a proxy without real code.

## Evidence

- [onboardExistingUrbitID](https://etherscan.io/address/0xcd80aad618ba89061c00413ff050e9418309bb17#code) recovers the signature with ECDSA and requires the ID's owner or management proxy.
- [permissionedAccess](https://etherscan.io/address/0xcd80aad618ba89061c00413ff050e9418309bb17#code) lets only the nexus inviter, the leader's owner or an allowed management proxy send that call.

## Reviewer notes

### Mechanism

onboardExistingUrbitID (NexusHub.sol, lines 403-450) is gated by permissionedAccess (lines 179-188): msg.sender must be the nexus inviter, the Azimuth owner of the nexus leader's ID, or its management proxy when allowed. It builds a personal_sign digest over the nexus, the ID, the recipient and a nonce, recovers it with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 148), and requires the signer to be the Azimuth owner of the joining ID or its management proxy (lines 437-440). On success it marks the ID a member (line 445). The inviter or leader sends the call and earns nothing (onboardExistingUrbitID marks the ID a member and pays the sender nothing (checks sender, gated, member-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. An owner whose account takes real code can still join if it names in Azimuth a management proxy that has no real code and has that proxy sign. The hub's URBIT escrow (18 URBIT at the block) is deposited by addInvites (line 292) and leaves by removeInvites, retrieveUrbitTokens or destroyNexus, which take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: none; ECDSA.recover calls ecrecover only (ECDSA.sol line 148).
- Ruled out: a direct path for the same act: onboardNewUrbitID (lines 360-401) needs no signature but redeems a new planet; it does not add an existing ID.
- Ruled out: quitting: permissionedQuitNexus checks the same signature, but rageQuitNexus (lines 494-514) lets the ID's owner or management proxy quit by a direct call.
- Ruled out: funds held: the 18 URBIT escrow leaves by removeInvites, retrieveUrbitTokens and destroyNexus, none of which checks a signature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all available gas.
- Ruled out: an upgrade path: the code has no upgrade function and the EIP-1967 slot is empty.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
