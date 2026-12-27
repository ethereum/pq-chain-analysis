---
id: bless-81355fff-signed-shortcut-lost
format: 2
title: BLESS holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder that moves to real code; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81355fffff21998be71be3c7028695e0e077d465'
  name: Bless
  code: verified
  code_url: https://etherscan.io/address/0x81355fffff21998be71be3c7028695e0e077d465#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: votes-recover
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 155
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x81355fffff21998be71be3c7028695e0e077d465'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x81355fffff21998be71be3c7028695e0e077d465'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion BLESS are in holders' hands at the block
  for:
  - whose
- id: self-bal
  call: '0x81355fffff21998be71be3c7028695e0e077d465'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81355fffff21998be71be3c7028695e0e077d465'
  is: '0'
  says: the token holds none of its own BLESS
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81355fffff21998be71be3c7028695e0e077d465'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-81355fff, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BLESS: permit and delegateBySig are ECDSA-only, approve and delegate stay open. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate do both acts by a direct call: PQ-19, INFORMATIONAL."
  claims: "cc82de38322d5d24e8f0f26d11ed61a8a0afe559029d46a063989f9350b8f2dd"
related: []
---

## What happens

The BLESS token lets a holder approve a spender by permit signature and delegate votes by signature, both checked with ECDSA only. A holder whose account takes real code loses both shortcuts; direct approve and delegate keep working, and an EIP-7702 delegation keeps signatures working.

## Evidence

- [permit](https://etherscan.io/address/0x81355fffff21998be71be3c7028695e0e077d465#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [delegateBySig](https://etherscan.io/address/0x81355fffff21998be71be3c7028695e0e077d465#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, calls ECDSA.recover (line 59), reverts unless the recovered address equals owner, then sets the allowance. delegateBySig (Votes.sol, lines 144-163) recovers the signer with ECDSA.recover (line 155), uses its nonce and delegates its votes. ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 190) and has no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers to nothing, so both revert for it. The direct paths remain: approve (ERC20.sol, lines 120-124) and delegate (Votes.sol, lines 136-139) act for msg.sender. The token is not upgradeable and has no owner; its whole supply of one billion BLESS was minted at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: ECDSA.recover only calls ecrecover (ECDSA.sol, line 190), and neither permit nor delegateBySig asks the owner's code.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (Solidity's ecrecover forwards all gas), and no signature another party holds is rechecked later; a permit or delegation acts at once.
- Ruled out: funds locked: nothing is locked; the token holds no ETH and no BLESS of its own at the block, and transfer, approve and delegate need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
