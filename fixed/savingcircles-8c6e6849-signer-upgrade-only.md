---
id: savingcircles-8c6e6849-signer-upgrade-only
format: 2
title: Circle invites stop working once a circle owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a circle's owner moves its account to real code; that circle then admits no new members.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  name: SavingCircles
  project: breadchain
  code: verified
  code_url: https://etherscan.io/address/0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00#code
  proxy_of: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  copies: 1
  upgradeable: 'yes'
  admin: '0xce91f426ce3dc19e8403b28ec4513686b620decd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Warn circle owners that once their account takes real code, their circle can no longer admit members by
  invite.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 169
  has: address _signer = ECDSA.recover(_digest, _signature);
  says: the invite's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 171
  has: if (_signer != _circle.owner) revert InvalidSigner();
  says: the recovered signer must be the circle's stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: join
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 176
  has: isMember[_id][msg.sender] = true;
  says: redeeming the invite makes the caller a member
  for:
  - action
  - what
- id: create-owner
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  lines:
  - 85
  - 88
  has: circleMembers[_id].push(owner);
  says: create adds only the circle's owner as a member
  for:
  - what
- id: store
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 90
  has: circles[_id] = _circle;
  says: the circle, with its owner, is written at creation
  for:
  - justification
- id: delete
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 155
  has: delete circles[_id];
  says: the circle is cleared only at decommission
  for:
  - justification
- id: decom-active
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 136
  has: function decommission(uint256 _id) external override nonReentrant onlyActive(_id) {
  says: decommission applies only to an active circle
  for:
  - notes
- id: not-started
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 166
  has: if (isActive[_id]) revert AlreadyActive();
  says: invites are redeemed only before the circle starts
  for:
  - notes
- id: min
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 102
  has: if (circleMembers[_id].length < MINIMUM_MEMBERS) revert InvalidMemberCount();
  says: a circle starts only with at least two members
  for:
  - notes
- id: allow
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 67
  has: function setTokenAllowed(address _token, bool _allowed) external override onlyOwner {
  says: only the contract owner allows tokens
  for:
  - notes
- id: create-token
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 78
  has: if (!allowedTokens[_circle.token]) revert TokenNotAllowed();
  says: a circle needs an allowed token
  for:
  - notes
- id: precompile
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with all remaining gas
  for:
  - what
- id: team
  source: '0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  file: src/contracts/SavingCircles.sol
  line: 15
  has: '@author Breadchain Collective'
  says: the verified source names Breadchain Collective as its author
  for:
  - project
- id: nextid
  call: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  fn: nextId()(uint256)
  is: '0'
  says: no circle has been created at the block
  for:
  - what
- id: owner
  call: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  fn: owner()(address)
  is: '0xb11865e35a9daad8050aa67a6808776ec0ad2e34'
  says: the proxy is initialized and has an owner
  for:
  - notes
- id: owner-code
  code: '0xb11865e35a9daad8050aa67a6808776ec0ad2e34'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb11865e35a9daad8050aa67a6808776ec0ad2e34'
  is: 5
  says: the owner has sent transactions
  for:
  - notes
- id: impl
  storage: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00'
  says: the proxy runs the SavingCircles implementation
  for:
  - notes
- id: usdc
  call: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  fn: allowedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 'false'
  says: USDC is not allowed at the block
  for:
  - notes
- id: no-allow-early
  logs: '0x8c6e6849f488419cd2e9dbbb79a8e73b10c9dd51'
  topic: '0x9a8e30a8658b96ab3f034ce4bac6806278b4aee5880ccdd1ac35e4ed5bb31d23'
  from: 24075918
  to: 24077917
  count: 0
  says: no token was allowed in the proxy's first 2,000 blocks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8c6e6849, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signer-upgrade-only (PQ-17), INFORMATIONAL, candidate (open question: which tokens are
    allowed); SavingCircles proxy, invite signer is the circle''s stored owner, replaceable only by upgrade; no
    circle yet, path dormant; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: redeemInvite (SavingCircles.sol:169-171) is the only member-add path and needs an ECDSA signer equal to the stored owner. There is no ERC-1271 or direct twin; nextId 0 and the path is stated dormant."
  claims: "13b24f184aac09bae4cadf2ab2c1b7316b9c6f035c4d98dcb242919cc293b6c8"
related: []
---

## What happens

This contract runs rotating savings circles; a member joins only by redeeming an invite the circle's owner signed with ECDSA. No circle has been created yet. If an owner's account takes real code, its invites stop counting and its circle admits nobody new; an EIP-7702 delegation keeps working.

## Evidence

- [redeemInvite](https://etherscan.io/address/0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00#code) recovers the invite's signer with ECDSA and refuses it unless it is the circle's owner.

## Reviewer notes

### Mechanism

The address is a transparent proxy to SavingCircles 0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00. create (lines 74-94) is open to anyone, needs a token the owner allowed (line 78, setTokenAllowed line 67, onlyOwner) and adds only the named circle owner as a member (lines 85-88). Other members join only through redeemInvite (lines 160-181): before the circle starts (line 166) it recovers the EIP-712 invite with OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 148), and reverts unless the signer is circles[id].owner (line 171). That owner is written only at create (line 90) and cleared only by decommission of an active circle (lines 136, 155); no function replaces it, so only an upgrade of the proxy changes the trusted key. start needs two members (line 102), so a circle whose owner moved to real code before any invite was redeemed can never start. At the block nextId is 0: no circle exists. The contract owner is an account without code, nonce 5, which can allow tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or direct path for an owner with code: redeemInvite has none, and no other function adds a member (lines 160-181, 85-88).
- Ruled out: a fixed gas amount for the recovery: ecrecover gets all remaining gas (ECDSA.sol line 148).
- Ruled out: the path closed for good: no circle exists (nextId 0), but create is open to anyone and the live owner can allow tokens, so it is dormant, not closed.
- Ruled out: a replaceable stored key (the row's old issue): a circle's owner has no setter, so the key changes only by an upgrade.
- Ruled out: the implementation 0x4e0e366b3c0f9d0a4f6b942509d72a89a1a7dd00 alone: removed as not used alone; this proxy is its use.

### Questions

- Which tokens has the owner allowed (TokenAllowed logs of this proxy since block 24,075,918)? USDC, USDT, DAI, WETH, sUSDS and sDAI are not allowed at the block, and none was allowed in its first 2,000 blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
