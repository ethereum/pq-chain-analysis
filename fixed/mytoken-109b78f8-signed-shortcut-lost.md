---
id: mytoken-109b78f8-signed-shortcut-lost
format: 2
title: vgoldcore holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder whose account takes real code keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x109b78f81bd347db9874973eaf1eae26d39245ce'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x0601d60cea676ea597a067ffd809469b20cb328f#code
  proxy_of: '0x0601d60cea676ea597a067ffd809469b20cb328f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that once their accounts take real code, permit stops for them and they must call approve directly.
evidence_level: source
checks:
- id: proxy
  storage: '0x109b78f81bd347db9874973eaf1eae26d39245ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000601d60cea676ea597a067ffd809469b20cb328f'
  says: the proxy runs the MyToken code through its EIP-1967 implementation slot
  for:
  - what
- id: permit
  source: '0x0601d60cea676ea597a067ffd809469b20cb328f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twin
  source: '0x0601d60cea676ea597a067ffd809469b20cb328f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x109b78f81bd347db9874973eaf1eae26d39245ce'
  fn: totalSupply()(uint256)
  is: '1982423000000000000000000'
  says: the token has a supply through the proxy at the block
  for:
  - what
- id: notpaused
  call: '0x109b78f81bd347db9874973eaf1eae26d39245ce'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-109b78f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running MyToken (about 1.98M supply, not paused): permit accepts only an ECDSA signature
    equal to the holder, approve the direct twin, live. Row added from the removal of its implementation 0x0601d60c.
    PQ-19 migration notice, INFORMATIONAL, impact liveness. Refuter agreed; it noted that the pause does not gate
    permit (the card''s live claim stands on the source).'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner, approve direct; supply read and paused() false; permit has no state guard"
  claims: "e1b3a808850393bf41b1ebf75f784df49cd1be12bf60c7691cc7b51740021019"
related: []
---

## What happens

This upgradeable token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. Tokens exist and transfers are not paused, so permit is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x0601d60cea676ea597a067ffd809469b20cb328f#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The proxy delegates to MyToken (EIP-1967 implementation slot). permit (ERC20PermitUpgradeable lines 47-70) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover (line 64), requires it to equal the owner argument (line 65) and calls _approve (line 69). There is no ERC-1271 path. approve (ERC20Upgradeable lines 143-147) calls the same _approve for the caller. Guards on the signed path: the per-signature deadline and the per-holder nonce only; _approve does not pass through _update, so the pause does not stop permit, while spending an allowance does pass through _update and its whenNotPaused. At the block the supply is 1,982,423 tokens and paused() is false, so the path is live. ADMIN_ROLE holders can pause and can upgrade through UUPS _authorizeUpgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause closing the path: paused() is false at the block, and the pause guards _update (ERC20PausableUpgradeable line 36), which _approve does not call.
- Ruled out: an empty token: totalSupply() through the proxy is 1,982,423e18 at the block.
- Ruled out: the implementation 0x0601d60c as the address in use: its row was removed; it was never initialized and holds no supply.
- Ruled out: a team name for project: the code names only the token (vgoldcore), not a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
