---
id: betdex-a626f60c-rotate-signer-before-migrating
format: 2
title: BetDex stops taking signed bets if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the admin can name a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa626f60ccb081c47c7f43f0bb1e40d67e10a5052'
  name: BetDex
  code: verified
  code_url: https://etherscan.io/address/0x606490b252c69f075c8ff48db21e42f758255afc#code
  proxy_of: '0x606490b252c69f075c8ff48db21e42f758255afc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b8260b6a0eb0d6d2389e1cbd451d164c9c6e58b'
value:
  usd: 15
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Name a new signer with setSignerAddress before moving the signer account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  line: 321
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  line: 346
  has: return _verify(signerAddress, hashToSign, v, r, s);
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  line: 354
  has: require(_validateSignatures(input, betSignHash), "Invalid signature");
  says: batchSignedBet places bets only with a valid signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  lines:
  - 528
  - 533
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setSignerAddress, callable by the admin role, replaces signerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  lines:
  - 191
  - 194
  has: function userWithdrawal(
  says: userWithdrawal is a direct call with no signature
  for:
  - what
- id: reserve
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  line: 144
  has: room.reverse += _amount;
  says: room owners' deposits are held as room reserves
  for:
  - whose
- id: winnings
  source: '0x606490b252c69f075c8ff48db21e42f758255afc'
  file: contracts/BetDex.sol
  lines:
  - 490
  - 493
  has: userBalances[roomId][
  says: bettors' winnings are credited to their balances held by the contract
  for:
  - whose
- id: signer
  call: '0xa626f60ccb081c47c7f43f0bb1e40d67e10a5052'
  fn: signerAddress()(address)
  is: '0xbc81ebeb9270678c42347a4a0ffc2ecb1e0a0ac9'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0xbc81ebeb9270678c42347a4a0ffc2ecb1e0a0ac9'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: admin
  call: '0xa626f60ccb081c47c7f43f0bb1e40d67e10a5052'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbc81ebeb9270678c42347a4a0ffc2ecb1e0a0ac9'
  is: true
  says: the signer account holds DEFAULT_ADMIN_ROLE, so it can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xa626f60ccb081c47c7f43f0bb1e40d67e10a5052'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa626f60ccb081c47c7f43f0bb1e40d67e10a5052'
  is: 14900000
  says: the proxy holds 14.9 USDT
  for:
  - notes
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token is USDT
  for:
  - notes
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: USDT has 6 decimals
  for:
  - notes
- id: padmin-owner
  call: '0x1b8260b6a0eb0d6d2389e1cbd451d164c9c6e58b'
  fn: owner()(address)
  is: '0xdf376242a37125862bbd82b5fa2bf8f88473280d'
  says: the proxy admin contract's owner
  for:
  - notes
- id: padmin-owner-eoa
  code: '0xdf376242a37125862bbd82b5fa2bf8f88473280d'
  is: empty
  says: the proxy admin's owner has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a626f60c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BetDex proxy: signed bets pass only when plain ecrecover returns the one stored signer, no ERC-1271
    selector. That signer, an account without code that has sent transactions, also holds DEFAULT_ADMIN_ROLE and
    can name a new signer with setSignerAddress, even while paused. Live: not paused, the USDT room has free reserve.
    Withdrawals need no signature, so nothing is locked: INFORMATIONAL migration notice (PQ-17), impact liveness,
    re-rated from LOW. whose is mixed (room owner reserve and fees plus a bettor''s balance in the 14.9 USDT). Author
    and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa/compare/entry (BetDex.sol 321, 346, 354) show bets need the stored signer's ecrecover; setter and admin show the signer itself can rotate; paused false states the path open."
  claims: "e6706d143185510feded1428f69aa97fb09df7105b7e5a1dc767198d874791f9"
related: []
---

## What happens

BetDex accepts signed bets only when ECDSA recovers its one stored signer key. If that account moves to real code, new bets stop until the admin names a new key; an EIP-7702 delegation keeps working. Users withdraw their balances without a signature.

## Evidence

- [batchSignedBet](https://etherscan.io/address/0x606490b252c69f075c8ff48db21e42f758255afc#code) takes bets only if ECDSA recovers the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x606490b252c69f075c8ff48db21e42f758255afc#code) lets the admin replace the key; the signer account holds the admin role itself.

## Reviewer notes

### Mechanism

The proxy runs BetDex. batchSignedBet (line 354) requires _validateSignatures, which checks a 90-second timestamp window and calls _validateAuthorization; that hashes the EIP-712 digest and calls _verify(signerAddress, ...) (line 346), where ecrecover (line 321) must return the stored signerAddress. setSignerAddress (lines 528-533, onlyRole(DEFAULT_ADMIN_ROLE)) replaces the key. At the block the signer is an account without code that also holds DEFAULT_ADMIN_ROLE, the contract is not paused, and the proxy holds 14.9 USDT (14,900,000 units, 6 decimals). The admin acts by direct call, so a signer account that moved to real code can still call setSignerAddress from it. The proxy admin contract's owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify has only ecrecover (lines 313-327).
- Ruled out: a paused or unset path: paused() is false and signerAddress is set at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the available gas.
- Ruled out: users' exit needing the signer: userWithdrawal (line 191) needs no signature, so nothing is locked by the signer migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
