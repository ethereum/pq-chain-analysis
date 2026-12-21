---
id: fintochpool-b8f702ee-fixed-signer
format: 2
title: Pool's fixed owner keys stop working if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move to real code; the owner list cannot be changed, only deleted.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8f702eef6c441fd235688c778415194ad81885c'
  name: FintochPool
  code: verified
  code_url: https://etherscan.io/address/0xb8f702eef6c441fd235688c778415194ad81885c#code
  copies: 2
  family: d0abed20ff22a7702daeee8dd35e9ffb
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move out any funds with spend or spendERC20 before a second of the three owner accounts takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  line: 281
  has: addrs[i] = ecrecover(message, vs[i] + 27, rs[i], ss[i]);
  says: each owner signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 302
  - 309
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 87
  - 90
  has: required = _required;
  says: the constructor sets the owners and the required count
  for:
  - evidence-2
  - what
- id: renounce
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 100
  - 114
  has: delete owners;
  says: renounceOwnership only deletes every owner
  for:
  - evidence-2
  - justification
  - what
- id: noset
  selector: '0xb8f702eef6c441fd235688c778415194ad81885c'
  fn: addOwner(address)
  absent: true
  says: the runtime code has no addOwner function
  for:
  - evidence-2
  - justification
  - what
- id: spend
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 179
  - 184
  has: require(_validSignature(address(0x0), destination, value, vs, rs, ss), "invalid signatures");
  says: spend pays ETH on the owners' signatures
  for:
  - action
  - what
- id: spenderc20
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 195
  - 202
  has: require(_validSignature(erc20contract, destination, value, vs, rs, ss), "invalid signatures");
  says: spendERC20 pays tokens on the owners' signatures
  for:
  - action
  - what
- id: owners
  call: '0xb8f702eef6c441fd235688c778415194ad81885c'
  fn: getOwners()(address[])
  is:
  - '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  - '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  - '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  says: three owners are stored at the block
  for:
  - action
  - what
- id: required
  call: '0xb8f702eef6c441fd235688c778415194ad81885c'
  fn: getRequired()(uint256)
  is: 2
  says: two signatures are required
  for:
  - action
  - what
- id: o1
  code: '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8f702eef6c441fd235688c778415194ad81885c'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: supply
  call: '0xb8f702eef6c441fd235688c778415194ad81885c'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens are outstanding
  for:
  - what
- id: redeem
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 210
  - 218
  has: _burn(msg.sender, value);
  says: redemption burns the caller's tokens and pays ETH with no signature check
  for:
  - what
- id: mint-open
  source: '0xb8f702eef6c441fd235688c778415194ad81885c'
  file: protocol/pool/FintochPool.sol
  line: 226
  has: function mint(address destination, uint256 value) external payable {
  says: anyone can mint pool tokens by depositing ETH
  for:
  - what
- id: src-eth
  call: '0xb8f702eef6c441fd235688c778415194ad81885c'
  fn: SRC_TOKEN()(address)
  is: '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  says: the pool's source token is ETH, so redemption pays ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b8f702ee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: payouts do not all need owners; redemption() pays ETH to FTH-DC holders by burning tokens
    with no signature. Say spend and spendERC20 need two of three owner signatures, while depositors redeem without
    owners. (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FintochPool (verified): spend and spendERC20 need ECDSA signatures of two of its three owners, which
    the constructor fixes (no setter; renounceOwnership only deletes all): moved to fixed-signer. Signed path open
    but unused (spendNonce 0); holds no ETH, no pool tokens issued. Refuter objected that the card said all payouts
    need the owners, while redemption pays depositors ETH with no signature: corrected by the reader, with redemption
    and open-mint checks added. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FintochPool (verified): spend and spendERC20 need ECDSA signatures of two of its three owners, which the constructor fixes (no setter; renounceOwnership only deletes all): moved to fixed-signer. Si..."
  claims: "c6718c719899b947c9859e3c543ce4d2093cca96640ac6596e4c882bc13303d2"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FintochPool: spend and spendERC20 need two of three fixed owner signatures; depositors redeem without them and the pool holds no ETH or shares."
  claims: "c6718c719899b947c9859e3c543ce4d2093cca96640ac6596e4c882bc13303d2"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose their spend path and send the transaction themselves: spend and spendERC20 (protocol/pool/FintochPool.sol:179-204) are open to any caller and check only distinct owner signatures (lines 268-285, 302-318), so each migrated owner's wallet vouches for its signature in the transaction an owner sends. Nothing else locks: spend forwards all gas (line 184), and pool-token holders redeem without any signature (lines 210-224)."
related: []
---

## What happens

Its spend and spendERC20 pay out only when two of its three owners sign with ECDSA; depositors redeem ETH without them. The owners are fixed at deployment, so if two owners move to real code, nothing can spend; an EIP-7702 delegation keeps working. It holds no ETH and no pool tokens are issued.

## Evidence

- [_validMsgSignature](https://etherscan.io/address/0xb8f702eef6c441fd235688c778415194ad81885c#code) recovers each signature with ecrecover and accepts only distinct stored owners.
- [The constructor](https://etherscan.io/address/0xb8f702eef6c441fd235688c778415194ad81885c#code) sets the owners and the required count; no function adds or replaces an owner.

## Reviewer notes

### Mechanism

spend (lines 179-187), spendERC20 (195-204) and setAllowInternalCall (167-172) call _validSignature, which hashes this address, token, destination, value and spendNonce with the eth_sign prefix and calls _validMsgSignature (268-285). That needs at least `required` signatures, recovers each with ecrecover (line 281) and _distinctOwners (302-318) requires every recovered address to be a distinct entry of isOwner. The owners and `required` (immutable) are set only in the constructor (74-91); the only other write is renounceOwnership (100-114), which deletes all owners on the same signatures. At the block the owners are three accounts without code, required is 2, spendNonce is 0 and allowInternalCall is 1; no pause or other guard sits on the signed path. An owner whose account takes real code recovers to an address that ecrecover no longer returns under EIP-8151, so its signature does not count; with two such owners the threshold cannot be met and only redemption (which sends ETH to holders of the pool token) still moves value.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners: _validMsgSignature and _distinctOwners have none (lines 268-318).
- Ruled out: a setter that replaces owners: the source has none besides renounceOwnership, which only deletes them (lines 100-114); the contract is not a proxy.
- Ruled out: a dormant or closed path: getOwners returns three owners, none with code, and no pause flag guards spend or spendERC20.
- Ruled out: a direct path for the owners: spend, spendERC20 and setAllowInternalCall check only signatures, not msg.sender.
- Ruled out: permit: the pool token (FTHToken) has no permit, so no signed shortcut for holders.
- Ruled out: project: no source line names the team (only token and contract names), so it is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
