---
id: kalidao-11e19223-signed-shortcut-lost
format: 2
title: DAO members whose accounts take real code lose signed permits and votes
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a member moves its account to real code; approve, delegate and vote by direct call
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  name: KaliDAO
  code: verified
  code_url: https://etherscan.io/address/0x2d91d263909b589edb18e66b9a157cb43619a875#code
  proxy_of: '0x2d91d263909b589edb18e66b9a157cb43619a875'
  copies: 6
  family: 4fee0f2d4b29c131548526284e62235b
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve, delegate and vote by direct call, not signed forms, once a member account moves to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  has: 363d3d373d3d3d363d732d91d263909b589edb18e66b9a157cb43619a8755af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 minimal clone that delegates every call to 0x2d91d263…a875
  for:
  - evidence-2
  - what
- id: clone-size
  code: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  is: contract
  bytes: 45
  says: 'the clone''s runtime code is 45 bytes: the forwarder alone, no logic of its own'
  for:
  - evidence-2
- id: impl-code
  code: '0x2d91d263909b589edb18e66b9a157cb43619a875'
  is: contract
  says: the KaliDAO implementation the clone forwards to has code at the block
  for:
  - evidence-2
- id: no1271-final
  bytecode: '0x2d91d263909b589edb18e66b9a157cb43619a875'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector isValidSignature(bytes32,bytes)
  for:
  - what
- id: no1271-legacy
  bytecode: '0x2d91d263909b589edb18e66b9a157cb43619a875'
  has: 0b135d3f
  absent: true
  says: nor 0x0b135d3f, the form in which some compilers store that selector shifted by one bit
  for:
  - what
- id: no1271-legacy2
  bytecode: '0x2d91d263909b589edb18e66b9a157cb43619a875'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: permit-rec
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  line: 205
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - what
- id: permit-cmp
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  line: 207
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidSignature();
  says: permit requires the recovered address to be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-twin
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 133
  - 134
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-rec
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 275
  - 284
  has: _delegate(signatory, delegatee);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - justification
  - what
- id: delegate-twin
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 257
  - 258
  has: _delegate(msg.sender, delegatee);
  says: delegate does the same for the caller by a direct call
  for:
  - action
  - justification
  - what
- id: vote-rec
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  line: 879
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: voteBySig recovers the signer with ecrecover
  for:
  - what
- id: vote-cmp
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 881
  - 883
  has: if (recoveredAddress == address(0) || recoveredAddress != signer) revert InvalidSignature();
  says: voteBySig requires the recovered address to be the voter named in the call, then records that voter's vote
  for:
  - evidence-1
  - justification
  - what
- id: vote-twin
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 851
  - 852
  has: _vote(msg.sender, proposal, approve);
  says: vote records the same vote by a direct call from the member
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vote-window
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  line: 900
  has: if (block.timestamp > prop.creationTime + votingPeriod) revert NotVoteable();
  says: a vote counts only inside a sponsored proposal's voting window; a proposal never created has creation time
    0
  for:
  - what
- id: pause-gate
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  lines:
  - 157
  - 161
  has: ) public notPaused virtual returns (bool) {
  says: transferFrom reverts while the shares are paused
  for:
  - evidence-3
- id: init-done
  call: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  fn: votingPeriod()(uint32)
  is: 259200
  says: the clone was initialized at its own address, with a voting period of 259,200 seconds (3 days)
  for:
  - evidence-2
  - what
- id: proposals
  call: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  fn: proposalCount()(uint256)
  is: 0
  says: no proposal has ever been made, so no voting window is open
  for:
  - evidence-3
  - what
- id: paused
  call: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  fn: paused()(bool)
  is: true
  says: share transfers are paused, so an allowance set by permit cannot be spent until a proposal unpauses them
  for:
  - evidence-3
- id: transfer-gate
  source: '0x11e192237e458be58ee40644f649b68b116fd4e1'
  file: kali.sol
  line: 141
  has: function transfer(address to, uint256 amount) public notPaused virtual returns (bool) {
  says: transfer reverts while the shares are paused
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-11e19223, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KaliDAO clone set up at its own address: permit, delegateBySig and voteBySig ECDSA-only beside
    approve, delegate and vote; voting dormant (no proposal), transfers paused. PQ-19 migration notice, INFORMATIONAL
    (was LOW). Refuter disagreed on one evidence line; corrected; a fresh refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit, delegateBySig, voteBySig compare ecrecover to the named account, twins direct; clone set up; proposalCount 0 and paused read"
  claims: "5e444813a27cf6d02bb211f56ad30d3ee54df7e57ce3f52f15b8cc682ab7cfca"
related: []
---

## What happens

This DAO's shares take ECDSA-signed permits, delegations and votes, never asking an account through ERC-1271. A member whose account takes real code loses them but can still approve, delegate and vote directly; an EIP-7702 delegation keeps working. No proposal exists, so voting is dormant.

## Evidence

- [permit and voteBySig](https://etherscan.io/address/0x2d91d263909b589edb18e66b9a157cb43619a875#code) require the ecrecover result to be the named owner or voter; approve and vote act directly.
- [This address](https://etherscan.io/address/0x11e192237e458be58ee40644f649b68b116fd4e1#code) is a minimal clone that runs the KaliDAO code; it was set up with a 259,200-second voting period.
- [At the block](https://etherscan.io/address/0x11e192237e458be58ee40644f649b68b116fd4e1#readProxyContract) no proposal exists and share transfers are paused.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone; its code runs at 0x2d91d263 (KaliDAO). permit (lines 184-213) recovers with ecrecover (205) and requires the owner named in the call (207) before setting the allowance (209); approve (133-139) sets it directly. delegateBySig (261-285) recovers (275), checks the signer's nonce (281) and delegates for the signer (284); delegate (257-259) does it for msg.sender. voteBySig (855-884) recovers (879), requires the signer named in the call (881) and calls _vote (883); vote (851-853) calls _vote for msg.sender. _vote needs shares (893), no earlier vote (895) and a sponsored proposal inside its voting window (900). Guards on the signed paths: deadline and nonce for permit and delegateBySig; no pause check on either. The pause flag (paused, 82) blocks transfer (141) and transferFrom (161) but not burnFrom (420-425), which also spends an allowance; a PAUSE proposal flips it (982-983). Any member proposes with self-sponsorship (794), which reopens signed voting.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the implementation's runtime code holds neither 0x1626ba7e nor 0x0b135d3f nor 0x20c13b0b, and the source has no isValidSignature.
- Ruled out: PQ-17 or PQ-16: each signed act has a direct twin for the same party (approve, delegate, vote).
- Ruled out: a fixed gas amount for the recovery: the source uses Solidity's ecrecover, which forwards all gas.
- Ruled out: this address being an unused implementation: it is a clone that was initialized itself (votingPeriod is set), so it keeps its own card; the KaliDAO implementation at 0x2d91d263 and other clones of it are separate addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
