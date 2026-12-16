---
id: proxy-0-5-7e9d7a0f-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for stakers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signer that moves to real code loses signed delegation; delegate() stays. Both fail at the
  block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  name: Proxy_0_5
  code: verified
  code_url: https://etherscan.io/address/0xf924981cfd341fe3f3417f77696e35b68cc6d1fa#code
  proxy_of: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  copies: 2
  family: e980ee31e92a4242a6a50ce7f9f2feab
  upgradeable: 'yes'
  admin: '0x7a1d27e928ccfeaa2c5182031aeb6f2ecb07ea13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If delegation is restored, point stakers whose accounts take real code to delegate() instead of delegateBySig.
evidence_level: source
checks:
- id: impl
  call: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  fn: implementation()(address)
  args: []
  is: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  says: the proxy runs the StakingVoteDelegator implementation at 0xf924981c
  for:
  - proxy_of
  - what
- id: ecdsa
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegator.sol
  line: 81
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegator.sol
  line: 82
  has: 'require(signatory != ZERO_ADDRESS, "Staking::delegateBySig: invalid signature");'
  says: a signature that recovers nothing is refused
  for:
  - what
- id: sig-delegates
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegator.sol
  line: 85
  has: return _delegate(signatory, delegatee);
  says: the recovered signer is the delegator
  for:
  - evidence-1
  - what
- id: twin
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegator.sol
  lines:
  - 34
  - 39
  has: return _delegate(msg.sender, delegatee);
  says: delegate() does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance-call
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegator.sol
  line: 146
  has: uint256 delegatorBalance = staking.votingFromStakedBalanceOf(delegator);
  says: every delegation asks the staking contract for the delegator's voting balance before changing state
  for:
  - evidence-2
  - justification
  - what
- id: staking-const
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: StakingVoteDelegatorConstants.sol
  line: 14
  has: IStaking constant staking = IStaking(0xe95Ebce2B02Ee07dEF5Ed6B53289801F7Fc137A4);
  says: the staking contract is a constant, 0xe95ebce2
  for:
  - evidence-2
  - what
- id: staking-reverts
  call: '0xe95ebce2b02ee07def5ed6b53289801f7fc137a4'
  fn: votingFromStakedBalanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the staking contract does not answer the balance call at the block
  for:
  - evidence-2
  - justification
  - what
- id: staking-owner
  call: '0xe95ebce2b02ee07def5ed6b53289801f7fc137a4'
  fn: owner()(address)
  args: []
  is: '0x2a599ceba64cab8c88549c2c7314ea02a161fc70'
  says: the staking proxy has a non-zero owner, 0x2a599ceb, who can change its implementation
  for:
  - action
- id: sig-unpaused
  call: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  fn: _isPaused(bytes4)(bool)
  args:
  - '0xc3cda520'
  is: false
  says: delegateBySig is not paused, so the revert comes from the staking call
  for:
  - what
- id: twin-unpaused
  call: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  fn: _isPaused(bytes4)(bool)
  args:
  - '0x5c19a95c'
  is: false
  says: delegate() is not paused, so the revert comes from the staking call
  for:
  - what
- id: proxy-owner
  call: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  fn: owner()(address)
  args: []
  is: '0x7a1d27e928ccfeaa2c5182031aeb6f2ecb07ea13'
  says: the proxy owner, who can replace the implementation and unpause selectors, is 0x7a1d27e9
  for:
  - action
  - upgradeable
- id: in-use
  call: '0xe95ebce2b02ee07def5ed6b53289801f7fc137a4'
  fn: voteDelegator()(address)
  args: []
  is: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  says: the staking contract names this proxy as its vote delegator
  for:
  - notes
- id: pausable
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: PausableGuardian.sol
  line: 20
  has: require(!_isPaused(msg.sig), "paused");
  says: each delegation function has its own pause flag
  for:
  - what
- id: unpause
  source: '0xf924981cfd341fe3f3417f77696e35b68cc6d1fa'
  file: PausableGuardian.sol
  lines:
  - 44
  - 46
  has: require(msg.sender == getGuardian() || msg.sender == owner(), "unauthorized");
  says: the owner or the guardian sets the pause flags
  for:
  - action
- id: replace-impl
  source: '0x7e9d7a0ff725f88cc6ab3ccf714a1fea68ac160b'
  file: Proxy_0_5.sol
  line: 208
  has: function replaceImplementation(address impl) public onlyOwner {
  says: the proxy owner can replace the implementation
  for:
  - action
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7e9d7a0f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this vote-delegator proxy''s delegateBySig
    recovers the delegator with ECDSA only beside the direct delegate(). Dormant: every delegation calls the staking
    contract, which reverts on votingFromStakedBalanceOf at the block; its owner can upgrade it. The refuter agreed;
    the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig ecrecovers the delegator (StakingVoteDelegator.sol:81-85) beside delegate() (34-39); both call the staking contract (146), whose balance call reverts at the block, as the card says"
  claims: "6001a5cad9e935a371cab104e859a7bfc0a7e0e8f0edd31537aa3b8a4cf455b5"
related: []
---

## What happens

This proxy records whom each staker delegates votes to, by a direct call or by an ECDSA signature. A staker whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. At the block every delegation fails: the staking contract it asks first reverts on that balance call.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf924981cfd341fe3f3417f77696e35b68cc6d1fa#code) delegates for the address ecrecover returns; delegate() does the same for the caller.
- [The staking contract](https://etherscan.io/address/0xe95ebce2b02ee07def5ed6b53289801f7fc137a4#code) reverts on votingFromStakedBalanceOf, which every delegation calls first.

## Reviewer notes

### Mechanism

The proxy delegatecalls everything to its implementation 0xf924981c (proxy lines 189-206). delegateBySig (lines 50-86) builds an EIP-712 digest, recovers the signer with ecrecover, requires it non-zero, consumes its nonce, checks expiry and calls _delegate(signatory, delegatee). delegate (lines 34-39) calls _delegate(msg.sender, delegatee). Both carry a per-selector pause flag, unset at the block. _delegate (lines 140-170) calls the constant staking contract's votingFromStakedBalanceOf (line 146) before any state change; at the block that call reverts, so every delegation fails: the path is dormant. The staking contract still names this proxy as its vote delegator. The staking proxy's owner (0x2a599ceb) can change the staking implementation; this proxy's owner (0x7a1d27e9) can replace this implementation (proxy line 208) and, with the guardian, set the pause flags.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig asks only ecrecover (lines 81-85).
- Ruled out: PQ-17: the recovered address is not compared with a stored key; it is the delegator itself, and delegate() is the direct twin.
- Ruled out: PQ-15: the signature is checked in the same call that uses it.
- Ruled out: not in use: the staking contract's voteDelegator() returns this proxy at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
