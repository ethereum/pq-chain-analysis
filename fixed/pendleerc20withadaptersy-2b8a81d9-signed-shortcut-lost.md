---
id: pendleerc20withadaptersy-2b8a81d9-signed-shortcut-lost
format: 2
title: SY USDaf holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: holders still call approve directly, and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b8a81d92e36137bde99c70449776e2837a0c0a9'
  name: PendleERC20WithAdapterSY
  code: verified
  code_url: https://etherscan.io/address/0xb7a2c67051d216513c809b0adc243a78f58eba8c#code
  proxy_of: '0xb7a2c67051d216513c809b0adc243a78f58eba8c'
  copies: 18
  family: fbfc0c3785a04899b003b6455092c520
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to call approve directly
  instead.
evidence_level: source
checks:
- id: name
  call: '0x2b8a81d92e36137bde99c70449776e2837a0c0a9'
  fn: name()(string)
  args: []
  is: SY USDaf Stablecoin
  says: the token's on-chain name is SY USDaf Stablecoin
  for:
  - what
- id: permit-recover
  source: '0xb7a2c67051d216513c809b0adc243a78f58eba8c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb7a2c67051d216513c809b0adc243a78f58eba8c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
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
- id: deposit-mint
  source: '0xb7a2c67051d216513c809b0adc243a78f58eba8c'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver
  for:
  - whose
- id: redeem-burn
  source: '0xb7a2c67051d216513c809b0adc243a78f58eba8c'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 80
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares to pay out the underlying
  for:
  - whose
- id: not-paused
  call: '0x2b8a81d92e36137bde99c70449776e2837a0c0a9'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x2b8a81d92e36137bde99c70449776e2837a0c0a9'
  fn: totalSupply()(uint256)
  args: []
  is: 2647
  says: the token's supply at the block is 2,647 base units
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b8a81d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY USDaf (PendleERC20WithAdapterSY proxy): permit recovers only the holder, approve stays
    open; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (PendleERC20PermitUpg 36-55); approve sets the caller's allowance with no signature"
  claims: "2f8fa81ccadaa27a6a34d18008f21f665deee038e04a9ca8cce36413db66bf27"
related: []
---

## What happens

SY USDaf Stablecoin lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, and approve still works. It is not paused; its supply is 2,647 base units.

## Evidence

- [permit](https://etherscan.io/address/0xb7a2c67051d216513c809b0adc243a78f58eba8c#code) recovers the signer with ECDSA and requires it to equal the owner before setting the allowance.
- [approve](https://etherscan.io/address/0xb7a2c67051d216513c809b0adc243a78f58eba8c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleERC20WithAdapterSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 permit hash, recovers the signer with ECDSA.recover (line 51), requires it to equal owner (line 52) and calls _approve. Under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts. approve (PendleERC20Upg.sol, lines 144-148) sets the allowance of msg.sender directly, so the same act stays open. Shares are minted to depositors of USDaf and burned on redeem (SYBaseUpg), so balances are the users'.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (PendleERC20PermitUpg.sol, lines 36-55).
- Ruled out: a pause blocking the direct path: paused() is false at the block, and approve is not gated by the pause (only token transfers are, SYBaseUpg.sol line 178).
- Ruled out: a rated issue: nothing here fails with nobody migrating; the recovery goes through Solidity's ecrecover with all gas forwarded, and no replay is listed.
- Ruled out: the explorer label in the row (SY-cUSD) does not match the on-chain name (SY USDaf Stablecoin), so no label is given; 17 other addresses run the same code and are not described here.
- Ruled out: the row's activity count (153 transactions in 90 days) is not confirmed by the dossier's use data (0 calls), so no activity is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
