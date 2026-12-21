---
id: play0x-lottoball-46abe926-rotate-signer-before-migrating
format: 2
title: Lottery game's bet signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: New bets stop only if the signer moves to real code first; the owner can replace the signer beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  name: Play0x_LottoBall
  code: verified
  code_url: https://etherscan.io/address/0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b#code
  copies: 3
  family: 75f83753a4410f156294a9bca81555cd
  upgradeable: 'no'
  admin: '0x12348b8d77b8e8ee4dc3ac839e6c500c75976d6b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the bet signer with setSecretSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  line: 426
  has: require (secretSigner == ecrecover(_signatureHash, v, r, s));
  says: placeBet requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  line: 448
  has: require (secretSigner == ecrecover(_signatureHash, v, r, s));
  says: placeTokenBet requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  lines:
  - 312
  - 314
  has: secretSigner = newSecretSigner;
  says: setSecretSigner replaces the stored signer, owner only
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  lines:
  - 248
  - 249
  has: require (msg.sender == owner);
  says: onlyOwner lets only the owner call
  for:
  - action
  - evidence-1
  - justification
- id: refund
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  lines:
  - 727
  - 735
  has: function refundBet(uint commit,uint8 machineMode) external {
  says: refundBet returns an expired bet without any signature
  for:
  - notes
- id: signer
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: secretSigner()(address)
  is: '0xaD670D4b32e03214f411fb5a38110857B81fAB60'
  says: the stored signer at the block
  for:
  - what
- id: signernonce
  nonce: '0xad670d4b32e03214f411fb5a38110857b81fab60'
  is: 358
  says: the signer is an account that has sent transactions
  for:
  - what
- id: owner
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: owner()(address)
  is: '0x12348B8D77B8E8ee4Dc3Ac839e6c500C75976d6b'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x12348b8d77b8e8ee4dc3ac839e6c500c75976d6b'
  is: 103
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x12348b8d77b8e8ee4dc3ac839e6c500c75976d6b'
  is: empty
  says: the owner has no code
  for:
  - action
- id: signercode
  code: '0xad670d4b32e03214f411fb5a38110857b81fab60'
  is: empty
  says: the signer has no code yet
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  is: '0'
  says: the game holds no ETH at the block
  for:
  - what
- id: token
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: ERC20ContractAddres()(address)
  is: '0x60D8234a662651e586173c17Eb45Ca9833a7Aa6C'
  says: the game's configured token
  for:
  - what
- id: tokbal
  call: '0x60d8234a662651e586173c17eb45ca9833a7aa6c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  is: '0'
  says: the game holds none of its token at the block
  for:
  - what
- id: maxprofit
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: maxProfit()(uint256)
  is: '0'
  says: max profit per ETH bet is 0 at the block
  for:
  - what
- id: setmax
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  lines:
  - 322
  - 325
  has: Setting this to zero effectively disables betting.
  says: setMaxProfit is owner only; 0 disables betting
  for:
  - what
- id: fallback
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  line: 308
  has: function () public payable {
  says: anyone can send ETH to the game
  for:
  - what
- id: ethcap
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  lines:
  - 434
  - 435
  has: require (lockedInBets <= address(this).balance);
  says: an ETH bet's possible win is capped by stake plus maxProfit and by the balance
  for:
  - what
- id: tokcap
  source: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  file: Play0x_LottoBall.sol
  line: 457
  has: require (lockedTokenInBets <= ERC20(ERC20ContractAddres).balanceOf(address(this)));
  says: token bets' possible wins are capped by the token balance
  for:
  - what
- id: locked
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: lockedInBets()(uint256)
  is: '0'
  says: no ETH is locked in open bets at the block
  for:
  - what
- id: lockedtok
  call: '0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b'
  fn: lockedTokenInBets()(uint256)
  is: '0'
  says: no token is locked in open bets at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-46abe926-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: betting is not dormant. lockedInBets and lockedTokenInBets are 0, so a signed ETH bet
    whose possible win does not exceed its stake (lines 434-435) and a token bet with possible win 0 (line 457)
    pass today; maxProfit 0 and an empty balance do not stop them. The sentence should say the game holds no ETH
    or game token, but signed bets still pass (only bets that could win more than their stake need funding or a
    higher maxProfit). (the card was edited after this answer)'
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Play0x LottoBall: bets need an ECDSA signature from the stored secretSigner (code-less); owner
    can rotate with setSecretSigner. Card check asked for the bet path''s state; second refuter''s one objection
    (bets not dormant: nothing locked, so bets winning at most their stake still pass) applied to what-3 with lockedInBets
    checks. Migration notice, INFORMATIONAL (was LOW).'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: placeBet/placeTokenBet require secretSigner == ecrecover (Play0x_LottoBall.sol:426,448); setSecretSigner is onlyOwner (312-314), owner live; settle/refund take no signature; no duplicate."
  claims: "1b72eb893f5b4545e1f647c3fe47769c9b4d5506667f31e0306a8d7f2e25f3d9"
related: []
---

## What happens

This lottery accepts a bet only with a signature from one stored signer key. If that key's account moves to real code, new bets fail; an EIP-7702 delegation still works. Bets pass today only if they win at most their ETH stake, or no tokens; bigger ones need funds or a higher owner limit.

## Evidence

- [placeBet and placeTokenBet](https://etherscan.io/address/0x46abe92691a5e341fcf30bc39e1cae12d1e5b73b#code) require the recovered address to equal secretSigner, which the owner can replace with setSecretSigner.

## Reviewer notes

### Mechanism

placeBet (line 426) and placeTokenBet (line 448) require secretSigner == ecrecover(_signatureHash, v, r, s) before a bet is stored. secretSigner is a storage variable, at the block an account with no code that has sent 358 transactions. setSecretSigner (lines 312-314) replaces it and is onlyOwner (lines 248-249); the owner at the block is an account with no code and nonce 103. settleBet and refundBet (lines 727-735) take no signature, so bets already placed can still be settled or refunded after a migration. At the block it holds 0 ETH and 0 of its game token, and maxProfit is 0, and lockedInBets and lockedTokenInBets are 0. Line 434 caps a bet's possible win at its own stake and line 435 caps all locked wins at the ETH balance; line 457 caps token wins at the token balance (0). Anyone can send ETH through the payable fallback (line 308) or the token; the owner raises maxProfit with setMaxProfit (lines 323-325). Settling and refunding (lines 727-735) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: placeBet and placeTokenBet compare the raw ecrecover result only (lines 426, 448).
- Ruled out: a direct path to place a bet without the signer: both bet functions require the signature; no other function stores a bet.
- Ruled out: unset key: secretSigner is a real account (nonce 358), not the constructor's dummy address.
- Ruled out: dead setter: the owner is a live account without code (nonce 103).
- Ruled out: a rated issue: nothing locks under EIP-8151 alone, the recovery is a plain ecrecover with all gas, and placed bets settle or refund without the signer.
- Ruled out: copies of this code at other addresses from the same deployer are separate rows; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
