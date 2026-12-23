---
id: d2dbal-b5f927da-signed-shortcut-lost
format: 2
title: D2DBal permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  name: D2DBal
  code: verified
  code_url: https://etherscan.io/address/0xb5f927da2815ba62c675fa2b6204b5270d6c0e38#code
  copies: 2
  family: a1fc468596d1b024939e3f83945975bd
  upgradeable: 'no'
  admin: '0x9593edf640d6c815b952928bc6e61801d1203f89'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.
evidence_level: source
checks:
- id: permit
  source: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: mint
  source: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  file: contracts/tokens/D2DBal.sol
  lines:
  - 13
  - 15
  has: function mint(address _to, uint256 _amount) external onlyOwner {
  says: only the owner can mint
  for:
  - what
- id: owner
  call: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  fn: owner()(address)
  args: []
  is: '0x9593edf640d6c815b952928bc6e61801d1203f89'
  says: the owner at the block
  for:
  - what
- id: link
  call: '0x9593edf640d6c815b952928bc6e61801d1203f89'
  fn: d2dBal()(address)
  args: []
  is: '0xb5f927da2815ba62c675fa2b6204b5270d6c0e38'
  says: the owner contract points at this token
  for:
  - what
- id: ownermint
  bytecode: '0x9593edf640d6c815b952928bc6e61801d1203f89'
  has: 6340c10f19
  says: the owner's code pushes the mint(address,uint256) selector to call it
  for:
  - what
- id: deposit
  call: '0x9593edf640d6c815b952928bc6e61801d1203f89'
  fn: deposit(uint256,bool,address)()
  args:
  - '1'
  - false
  - '0x0000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: BAL#407
  says: a deposit reaches a Balancer token error, not a pause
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
- who: r-b5f927da, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice, dormant: D2DBal permit ECDSA only with no ERC-1271 path, approve
    direct; supply 0 but its owner BalDepositor mints on an open deposit(); refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit requires ECDSA.recover == owner (draft-ERC20Permit.sol:64-65), no ERC-1271 or pause flag; approve (ERC20.sol:136-138) is the direct path; supply 0 and owner-only mint (D2DBal.sol:13) read at block."
  claims: "5a36de1ab1fc96b41d3218ab1f452664b2e162c6c023023c8736f395fc169c81"
related: []
---

## What happens

D2DBal's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet; its owner, a deposit contract whose code calls mint, can create supply.

## Evidence

- [permit](https://etherscan.io/address/0xb5f927da2815ba62c675fa2b6204b5270d6c0e38#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

D2DBal inherits OpenZeppelin ERC20Permit. permit (draft-ERC20Permit.sol lines 49-68) hashes the EIP-712 permit, calls ECDSA.recover (ecrecover at ECDSA.sol line 171) and requires the result to equal owner before _approve; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. approve (ERC20.sol lines 136-140) sets the caller's allowance with no signature. At block 26,438,999 totalSupply is 0. mint (D2DBal.sol lines 13-15) is onlyOwner; the owner is 0x9593edf6..., a contract whose d2dBal() returns this token and whose code holds the mint selector. A deposit of 1 unit through its deposit(uint256,bool,address) reverts with Balancer error BAL#407 rather than a pause, so minting through deposits looks open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (draft-ERC20Permit.sol lines 64-65).
- Ruled out: breaks by itself: ECDSA.recover forwards all gas to the precompile; no fixed gas amount.
- Ruled out: path closed for good: supply is 0, but the owner is a deposit contract that calls mint, and its deposit function is not paused at the block.
- Ruled out: other copies: the row lists 2 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
