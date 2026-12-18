---
id: ethxsy-cb166f01-signed-shortcut-lost
format: 2
title: SY-ETHx holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  name: ETHXSY
  code: verified
  code_url: https://etherscan.io/address/0xcb166f0148ae815313039d735e28fcec617b21fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders who move their accounts to real code to set allowances with approve, since permit stops working
  for them.
evidence_level: source
checks:
- id: permit
  source: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  file: PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  file: ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  file: PendleERC20.sol
  lines:
  - 135
  - 137
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  file: PendleERC20.sol
  lines:
  - 263
  - 268
  has: 'require(owner != address(0), "ERC20: approve from the zero address"); require(spender != address(0), "ERC20:
    approve to the zero address"); _allowances[owner][spender] = amount;'
  says: _approve has no pause or signature guard
  for:
  - evidence-2
- id: pause-hook
  source: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  file: SYBase.sol
  lines:
  - 196
  - 200
  has: function _beforeTokenTransfer( address, address, uint256 ) internal virtual override whenNotPaused {}
  says: the pause guards token transfers only, not permit or approve
  for:
  - notes
- id: paused
  call: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xcb166f0148ae815313039d735e28fcec617b21fe'
  fn: totalSupply()(uint256)
  args: []
  is: 19518231710928203806
  says: SY-ETHx has a supply above zero at the block, so holders exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb166f01, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY-ETHx: permit recovers with ECDSA only and must match the owner, beside approve for the caller;
    not paused, with a supply. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires owner (permit, recover); approve sets the caller's allowance (approve, approve-body); not paused at the block (paused)"
  claims: "907c8b696907f9d20e675a51b246f054501165306ea11960dd69248f9b1c3809"
related: []
---

## What happens

SY-ETHx lets a holder set an allowance by calling approve, or by signing a permit that is checked with ECDSA only. A holder whose account takes real code can no longer sign a permit; approve keeps working, and an EIP-7702 delegation still signs. The token is not paused at the block.

## Evidence

- [permit](https://etherscan.io/address/0xcb166f0148ae815313039d735e28fcec617b21fe#code) recovers the signer with ECDSA and requires it to be the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xcb166f0148ae815313039d735e28fcec617b21fe#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, hashes the EIP-712 Permit struct with the owner's next nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover through a Solidity call that forwards all gas, ECDSA.sol line 157), requires signer == owner and calls _approve. There is no ERC-1271 branch. approve (PendleERC20.sol, lines 135-139) calls _approve for msg.sender, which only rejects the zero address (lines 263-268). SYBase puts whenNotPaused on _beforeTokenTransfer only (SYBase.sol, lines 196-200), so a pause stops transfers, mints and burns but neither permit nor approve. ETHXSY (ETHXSY.sol) extends SYBase from the @pendle/core-v2 library, names its token SY Stader Staking ETHx, and has no other signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: permit compares the recovered address with owner and has no other branch (PendleERC20Permit.sol, lines 53-54).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover through Solidity's built-in, which forwards all gas (ECDSA.sol line 157); the dossier lists no replay of this code.
- Ruled out: a proxy or an implementation used only behind proxies: the tool read no proxy, the code is deployed with its own constructor (initializer on the constructor, SYBase.sol line 28), and the address had 10 transactions in the 90 days to the block.
- Ruled out: an unused address with no holders: totalSupply() is 19518231710928203806 base units at the block, above zero, so holders exist who could sign a permit.
- Ruled out: a closed path: permit and approve have no pause or other state guard beyond the deadline and the owner's nonce (PendleERC20Permit.sol line 45; PendleERC20.sol lines 263-268).
- Ruled out: a project name: the source imports Pendle's library and names Stader in the token name, but no line, page or call shows which team deployed or runs this address, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
