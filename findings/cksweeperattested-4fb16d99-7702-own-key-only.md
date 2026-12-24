---
id: cksweeperattested-4fb16d99-7702-own-key-only
format: 2
title: CkSweeperAttested account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  name: CkSweeperAttested
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x939743e3d48eb541317b2c6ad862f5283899023b#code
  proxy_of: null
  copies: 4
  family: '0x89b7d619d78500d0610484da0ed0da116db53754c48b37e5cc259051abbe534d'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  is: delegation
  target: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  says: the account's code is an EIP-7702 delegation to 0x939743e3
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  has: contract CkSweeperAttested {
  says: the verified logic is CkSweeperAttested
  for:
  - name
  - what
  line: 34
- id: own
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  has: ecrecover(_attestationDigest(principal, subaccount), v, r, s) == address(this),
  says: a token sweep needs an attestation that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 72
- id: owneth
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  has: ecrecover(_attestationDigest(principal, subaccount), v, r, s) == address(this),
  says: an ETH sweep needs the same attestation
  for:
  - evidence-2
  - what
  line: 88
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: nonce90
  nonce: '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  is: 0
  at: 25942000
  says: the account's nonce was 0 at the start of the 90 days to the block
  for:
  - notes
- id: nonce90b
  nonce: '0x4fb16d994cbd342c4e8eb30b87764390d1885020'
  is: 1
  says: its nonce is 1 at the block, so it sent in the 90 days
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sweepErc20/sweepEth require ecrecover == address(this) (CkSweeperAttested.sol:72,88); batch forms route through them; funds go only to the principal the account attested"
  claims: "0aeb7cc497a3077d13f6067a0154afea67d6f2f15462275fc86639b9926664b1"
related: []
---

## What happens

This account runs CkSweeperAttested through an EIP-7702 delegation, which keeps working. Its sweeps need an attestation that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x939743e3d48eb541317b2c6ad862f5283899023b#code) sweeps tokens only when ecrecover returns the account's own address.
- Its [ETH sweep](https://etherscan.io/address/0x939743e3d48eb541317b2c6ad862f5283899023b#code) needs the same attestation; no owner, stored key or unsigned path exists.
- The [account](https://etherscan.io/address/0x4fb16d994cbd342c4e8eb30b87764390d1885020) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to CkSweeperAttested 0x939743e3d48eb541317b2c6ad862f5283899023b (verified). sweepErc20 and sweepEth (lines 63-97) deposit the account's balance into a fixed helper only when ecrecover over the attestation digest returns address(this) (lines 72, 88); the batch forms call them. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x939743e3d48eb541317b2c6ad862f5283899023b; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out (#722): another signer: the batch forms only call each account's own sweep, and the helper is fixed at deployment. Not idle: its nonce went from 0 at block 25,942,000 to 1 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 73 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): both sweeps need an attestation recovering to address(this) and pay only the deposit it names; nonce 0 to 1 in the 90 days.
- 2026-12-24: copies 1 -> 4, every account on the delegate at block 26,438,999 (#3670).
