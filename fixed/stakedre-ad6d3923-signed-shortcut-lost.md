---
id: stakedre-ad6d3923-signed-shortcut-lost
format: 2
title: Voting delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation is lost; delegate() needs no signature and runs at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad6d3923a78393d1e47321e276da3627a51f8431'
  name: StakedRe
  code: verified
  code_url: https://etherscan.io/address/0x2c6165737c483d81f27f891c5344a5ad56777bc5#code
  proxy_of: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Delegate by calling delegate() from the account itself before moving it to real code, instead of relying
  on a signed delegation.
evidence_level: source
checks:
- id: proxy
  storage: '0xad6d3923a78393d1e47321e276da3627a51f8431'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002c6165737c483d81f27f891c5344a5ad56777bc5'
  says: the EIP-1967 implementation slot names the StakedRe code
  for:
  - notes
- id: sig
  source: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigdelegate
  source: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: function delegate(address delegatee)
  says: delegate() delegates for the caller (line 159) with no signature
  for:
  - action
  - justification
  - what
- id: init
  source: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  file: src/staking/StakedRe.sol
  line: 45
  has: __ERC20_init("Staked RE", "sRE");
  says: the token is Staked RE (sRE)
  for:
  - what
- id: guard
  source: '0x2c6165737c483d81f27f891c5344a5ad56777bc5'
  file: src/staking/StakedRe.sol
  lines:
  - 122
  - 125
  has: if (stakingModule == address(0)) revert InvalidStakingModule();
  says: _delegate reverts when no staking module is bound
  for:
  - evidence-2
  - what
- id: module
  call: '0xad6d3923a78393d1e47321e276da3627a51f8431'
  fn: stakingModule()(address)
  is: '0x2EAFA5bD2c477e21C8Edd4C9781A2FA54C623900'
  says: a staking module is bound at the block
  for:
  - evidence-2
  - justification
  - what
- id: directrun
  call: '0xad6d3923a78393d1e47321e276da3627a51f8431'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a delegate(address) call from an account returns without reverting at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xad6d3923a78393d1e47321e276da3627a51f8431'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ad6d3923, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: delegateBySig recovers the signer with ECDSA only; delegate
    stays a direct call; corrected after a reviewer asked for the staking-module read.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer by ECDSA (VotesUpgradeable.sol:177) while delegate() (158-160) delegates for the caller; module bound and delegate() ran at the block."
  claims: "35b57681cb44c28611efd179bf09e06868793c2536d99d65bca84b5a9cc36d19"
related: []
---

## What happens

Staked RE (sRE) lets a holder delegate votes with an ECDSA-signed message (delegateBySig). A holder whose account takes real code stops being recovered, so the signed delegation fails. delegate() from the account itself needs no signature; the staking module is bound, so it runs.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2c6165737c483d81f27f891c5344a5ad56777bc5#code) recovers the signer with ECDSA.recover (VotesUpgradeable.sol line 177) and delegates for it (line 184).
- [_delegate](https://etherscan.io/address/0x2c6165737c483d81f27f891c5344a5ad56777bc5#code) reverts unless a staking module is bound (StakedRe.sol lines 122-125); one is bound at the block.

## Reviewer notes

### Mechanism

sig: delegateBySig recovers the signer with ECDSA. sigdelegate: it then calls _delegate for that signer. direct: delegate() calls _delegate for the caller with no signature. guard: StakedRe._delegate reverts if no staking module is bound. module: one is bound at the block. directrun: a delegate() call from an account runs without reverting at the block. proxy: the proxy's implementation slot names this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: holdings: totalSupply() reads 0 at the block (supply), so no delegated voting weight exists yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
