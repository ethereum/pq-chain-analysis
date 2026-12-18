---
id: weth-9d7c2a11-signed-shortcut-lost
format: 2
title: SportX WETH holders lose signed unwrap and approval once on real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost when a holder moves to real code; direct withdraw and approve stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  name: WETH
  project: sportx
  label: 'deployed by SX Network: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9#code
  copies: 2
  family: 4918453812ad27b39b0287a9e161a8d8
  upgradeable: 'no'
value:
  usd: 4993
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders moving to real code to use withdraw and approve directly; withdraw pays with a 2,300-gas transfer
  their code must accept.
evidence_level: source
checks:
- id: metawithdraw
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  line: 201
  has: require(holder == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: metaWithdraw accepts the unwrap only if ECDSA recovers the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  line: 248
  has: require(holder == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit sets the allowance only if ECDSA recovers the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  lines:
  - 364
  - 367
  has: _withdraw(msg.sender, amount);
  says: withdraw unwraps the caller's own balance with no signature
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  lines:
  - 301
  - 307
  has: _allowed[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: payout
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  line: 390
  has: holder.transfer(amount);
  says: unwrapping pays the holder with transfer, which forwards 2,300 gas
  for:
  - action
  - what
- id: deposit
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  lines:
  - 398
  - 399
  has: _balances[sender] = _balances[sender].add(amount);
  says: ETH sent in is credited 1:1 to the sender's WETH balance
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  is: '2766751786471458907'
  says: the contract holds 2.77 ETH that backs holders' WETH
  for:
  - whose
- id: relayed
  tx: '0xd38a42672dc6da58e1721eef4ddde1c040fb2415123fba81d7fd94e7f86a2d52'
  to: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  ok: true
  says: a third party called metaWithdraw (selector 0xb2c100a1) for holder 0x5ac8...3365 and it succeeded
  for:
  - evidence-2
- id: team
  source: '0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9'
  file: WETH.sol
  line: 106
  has: string public constant name = "SportX WETH";
  says: the verified source names the token SportX WETH
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d7c2a11, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SportX WETH: metaWithdraw and permit accept only the holder''s plain ecrecover signature (lines 201,
    248), with no ERC-1271 path; a holder whose account takes real code loses them, while withdraw and approve by
    direct call stay open and WETH can be moved to another account by transfer. PQ-19, INFORMATIONAL, impact liveness
    (funds are not locked: the token transfers). The refuter tried every attempt and agreed; no correction.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: metaWithdraw/permit require ecrecover==holder (WETH.sol:201,248) with no ERC-1271; withdraw/approve stay direct (364,301); relayed tx 0xd38a\u2026 from a third party"
  claims: "86576659c580bb7b0e69bc6cd3a72c4a1ff79b8c81ff23baaeff89c776571334"
related: []
---

## What happens

SportX WETH lets a holder unwrap or approve a spender by a direct call or by an ECDSA signature a relayer submits. A holder whose account takes real code loses the signed unwrap and approval; an EIP-7702 delegation keeps working. The direct calls stay open; withdraw pays with a 2,300-gas transfer.

## Evidence

- [metaWithdraw and permit](https://etherscan.io/address/0x9d7c2a11322416436f0827e7bbdb3ae40ba693f9#code) require the address recovered with ECDSA to equal the holder named in the call.
- A relayer [submitted a signed unwrap](https://etherscan.io/tx/0xd38a42672dc6da58e1721eef4ddde1c040fb2415123fba81d7fd94e7f86a2d52) for a holder in February 2020.

## Reviewer notes

### Mechanism

metaWithdraw (lines 175-207) builds an EIP-712 digest of (holder, amount, nonce, expiry), requires ecrecover(digest) == holder, checks expiry and the unwrap nonce, then _withdraw burns the balance and pays the holder with holder.transfer (line 390, 2,300 gas). permit (lines 220-254) does the same for (holder, spender, nonce, expiry, allowed) and sets the allowance to max or zero. withdraw (lines 364-367) and approve (lines 301-307) do the same acts for msg.sender with no signature. The domain separator at the block matches chain id 1 and this address, so signatures are checkable on mainnet. Both recoveries forward all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating. A holder whose account takes real code cannot sign; it calls withdraw or approve itself. If its code cannot receive a 2,300-gas transfer, it can transfer its WETH to an account that can and unwrap there.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs take GAS (all remaining gas), and the scan records no constant.
- Ruled out: an ERC-1271 path for holders with code: metaWithdraw and permit have none (lines 200-201, 247-248).
- Ruled out: a signature another party already acted on: the signed unwrap and permit take effect when submitted; nothing is given against them earlier, so this is a notice, not a rated finding.
- Ruled out: upgradeability: no upgradeTo selector, no delegatecall in the scan, and the tool reads no proxy slot or admin.
- Ruled out: funds locked for a migrated holder: withdraw pays only msg.sender with 2,300 gas, but transfer() lets the holder move WETH to an account that accepts it first.
- Ruled out: totalSupply() returns 0 while the address holds 2.77 ETH: _deposit never adds to _totalSupply, so the value is read from the ETH balance, not the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
