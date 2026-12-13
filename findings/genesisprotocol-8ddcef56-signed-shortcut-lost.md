---
id: genesisprotocol-8ddcef56-signed-shortcut-lost
format: 2
title: Stakers lose signed staking once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a staker moves its account to real code, and staking by a direct call stays open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  name: GenesisProtocol
  project: daostack
  code: verified
  code_url: https://etherscan.io/address/0x8ddcef56944094df8ef8836a6f8168a75a133192#code
  copies: 3
  family: 396caae31fe7166c04b22ee1fb24f819
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stakers that once their accounts take real code, signed staking stops accepting them, and that they
  stake by calling stake() directly.
evidence_level: source
checks:
- id: sig
  source: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  file: GenesisProtocol.sol
  lines:
  - 1402
  - 1407
  has: address staker = delegationDigest.recover(_signature);
  says: stakeWithSignature stakes for the address recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  file: GenesisProtocol.sol
  line: 68
  has: return ecrecover(hash, v, r, s);
  says: the recovery is plain ECDSA through ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  file: GenesisProtocol.sol
  lines:
  - 1348
  - 1350
  has: return _stake(_proposalId, _vote, _amount, msg.sender);
  says: stake() performs the same staking for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  file: GenesisProtocol.sol
  line: 1190
  has: require(stakingToken.transferFrom(_staker, address(this), amount)
  says: staking pulls the staker's own tokens into the contract
  for:
  - evidence-2
  - what
  - whose
- id: token
  call: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  fn: stakingToken()(address)
  is: '0x543Ff227F64Aa17eA132Bf9886cAb5DB55DCAddf'
  says: the staking token is GEN
  for:
  - evidence-2
  - whose
- id: gen
  call: '0x543ff227f64aa17ea132bf9886cab5db55dcaddf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  is: '2191546340350877214570'
  says: the contract holds about 2,191 GEN
  for:
  - evidence-2
  - whose
- id: team
  source: '0x8ddcef56944094df8ef8836a6f8168a75a133192'
  file: GenesisProtocol.sol
  line: 1305
  has: '@daostack/infra/contracts/votingMachines/GenesisProtocol.sol'
  says: the verified source is DAOstack's infra package
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ddcef56, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: stakeWithSignature stakes for the plain-ecrecover signer with no ERC-1271 branch, stake() does the same for the caller, staking pulls the staker's own GEN, stakingToken() is GEN and the contract holds about 2,191 GEN, and the verified source names the DAOstack infra package."
  claims: "00ee5e5cf8576e7bd7b875b459d9a6df0c2cf7984b7e229ed8d7e00f656238ed"
related: []
---

## What happens

DAOstack's GenesisProtocol lets a staker stake GEN on a proposal by calling it directly, or by an ECDSA-signed message that anyone can submit. Once a staker's account takes real code, its signature stops counting; direct staking still works, and an EIP-7702 delegation keeps working.

## Evidence

- [stakeWithSignature](https://etherscan.io/address/0x8ddcef56944094df8ef8836a6f8168a75a133192#code) takes as staker the address recovered by ECDSA; stake() takes the caller.
- The contract [holds 2,191 GEN](https://etherscan.io/token/0x543ff227f64aa17ea132bf9886cab5db55dcaddf?a=0x8ddcef56944094df8ef8836a6f8168a75a133192) pulled from stakers when they stake.

## Reviewer notes

### Mechanism

stakeWithSignature (lines 1366-1408) rebuilds the digest of (this contract, proposal, vote, amount, nonce), recovers the staker with the bundled ECDSA library (recover, lines 30-69, ends in ecrecover), requires a non-zero address and its nonce, then calls _stake for that staker. _stake (lines 1168-1209) pulls the GEN amount from the staker with transferFrom. stake() (line 1348-1350) calls the same _stake with msg.sender, so an account with real code keeps the act by a direct call. Stakes come back through redeem(proposalId, beneficiary) (line 848), which anyone can call for any beneficiary and which needs no signature, so nothing is locked. propose (lines 710-748) is open to any caller with a registered parameters hash and opens proposals in the Queued state, where staking is allowed, so the signed path is not closed. The staking token at the block is GEN (stakingToken()), and the contract holds 2,191 GEN.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for stakers with code: recover (lines 30-69) only calls ecrecover, and stakeWithSignature has no other branch.
- Ruled out: funds locked by the change: redeem (line 848) pays stakes back to any beneficiary without a signature, and stake() works by a direct call.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; the dossier lists no replays.
- Ruled out: the path closed for good: propose (line 710) is open to any caller and creates Queued proposals; proposalsCnt is 28 at the block.
- Ruled out: vote(): it takes no signature (lines 1419-1432), so it is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
