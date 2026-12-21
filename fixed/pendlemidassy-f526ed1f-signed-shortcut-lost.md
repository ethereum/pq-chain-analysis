---
id: pendlemidassy-f526ed1f-signed-shortcut-lost
format: 2
title: SY mFARM holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: holders still call approve directly, and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  name: PendleMidasSY
  code: verified
  code_url: https://etherscan.io/address/0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1#code
  proxy_of: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to call approve directly
  instead.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  says: the proxy runs the PendleMidasSY implementation at the block
  for:
  - notes
- id: name
  call: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  fn: name()(string)
  args: []
  is: SY Midas mFARM
  says: the token's on-chain name, read through the proxy, is SY Midas mFARM
  for:
  - what
- id: impl-unused
  call: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  fn: name()(string)
  args: []
  is: ''
  says: the implementation itself was never given a name, so it is not the token users hold
  for:
  - notes
- id: permit-recover
  source: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  file: '@pendle/v2-sy/contracts/core/erc20/PendleERC20PermitUpg.sol'
  lines:
  - 45
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit checks the deadline, recovers the signer with ECDSA, requires it to be the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  file: '@pendle/v2-sy/contracts/core/erc20/PendleERC20Upg.sol'
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  file: '@pendle/v2-sy/contracts/core/StandardizedYield/SYBaseUpg.sol'
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates token transfers only
  for:
  - notes
- id: deposit-mint
  source: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  file: '@pendle/v2-sy/contracts/core/StandardizedYield/SYBaseUpg.sol'
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver
  for:
  - whose
- id: redeem-burn
  source: '0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1'
  file: '@pendle/v2-sy/contracts/core/StandardizedYield/SYBaseUpg.sol'
  line: 80
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares to pay out
  for:
  - whose
- id: not-paused
  call: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner
  call: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  fn: owner()(address)
  args: []
  is: '0xa0819ae43115420beb161193b8d8ba64c9f9facc'
  says: the owner who can pause or unpause transfers
  for:
  - notes
- id: supply
  call: '0xf526ed1ffbc6e1be3cecb4f287b2368df73c0e9d'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the token's supply at the block is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f526ed1f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY Midas mFARM proxy running PendleMidasSY 0x04b2aaa4 (the implementation alone was never initialized):
    permit recovers with ECDSA only, no ERC-1271 path, while a direct approve does the same act. INFORMATIONAL PQ-19.
    Path live at the block: only the deadline and nonce guard permit; the owner''s pause covers transfers only and
    is off. Supply is 0 and it holds $0, but it is the address in use (it accepts mFARM deposits). No project set
    (none backed). Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (PendleERC20PermitUpg.sol:51-52) with only deadline/nonce guards; approve (PendleERC20Upg.sol:144-148) stays open; paused() false"
  claims: "1a34bd347840bbeb7cc0a62abcce0e4febbcfc914b9c1930fef2d475b83ddbb9"
related: []
---

## What happens

SY Midas mFARM lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, as does approve. Permit is live: the token is not paused; its supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1#code) recovers the signer with ECDSA and requires it to equal the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x04b2aaa41812cf35ade02f7ce5f4ac9a8741d2a1#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (implementation slot holds 0x04b2aaa4…, PendleMidasSY); state is read through the proxy, source from the implementation. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the caller-supplied deadline, consumes the owner's nonce, recovers the signer with ECDSA.recover (line 51), requires it to equal owner (line 52) and calls _approve. It has no pause, cap or phase guard; its only guards are the deadline and the nonce, both set by the signer. Under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts. approve (PendleERC20Upg.sol, lines 144-148) sets msg.sender's allowance directly, so the same act stays open. pause and unpause (SYBaseUpg.sol, lines 170-176, onlyOwner; owner() is 0xa0819ae4… at the block) gate only token transfers through _beforeTokenTransfer (line 178), not permit or approve. Shares are minted to depositors' receivers (SYBaseUpg line 60) and burned from the redeemer (line 80), so balances are the users'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (PendleERC20PermitUpg.sol, lines 36-55).
- Ruled out: a closed or dormant signed path: paused() is false at the block, and the pause (owner-only pause/unpause) gates only transfers, not permit or approve; the supply is 0 at the block, so no holder exists today, but anyone who deposits gets shares and can use permit.
- Ruled out: the implementation used alone: the proxy is the address users call (its EIP-1967 slot points to 0x04b2aaa4 and name() answers through it), while name() on the implementation itself returns an empty string.
- Ruled out: a rated issue: nothing here fails with nobody migrating; the recovery goes through Solidity's ecrecover with all gas forwarded, and the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
