---
id: zrtokencrowdsale-0c862c4a-signed-shortcut-lost
format: 2
title: ZRT holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  name: ZRTokenCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7089fad9e300d07021fee20589b102cb0172c2b'
value:
  usd: 33998
  whose: operator
  basis: held
activity:
  txs_90d: 1690
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: symbol()(string)
  is: ZRT
  says: the token's symbol is ZRT
  for:
  - what
- id: supply
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: totalSupply()(uint256)
  is: '2100000000000000000000000000'
  says: 2,100,000,000 ZRT exist at the block
  for:
  - notes
- id: own-balance
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  is: '1866432604615974291857106752'
  says: the contract holds 1,866,432,604 ZRT; the rest of the supply is held by others
  for:
  - what
- id: not-paused
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: period
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: currentPeriod()(uint256)
  is: '3'
  says: the crowdsale is in period 3 of 201 at the block
  for:
  - what
- id: permit-recover
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: ecrecover
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error
  for:
  - evidence-1
  - evidence-2
  - what
- id: approve-direct
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-recover
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 155
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 162
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
- id: delegate-direct
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  is: '18840000000000000000'
  says: the contract holds 18.84 ETH, the whole $33,998
  for:
  - whose
- id: artist
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: artist()(address)
  is: '0xF2A6bAeDe337D399Be9546FdF18063F9d5b842f0'
  says: the artist who may withdraw the ETH
  for:
  - whose
- id: artist-eoa
  code: '0xf2a6baede337d399be9546fdf18063f9d5b842f0'
  is: empty
  says: the artist is a plain account
  for:
  - whose
- id: withdraw-src
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: mainnet/ZRDAO.sol
  lines:
  - 376
  - 380
  has: '(bool success, ) = payable(artist).call{value: balance}("");'
  says: withdraw sends the whole ETH balance to the artist
  for:
  - whose
- id: withdraw-gate
  call: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  fn: withdraw()()
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x6bebaa53'
  says: anyone but the artist gets NotArtist
  for:
  - whose
- id: buy-src
  source: '0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400'
  file: mainnet/ZRDAO.sol
  lines:
  - 273
  - 274
  has: userContributions[period][msg.sender] += msg.value;
  says: a purchase only records a share of the period's tokens; no refund path exists
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0c862c4a, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $33,998 held is the contract''s 18.84 ETH, the current sale''s proceeds that artist()
    0xF2A6…42f0 (an EOA) withdraws at will via withdraw(); contributors have no ETH claim. Set value.whose to operator
    (header: ''operator''s funds''); the ZRT owed to buyers is unpriced and not in the figure (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZRTokenCrowdsale (ZRT): OpenZeppelin 5 permit and delegateBySig take only ECDSA from the holder
    (no ERC-1271); approve and delegate do the same acts directly. Sale running; 233.57M of 2.1B ZRT held by others.
    The $33,998 is 18.84 ETH of sale proceeds that withdraw() pays only to the artist (operator). LOW -> INFORMATIONAL
    PQ-19, liveness. Refuter objected only to whose (users -> operator); the reader changed it with the refuter''s
    checks and resubmitted ACCEPTED.'
related: []
---

## What happens

The ZRT token, also a running crowdsale, lets holders approve and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x0c862c4aff0c87f3b4e93350ecf2dd6ada0c5400#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

ZRTokenCrowdsale (ZRDAO.sol) is both the ZRT token (OpenZeppelin 5 ERC20, ERC20Permit, ERC20Votes) and a per-period crowdsale that holds the unsold and unclaimed supply. permit (ERC20Permit.sol 42-65) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 59; ecrecover at ECDSA.sol line 190, a zero result is an error that reverts) and requires it to equal the owner named in the call (line 60), then sets that owner's allowance (line 64). approve (ERC20.sol 120-122) sets the caller's own allowance with no signature. delegateBySig (Votes.sol 144-163) recovers the signer (155-160), uses its nonce and delegates the signer's votes (162); delegate (136-138) delegates the caller's own votes. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. The sale's buy and claim functions act for msg.sender and take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit and delegateBySig call only ECDSA.recover.
- Ruled out: another signed function: ZRDAO.sol has no recovery of its own; buyInPeriod, claim, claimMultiple and claimAll use msg.sender, and the owner, artist and team functions check msg.sender.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's ecrecover, with no gas amount set in code.
- Ruled out: an address not in use: the sale is in period 3 and not paused, and 233,567,395 ZRT (2,100,000,000 minus the contract's own 1,866,432,604) sit outside the contract.
- Ruled out: the held value as the exposure: the 18.84 ETH is sale proceeds that the artist withdraws with no signature; nothing of the holders is locked since approve and delegate stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
