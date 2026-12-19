---
id: pendleaavev3merklrewardssyupg-514d2ff7-signed-shortcut-lost
format: 2
title: Aave SY token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x514d2ff735434696df3f4e6b73e2c9093fc102cb'
  name: PendleAaveV3MerklRewardsSYUpg
  code: verified
  code_url: https://etherscan.io/address/0x592704166357ce86526e717631d80a4d3f803c35#code
  proxy_of: '0x592704166357ce86526e717631d80a4d3f803c35'
  copies: 6
  family: f9d1c944f88a2ffe7026e607c9232f63
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-builtin
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all gas
  for:
  - what
- id: mint
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver, so the tokens are users'
  for:
  - whose
- id: pause-transfers
  source: '0x592704166357ce86526e717631d80a4d3f803c35'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseWithRewardsUpg.sol
  line: 85
  has: function _beforeTokenTransfer(address from, address to, uint256) internal virtual override whenNotPaused
    {
  says: the pause sits on the transfer hook, not on permit or approve
  for:
  - notes
- id: impl
  storage: '0x514d2ff735434696df3f4e6b73e2c9093fc102cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000592704166357ce86526e717631d80a4d3f803c35'
  says: the proxy runs the implementation whose source the card cites
  for:
  - evidence-1
- id: not-paused
  call: '0x514d2ff735434696df3f4e6b73e2c9093fc102cb'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x514d2ff735434696df3f4e6b73e2c9093fc102cb'
  fn: totalSupply()(uint256)
  is: 532387919
  says: shares are outstanding at the block
  for:
  - notes
- id: owner
  call: '0x514d2ff735434696df3f4e6b73e2c9093fc102cb'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner who can pause transfers is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-514d2ff7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aave SY token proxy in use: permit recovers with ECDSA only and requires the holder, while approve
    does the same act directly, so a holder whose account takes real code loses permit and keeps approve; PQ-19
    INFORMATIONAL. Live: paused() is false (the pause stops only transfers, mints and burns) and shares are outstanding.
    Corrections: the project name and ''Pendle'' in the title rested only on a source comment and were dropped;
    an unbacked note about five other addresses running the same code was removed after the card check. Refuter
    agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PendleERC20PermitUpg.sol:51-52) and approve sets the same allowance directly (PendleERC20Upg.sol:144-148); not paused and supply outstanding at the block"
  claims: "f69049d8182bfa884e19bd59f2762c934468425831c0abc294889e8ba7247b8d"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x592704166357ce86526e717631d80a4d3f803c35#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleAaveV3MerklRewardsSYUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (OpenZeppelin 4.9, which calls the ecrecover builtin with all gas, line 139), requires the recovered address to equal owner (line 52) and calls _approve(owner, spender, value). approve (PendleERC20Upg.sol, lines 144-148) calls the same _approve for msg.sender. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner only; approve is unaffected. Permit has no guard beyond the deadline and the per-owner nonce. The pause, which only the owner 0x2ad6…f31e can set, guards transfers, mints and burns, not approvals; paused() is false at the block and 532,387,919 base units of shares are outstanding, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55), and the verified source has no isValidSignature.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: an unused address: this is the proxy users call; it runs the implementation, is not paused and has shares outstanding at the block.
- Ruled out: a signature held by another party: permit only sets the holder's own allowance in the same call, and the holder can do the same with approve.
- Ruled out: a pause on the signed path: the pause sits on the transfer hook (SYBaseWithRewardsUpg.sol line 85), and the token is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
