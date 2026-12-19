---
id: vyper-contract-ded8b4ac-signed-shortcut-lost
format: 2
title: DAI yVault holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve() call instead of permit once the holder's account has real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  file: Vyper_contract.vy
  line: 780
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  file: Vyper_contract.vy
  line: 708
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  file: Vyper_contract.vy
  line: 909
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposits issue shares to the depositor, so what the vault holds is its users'
  for:
  - what
- id: token
  call: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  fn: token()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the vault is initialized with DAI as its token
  for:
  - what
- id: name
  call: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  fn: name()(string)
  is: DAI yVault
  says: the vault's on-chain name is DAI yVault
  for:
  - what
- id: supply
  call: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  fn: totalSupply()(uint256)
  is: '5000000000000000000'
  says: the vault has 5e18 shares in all
  for:
  - whose
- id: rewards
  call: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  fn: rewards()(address)
  is: '0x74cC66775943A796D13296019e5B070758821A8D'
  says: the vault's fee recipient (rewards) is 0x74cC…1A8D
  for:
  - whose
- id: rewards-shares
  call: '0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74cC66775943A796D13296019e5B070758821A8D'
  is: '5000000000000000000'
  says: the rewards address holds all 5e18 shares, so the vault's assets are the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ded8b4ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the vault''s entire share supply is held by its rewards (governance fee recipient) address,
    so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn-code DAI yVault v0.4.3 (verified Vyper): permit (line 780) checks ECDSA only, no ERC-1271;
    approve (line 708) stays open; nothing pauses permit. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed; whose
    = operator (all 5e18 shares with the governance-set rewards address), per the refuter.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover(digest) == owner (Vyper_contract.vy:780) with no 1271 path, while approve sets allowance[msg.sender] directly (line 708)"
  claims: "47c69d6f75c05ad08317ce3542a02f0684ccbb820d509474a2d3e428aa3a4e4c"
related: []
---

## What happens

This DAI vault issues shares that a holder can approve for a spender by an ECDSA-signed permit or by calling approve() itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve() is unaffected.

## Evidence

- [permit](https://etherscan.io/address/0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b#code) sets an allowance only when the ECDSA-recovered address equals the owner.
- [approve](https://etherscan.io/address/0xded8b4ac5a4a1d70d633a87a22d9a7a8851bea1b#code) sets the caller's allowance directly, without a signature.

## Reviewer notes

### Mechanism

permit (lines 743-785) builds the EIP-712 digest over the owner's nonce and requires ecrecover(digest, v, r, s) == owner (line 780), then sets allowance[owner][spender] (line 781). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (lines 698-710) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. No pause or shutdown guards permit: emergencyShutdown is false at the block and permit does not read it. The vault is initialized at the block (token DAI, name DAI yVault, totalSupply 5e18 shares), so the address is in use, not a bare template.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature (permit, lines 743-785).
- Ruled out: an unused implementation: token() is DAI and totalSupply() is 5e18 at the block, so this address was initialized and holds deposits of its own.
- Ruled out: a closed path: permit has no pause; emergencyShutdown() is false at the block and permit does not check it.
- Ruled out: a fixed gas amount: permit uses Vyper's ecrecover builtin, which forwards enough gas; nothing breaks with nobody migrating.
- Ruled out: project: the source's author line names yearn.finance as the code's author, but nothing read here shows that Yearn's team deployed or runs this vault, so no team is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
