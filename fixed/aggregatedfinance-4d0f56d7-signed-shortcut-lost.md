---
id: aggregatedfinance-4d0f56d7-signed-shortcut-lost
format: 2
title: AGFI holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  name: AggregatedFinance
  code: verified
  code_url: https://etherscan.io/address/0x4d0f56d728c5232ab07faa0bdcba23670a35451f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e822d55e79ea9f53c744bd9179d89ddec081556'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: symbol
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 5518
  has: ERC20("Aggregated Finance", "AGFI")
  says: the token is Aggregated Finance, symbol AGFI
  for:
  - what
- id: permit-body
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3398
  has: function permit(
  says: permit is defined here (ERC20Permit)
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3428
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3430
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-body
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3752
  has: function delegateBySig(
  says: delegateBySig is defined here (ERC20Votes)
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3770
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 3784
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  lines:
  - 2826
  - 2830
  has: address owner = _msgSender();
  says: the token's approve (ERC20) sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-acts
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 2830
  has: _approve(owner, spender, amount);
  says: approve writes the allowance of the caller
  for:
  - evidence-3
- id: delegate-body
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  lines:
  - 3738
  - 3740
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tracker
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 4590
  has: contract RewardTracker is IRewardTracker, Ownable {
  says: the pure approve at line 5246 belongs to RewardTracker, a separate contract
  for:
  - evidence-3
- id: token
  source: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  file: AggregatedFinance.sol
  line: 5288
  has: contract AggregatedFinance is ERC20, ERC20Burnable, ERC20Snapshot, Ownable, ERC20Permit, ERC20Votes {
  says: the token inherits ERC20, ERC20Permit and ERC20Votes
  for:
  - what
- id: no-1271
  bytecode: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: supply
  call: '0x4d0f56d728c5232ab07faa0bdcba23670a35451f'
  fn: totalSupply()(uint256)
  is: 627799261350900241936
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d0f56d7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aggregated Finance (AGFI): permit and delegateBySig recover with ECDSA only, beside approve and
    delegate for the caller; the token has a supply. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only (recover, match, bysig-recover, no-1271); approve and delegate act for the caller (approve-body, delegate-body)"
  claims: "a1c6e8f5643608a67633965724656f01a231e862258cf52100e845bfc3f101cd"
related: []
---

## What happens

The AGFI token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4d0f56d728c5232ab07faa0bdcba23670a35451f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x4d0f56d728c5232ab07faa0bdcba23670a35451f#code) recovers the signer with ECDSA and delegates its votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x4d0f56d728c5232ab07faa0bdcba23670a35451f#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

AggregatedFinance inherits OpenZeppelin ERC20Permit and ERC20Votes without overriding permit, delegateBySig, approve, delegate, _approve, _delegate or _useNonce. permit (line 3398) checks the deadline, hashes the request with the holder's next nonce, recovers the signer with ECDSA (line 3428), requires it to equal the holder (line 3430) and sets the allowance (line 3434). delegateBySig (line 3752) checks the expiry, recovers the signer (line 3770), requires the nonce to be the signer's next one and delegates that signer's votes (line 3784). These are the only guards on either signed path: no pause, window or cap; the blacklist and trading switches sit in _transfer only. approve (ERC20, line 2826) sets the caller's own allowance and delegate (line 3738) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path: neither selector is in the code, and permit and delegateBySig have no such branch.
- Ruled out: the pure approve at line 5246 runs elsewhere: it belongs to RewardTracker (line 4590), a separate contract the constructor deploys; the token's approve is ERC20's.
- Ruled out: another signed function: nothing else in the source recovers a signature.
- Ruled out: an unused copy: totalSupply() at this address is 627,799,261,350,900,241,936 base units (9 decimals).

### Questions

- Whose money is at stake: the holders' own tokens only, or does an operator rely on permit or signed delegation here?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
