---
id: nexushub-0a415a04-rotate-signer-before-migrating
format: 2
title: Urbit ID owners whose accounts take real code must join nexuses via a proxy
status: confirmed
severity: INFORMATIONAL
justification: Only an ID owner that moves its account to real code is refused; a management proxy it names can
  sign.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  name: NexusHub
  code: verified
  code_url: https://etherscan.io/address/0x0a415a04823ffa5437b3bc7f7546333ebcc9610b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Urbit ID owners moving their accounts to real code to name a management proxy in Azimuth to sign their
  onboarding.
evidence_level: source
checks:
- id: onboard
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 398
  - 407
  has: permissionedAccess(nexusKey)
  says: onboardExistingUrbitID is limited to the nexus inviter, owner or proxy
  for:
  - evidence-1
  - what
- id: rec
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  line: 428
  has: address signer = ECDSA.recover(digest, signature);
  says: onboardExistingUrbitID recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 429
  - 431
  has: i_azimuth.isManagementProxy(existingUrbitId, signer));
  says: the signer must be the ID's Azimuth owner or management proxy
  for:
  - action
  - evidence-1
  - justification
  - what
- id: perm
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 182
  - 190
  has: if (msg.sender != n.nexusInviter &&
  says: permissionedAccess admits only the nexus inviter, owner or management proxy
  for:
  - evidence-1
  - evidence-2
  - what
- id: quit
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 443
  - 451
  has: permissionedAccess(nexusKey)
  says: permissionedQuitNexus has the same access gate
  for:
  - notes
- id: quit-rec
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  line: 470
  has: address signer = ECDSA.recover(digest, signature);
  says: permissionedQuitNexus recovers the signer with ECDSA
  for:
  - notes
- id: quit-cmp
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 471
  - 473
  has: i_azimuth.isManagementProxy(quittingUrbitId, signer));
  says: the quit signer must be the ID's owner or management proxy
  for:
  - notes
- id: rage
  source: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  file: src/NexusHub.sol
  lines:
  - 485
  - 496
  has: i_azimuth.isManagementProxy(rageQuitUrbitId, msg.sender);
  says: rageQuitNexus lets the ID's owner or proxy quit directly
  for:
  - notes
- id: setproxy
  ref: https://github.com/urbit/azimuth/blob/bcf1d7bcf64cd73a3688434feb786be39a116819/contracts/Ecliptic.sol#L782-L788
  says: Ecliptic.setManagementProxy lets the point's owner or manager (by msg.sender) set its management proxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecliptic
  call: '0x223c067f8cf28ae173ee5cafea60ca44c335fecb'
  fn: owner()(address)
  is: '0x33EeCbf908478C10614626A9D304bfe18B78DD73'
  says: Azimuth's owner, which sets management proxies, is Ecliptic at 0x33ee...dd73
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setproxy-sel
  selector: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  fn: setManagementProxy(uint32,address)
  says: the live Ecliptic has setManagementProxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: azimuth-code
  bytecode: '0x0a415a04823ffa5437b3bc7f7546333ebcc9610b'
  has: 223c067f8cf28ae173ee5cafea60ca44c335fecb
  says: the runtime code embeds Azimuth at 0x223c...fecb as the immutable i_azimuth
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a415a04, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is wrong; the check also accepts the ID''s Azimuth management proxy (NexusHub.sol
    429-430), a key the owner can set directly in Azimuth via Ecliptic.setManagementProxy, so an owner whose account
    takes real code can still join; SpacePort''s identical onboardExistingUrbitID was settled as PQ-17.; unfixed:
    no-vouch is wrong; as PQ-17 the owner can replace the signing key (name a management proxy in Azimuth) on a
    direct call, so the amended text covers it and the card belongs in fixed/, (the card was edited after this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only (PQ-21) to rotate-signer-before-migrating (PQ-17) INFORMATIONAL,
    covered (no unfixed; for fixed/ by the sweep): onboardExistingUrbitID accepts the ECDSA signer to be the ID''s
    Azimuth owner OR its management proxy (NexusHub.sol 428-431), and permissionedAccess admits the nexus inviter,
    owner or management proxy as caller (182-190). The management proxy is set in Azimuth through Ecliptic.setManagementProxy
    (Azimuth owner 0x33ee...dd73 has the selector; the runtime code embeds Azimuth 0x223c...fecb), which the point''s
    owner or manager calls directly, so an owner whose account takes real code can name a proxy that signs; the
    same pattern as the SpacePort cards in fixed/. Impact liveness. Refuter objected to PQ-21/no-vouch and to the
    rageQuitNexus action; reader agreed and rewrote the card with the setproxy/ecliptic/setproxy-sel/azimuth-code
    checks; refuter''s answer kept as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onboardExistingUrbitID accepts the ID's Azimuth owner or management proxy as ECDSA signer; setManagementProxy lets the owner name a proxy; checks pass."
  claims: "28d8f4c3661f4f221fdc92cd9db41edfc61a785e0d3de6af1df6e61359e60a14"
related: []
---

## What happens

An Urbit ID owner or its management proxy signs to join a nexus. onboardExistingUrbitID accepts the ID's Azimuth owner or management proxy as signer; the nexus inviter, owner or proxy sends it. An owner with real code is refused, but it can name a management proxy in Azimuth to sign instead.

## Evidence

- [onboardExistingUrbitID](https://etherscan.io/address/0x0a415a04823ffa5437b3bc7f7546333ebcc9610b#code) recovers the signer with ECDSA and accepts the ID's Azimuth owner or management proxy.
- [permissionedAccess](https://etherscan.io/address/0x0a415a04823ffa5437b3bc7f7546333ebcc9610b#code) admits the nexus inviter, the nexus owner or its management proxy as the caller.
- Azimuth's [setManagementProxy](https://github.com/urbit/azimuth/blob/bcf1d7bcf64cd73a3688434feb786be39a116819/contracts/Ecliptic.sol#L782-L788) lets an ID's owner or manager name the proxy key.

## Reviewer notes

### Mechanism

onboardExistingUrbitID and permissionedQuitNexus carry permissionedAccess(nexusKey), which admits n.nexusInviter, an Azimuth owner of n.ownerId, or its management proxy when allowed. Both build a struct hash, convert it to an eth-signed hash, recover signer = ECDSA.recover(digest, signature), which calls ecrecover, and require signer to be i_azimuth.getOwner(existingUrbitId) or i_azimuth.isManagementProxy(existingUrbitId, signer). The signer is the Urbit ID's owner or its management proxy, and the caller is the nexus inviter, owner or proxy. The management proxy is set in Azimuth through Ecliptic.setManagementProxy (the live Azimuth's owner, 0x33ee...dd73, has the selector), which the point's owner or manager calls directly, so an owner whose account takes real code can name an EOA or delegated key that signs. rageQuitNexus requires msg.sender to be the ID's owner or management proxy and removes the member directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: Entry only by one's own signature: the ID's management proxy, a key its owner can replace in Azimuth, is accepted too (NexusHub.sol 429-431), so an owner with real code can still join.
- Ruled out: A direct call to onboard: none; rageQuitNexus requires the caller to be the ID's owner or management proxy and only removes an existing member.
- Ruled out: No funds are held at the address; the loss is the onboarding and the permissioned quit.
- Ruled out: State at the block: any existing nexus with an invite and a non-banned Urbit ID is open to its inviter, owner or proxy.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
