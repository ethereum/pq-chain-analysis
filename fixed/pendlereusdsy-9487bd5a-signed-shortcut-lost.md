---
id: pendlereusdsy-9487bd5a-signed-shortcut-lost
format: 2
title: SY-reUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9487bd5a3b16ecb5f3184453e3ee75b800141648'
  name: PendleREUSDSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xba923d186156e48baab7e3c749e10f06e0b25067#code
  proxy_of: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  copies: 6
  family: f107edbbae382f0d88254263544dc550
  upgradeable: 'yes'
  admin: '0x0000000000000000000000000000000000000001'
value:
  usd: 9
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - what
- id: approve-direct
  source: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x9487bd5a3b16ecb5f3184453e3ee75b800141648'
  fn: name()(string)
  is: SY reUSD
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0x9487bd5a3b16ecb5f3184453e3ee75b800141648'
  fn: totalSupply()(uint256)
  is: '255411411807447500247951939'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9487bd5a3b16ecb5f3184453e3ee75b800141648'
  is: '255411411807447500247951939'
  says: 'the reUSD held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: supply-earlier
  call: '0x9487bd5a3b16ecb5f3184453e3ee75b800141648'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '188893712078913703702715201'
  says: the supply was different earlier, so the token is in use
  for:
  - notes
- id: no-1271
  bytecode: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - evidence-1
- id: team
  source: '0xba923d186156e48baab7e3c749e10f06e0b25067'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (PendleERC20PermitUpg.sol:51-52) with no ERC-1271; approve (PendleERC20Upg.sol:144) stays open, matching PQ-19."
  claims: "5cbacb8f709049eb44d77182f52c1b6f9941a45ee7e3c79ec3dcb47ce9d0ce02"
related: []
---

## What happens

This Pendle token wraps reUSD and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xba923d186156e48baab7e3c749e10f06e0b25067#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is PendleREUSDSY (0xba923d186156e48baab7e3c749e10f06e0b25067), a different deployment from the filed card's. permit (PendleERC20PermitUpg.sol, lines 36-54) recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve. Under EIP-8151 recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol line 144) sets msg.sender's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes approve or permit: the pause sits in _beforeTokenTransfer (SYBaseUpg.sol line 178), which neither calls, and paused() is false at the block.
- Ruled out: idle contract: the supply differs between block 26,000,000 and the pinned block.
- Ruled out: other copies of this code: left to their own rows; this card is this proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
