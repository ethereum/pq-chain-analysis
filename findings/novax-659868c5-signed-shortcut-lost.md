---
id: novax-659868c5-signed-shortcut-lost
format: 2
title: Novax holders whose accounts take real code lose signed permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve and delegate by direct call
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  name: Novax
  code: verified
  code_url: https://etherscan.io/address/0x659868c510a402b24c37bb57ebe7ec60b6a62848#code
  copies: 4
  family: 9f14797315136a4a2bf71f6844a7e441
  upgradeable: 'no'
  admin: '0x97bb942f4cddf49c60826879d40dc31c1963d213'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code; signed permits stop
  for them.
evidence_level: source
checks:
- id: permit
  source: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: delegatebysig
  source: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  file: '@openzeppelin/contracts@5.7.0/governance/utils/Votes.sol'
  lines:
  - 147
  - 154
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered with ECDSA
  for:
  - evidence-2
  - what
- id: approve
  source: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  file: '@openzeppelin/contracts@5.7.0/governance/utils/Votes.sol'
  lines:
  - 128
  - 131
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Novax tokens exist on mainnet at the block
  for:
  - what
- id: mint
  source: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  file: contract-4eee95d439.sol
  lines:
  - 36
  - 38
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x659868c510a402b24c37bb57ebe7ec60b6a62848'
  fn: owner()(address)
  is: '0x97bb942f4cddf49c60826879d40dc31c1963d213'
  says: the owner is set at the block
  for:
  - what
- id: owner-live
  nonce: '0x97bb942f4cddf49c60826879d40dc31c1963d213'
  min: 32
  says: the owner key has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-659868c5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Novax token: permit and delegateBySig recover ECDSA signatures only (no ERC-1271 path); holders
    whose accounts take real code keep approve and delegate by direct call. Supply is 0 on mainnet at the block
    (the constructor mints only on chain 10) but the live owner can mint. PQ-19 migration notice, INFORMATIONAL
    (was LOW). Refuter agreed; no corrections. Three other addresses run this code; listed on the task.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "b64eb483a062cb9dda32e272930d46415a84eb7d7262ccc7d607e2bdc8732207"
related: []
---

## What happens

The Novax token accepts ECDSA-signed permits and vote delegations beside direct approve and delegate calls. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. No Novax tokens exist on this chain; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x659868c510a402b24c37bb57ebe7ec60b6a62848#code) recovers the signer with ECDSA and requires it to be the token owner.
- [delegateBySig](https://etherscan.io/address/0x659868c510a402b24c37bb57ebe7ec60b6a62848#code) delegates the votes of the address it recovers with ECDSA; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) recovers the signer of an EIP-712 message with ECDSA.recover and reverts unless it equals owner, then sets the allowance. approve (ERC20, lines 120-124) sets the same allowance for the caller with no signature. delegateBySig (Votes, lines 136-155) recovers the signer and delegates its votes; delegate (lines 128-131) does the same for the caller. Under EIP-8151 the recovery returns nothing for an account with real code, so permit and delegateBySig revert for such a holder while approve and delegate stay open. The constructor mints the initial supply only on chain id 10; on mainnet totalSupply is 0 at the block, and the owner (an EOA with an EIP-7702 delegation) can mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: permit and delegateBySig call ECDSA.recover only (ERC20Permit line 59, Votes line 147).
- Ruled out: a gas amount fixed in code: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile; no replay in the dossier fails.
- Ruled out: a path closed for good: the owner key is live (nonce 32) and mint is owner-only, so tokens can still be issued.
- Ruled out: copies: the row names 3 more addresses with the same code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
