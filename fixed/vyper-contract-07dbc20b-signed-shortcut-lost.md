---
id: vyper-contract-07dbc20b-signed-shortcut-lost
format: 2
title: Yearn ytDAI vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  name: Vyper_contract
  project: yearn
  code: verified
  code_url: https://etherscan.io/address/0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4#code
  copies: 11
  family: 6c5e6aac4b8f45ffea72edb9d81d81d6
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by direct call instead of a signed permit once your account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 575
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 576
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 503
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 741
  has: 'shares: uint256 = self._issueSharesForAmount(_recipient, amount)'
  says: depositors receive shares for the tokens they deposit
  for:
  - whose
- id: pull
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 744
  has: assert self.token.transferFrom(msg.sender, self, amount)
  says: the vault's tokens come from depositors
  for:
  - whose
- id: name
  call: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  fn: name()(string)
  is: DAI IronBank ytVault
  says: the vault's on-chain name is DAI IronBank ytVault
  for:
  - what
- id: team
  source: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  file: Vyper_contract.vy
  line: 5
  has: '@author yearn.finance'
  says: the verified source names yearn.finance as its author
  for:
  - project
- id: gas
  bytecode: '0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4'
  has: 60015afa
  says: the call to the ecrecover precompile passes all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07dbc20b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn DAI IronBank ytVault (verified Vyper): permit asserts ecrecover == owner (line 575), no
    ERC-1271 path; approve works by direct call, so a holder whose account takes real code loses only permit. LOW
    -> INFORMATIONAL PQ-19. Project yearn from the source''s @author yearn.finance line; the old explorer tag yvUSDC
    Token 2 does not match the chain (name is DAI IronBank ytVault), so no label. Holds about 0.79 DAI of users''
    money. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the permit's ecrecover against the holder with no ERC-1271 path, the direct approve, and the project named in the verified source's author line. PQ-19 INFORMATIONAL fits."
  claims: "613b5b1c65d80f43ec54985836a3ff31f7c0eb89a01bc87efa5d9330c00c4117"
related: []
---

## What happens

This Yearn DAI vault lets a share holder approve a spender with a signed permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4#code) requires the recovered signer to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x07dbc20b84ff63f3cc542f6a22e5a71cba5670a4#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 539-580) builds the EIP-712 digest from the stored DOMAIN_SEPARATOR, the owner's nonce and the expiry, unpacks r, s, v from the 65-byte signature and asserts ecrecover(digest, v, r, s) == owner (line 575), then writes allowance[owner][spender] (line 576) and bumps the nonce. There is no ERC-1271 branch. approve (line 503) writes allowance[msg.sender][spender] directly, so a holder with real code keeps the same act by calling it. At the block the vault is not in emergency shutdown, and permit is not gated by shutdown anyway; it holds about 0.79 DAI against 0.75 shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 539-580), it compares the ecrecover result with owner only.
- Ruled out: a closed path: permit has no pause or shutdown guard, and emergencyShutdown() is false at the block.
- Ruled out: a rated issue: the recovery is a static call to the precompile with all remaining gas (bytecode PUSH1 1, GAS, STATICCALL); nothing breaks under EIP-8151 unless a holder migrates.
- Ruled out: the explorer tag in the old row (yvUSDC Token 2) does not match the chain: name() returns DAI IronBank ytVault and token() is DAI, so no label is set.
- Ruled out: other addresses with the same code (11 in the family) are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
