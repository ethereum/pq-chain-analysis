---
id: upstreamcollectivetoken-c5a6349a-rotate-signer-before-migrating
format: 2
title: Collective's members must be replaced before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: A member's signature stops counting once its account takes real code; the owner can add a new member
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  name: UpstreamCollectiveToken
  code: verified
  code_url: https://etherscan.io/address/0xf404bbc42bb7536e7b838e966dd6372449494e57#code
  proxy_of: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  copies: 11
  family: fa2a7e01221b6af2ea7ca0e0db289efb
  upgradeable: 'yes'
  admin: '0x8a7e2f5522a2b88c304b6e55012e4de998b9e13e'
value:
  usd: 24741
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Add a new key with addMember and drop the old one with removeMember before a member moves its account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  line: 371
  has: address recoveredAddress = Utils.recoverSigner(_msgHash, _signature, 0);
  says: isValidSignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  line: 372
  has: require(members[recoveredAddress], "Invalid signer");
  says: the recovered address must be a stored member
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 156
  - 165
  has: members[targetMember] = true;
  says: the owner adds a member while not paused
  for:
  - action
  - justification
  - what
- id: remove
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 167
  - 176
  has: delete members[targetMember];
  says: the owner removes a member while not paused
  for:
  - action
  - what
- id: owner
  call: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  fn: owner()(address)
  is: '0x68a90b88c092d6601894d8d9bebe6547119d54e9'
  says: the owner is this Safe
  for:
  - action
  - justification
- id: ownerlive
  call: '0x68a90b88c092d6601894d8d9bebe6547119d54e9'
  fn: nonce()(uint256)
  is: '309'
  says: the owner Safe has executed transactions
  for:
  - notes
- id: ownerlive-before
  call: '0x68a90b88c092d6601894d8d9bebe6547119d54e9'
  fn: nonce()(uint256)
  is: '304'
  at: 26000000
  says: the owner Safe executed five transactions since block 26,000,000
  for:
  - notes
- id: notpaused
  call: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused, so the member setters can run
  for:
  - action
- id: delegated
  code: '0xa494876207ae80d8669dd347fe11fadae31c48e7'
  is: delegation
  says: the member recovered in past calls holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: ismember
  call: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  fn: members(address)(bool)
  args:
  - '0xa494876207ae80d8669dd347fe11fadae31c48e7'
  is: 'true'
  says: that address is a member at the block
  for:
  - notes
- id: deposit
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 187
  - 191
  has: if (!members[_msgSender()] && gateDeposits) {
  says: members deposit ETH by a direct call
  for:
  - what
  - whose
- id: withdraw
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 237
  - 262
  has: uint256 totalMemberTokens = this.balanceOf(_msgSender());
  says: holders withdraw their share of the ETH by a direct call
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5a6349a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UpstreamCollectiveToken proxy (verified implementation 0xf404bbc4): the collective''s ERC-1271
    isValidSignature accepts a signature made in its name when ECDSA recovers a stored member; the owner, a live
    Safe, adds and removes members while unpaused, as it is at the block. A member that takes real code stops signing
    for the collective: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The one member seen
    (0xa494...48e7) already holds an EIP-7702 delegation, which still recovers. Deposits and withdrawals need no
    signature, so whose is users. Its permit is the address''s other row (signed-shortcut-lost), a different check.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (UpstreamCollectiveToken.sol 364-374) requires an ECDSA-recovered member; addMember/removeMember (156-176) are onlyOwner, owner a live Safe proxy, not paused"
  claims: "9c9bf55db809c6696f56886241df6a4a9247e44e9bcc73488cf9b545a11625d5"
related: []
---

## What happens

The collective accepts a signature made in its name when ECDSA recovers a stored member, and the owner adds or removes members. A member that moves its account to real code no longer signs for it; an EIP-7702 delegation keeps working. Deposits and withdrawals need no signature.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf404bbc42bb7536e7b838e966dd6372449494e57#code) recovers the signer with ECDSA and requires it to be a member.

## Reviewer notes

### Mechanism

isValidSignature (UpstreamCollectiveToken.sol lines 364-374) recovers one 65-byte signature with ecrecover (Utils.recoverSigner) and requires members[recovered]. addMember and removeMember (lines 156-176) are onlyOwner and whenNotPaused; the owner at the block is a Safe proxy with recent transactions (nonce 304 at block 26,000,000, 309 at the block) and the contract is not paused. The member recovered in 30 past calls (0xa494876207ae80d8669dd347fe11fadae31c48e7) is still a member and already holds an EIP-7702 delegation, which still recovers. deposit and withdraw use msg.sender only.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for members with code: isValidSignature has none (lines 364-374).
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: a dead owner: the owner is a Safe whose nonce moved from 304 to 309 between block 26,000,000 and the block.
- Ruled out: the same address's signed-shortcut-lost row covers its permit; this card covers only isValidSignature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
