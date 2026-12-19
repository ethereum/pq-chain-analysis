---
id: game-2704979b-fixed-gas-recovery
format: 2
title: Game's fixed 3,000-gas proof check stops its dice bets from ever being played
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in code that cannot be upgraded; no owner setter touches the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2704979baf77722a1ed87f718d5535230b576682'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x2704979baf77722a1ed87f718d5535230b576682#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa0cb1378459c42c9765c53038d0d619991d56fd4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Retire this game, or redeploy it with a recovery that forwards all gas: no function here can change the
  proof check.'
evidence_level: source
checks:
- id: gasline
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 1230
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a literal 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gascall
  bytecode: '0x2704979baf77722a1ed87f718d5535230b576682'
  has: 60006001610bb8f1
  says: the runtime code at this address calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: verify
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 1068
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig recovers the proof's signer through safer_ecrecover
  for:
  - what
- id: sig1
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 1175
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every randomness proof checks the session key's signature with verifySig
  for:
  - what
- id: cbonly
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 2415
  has: require((msg.sender == oraclize_cbAddress()));
  says: only Provable's callback address can deliver the randomness
  for:
  - what
- id: cbfail
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 2423
  has: if (oraclize_randomDS_proofVerify__returnCode(myId, result, proof) != 0) {
  says: a bet is drawn only when the proof check returns 0
  for:
  - evidence-2
  - what
- id: refund
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 2425
  has: sendEthWin(query.gamer, query.amount);
  says: on a failed proof the bettor gets the stake back instead of a draw
  for:
  - evidence-2
  - what
  - whose
- id: lotreq
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 2462
  has: require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);
  says: a lottery draw reverts when the proof check fails
  for:
  - evidence-2
  - what
- id: onlygame
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 1928
  has: require(msg.sender == gameAddress, 'The sender must be a game contract.');
  says: the token's sendToGame and gameDividends, which placeBet calls, accept only the token's gameAddress
  for:
  - evidence-3
  - what
- id: gameaddr
  call: '0x0ab165b521c41d845c23d2b5f957824ee06ea9bc'
  fn: gameAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the game's token names no game at the block, so placeBet reverts
  for:
  - evidence-3
  - what
- id: noplayers
  call: '0x2704979baf77722a1ed87f718d5535230b576682'
  fn: players(uint256)(address)
  args:
  - 0
  reverts: true
  says: 'the players list is empty: no bet was ever placed'
  for:
  - evidence-3
  - what
- id: setgame
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  line: 2041
  has: function setGameAddress(address newGameAddress) public onlyOwner {
  says: the token's owner can set the game address
  for:
  - what
- id: tokowner
  call: '0x0ab165b521c41d845c23d2b5f957824ee06ea9bc'
  fn: owner()(address)
  is: '0xfe41bbc5ca092e144e765d5667d633ef1bfc65e5'
  says: the token's owner is 0xfe41...65e5
  for:
  - what
- id: tokownercode
  code: '0xfe41bbc5ca092e144e765d5667d633ef1bfc65e5'
  is: empty
  says: the token's owner is an account with no code, which can still call setGameAddress
  for:
  - what
- id: setters
  source: '0x2704979baf77722a1ed87f718d5535230b576682'
  file: Game.sol
  lines:
  - 2383
  - 2405
  has: function setOraclizeGasLimit(uint gasLimit) external onlyOwner {
  says: the owner's setters change gas price, callback gas, beneficiary and tokens, and withdraw ETH; none touches
    the recovery
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
- id: no1967
  storage: '0x2704979baf77722a1ed87f718d5535230b576682'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - upgradeable
- id: noupgrade
  selector: '0x2704979baf77722a1ed87f718d5535230b576682'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - upgradeable
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first known callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-2704979b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Game (verified): safer_ecrecover gives the Provable proof''s recovery a fixed 3,000 gas in this
    address''s own code; a failed proof refunds a bet and reverts a lottery draw. Not upgradeable, no setter reaches
    the proof check: re-rated MEDIUM to CRITICAL, PQ-14 (a gas amount fixed in code with no update path). Dormant,
    not closed: no bet ever placed; the token''s owner or the Game owner can reopen betting. Refuter agreed; no
    correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Game (verified): safer_ecrecover gives the Provable proof's recovery a fixed 3,000 gas in this address's own code; a failed proof refunds a bet and reverts a lottery draw. Not upgradeable, no sette..."
  claims: "ff5b54e14c57ea0656a34df68d645f3319c6260bf4caf4add06b9159524ece59"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: on a failed proof the bettor gets the stake back instead of a draw, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "9d390614db25e1bd658816dce190e43f5274c0799ee86adc42250ec43b9d312d"
related: []
---

## What happens

Game settles dice bets by Provable randomness checked by a 3,000-gas recovery. Under EIP-8151 every proof fails, so bets are refunded, never played, and lottery draws revert. No bet was ever placed; the token's owner can reopen betting. Provable's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x2704979baf77722a1ed87f718d5535230b576682#code) calls the precompile with call(3000, 1, ...); the runtime code holds that constant and no setter changes it.
- [__callback](https://etherscan.io/address/0x2704979baf77722a1ed87f718d5535230b576682#code) plays a bet only when the proof check passes; otherwise it refunds the stake, and a lottery draw reverts.
- [placeBet](https://etherscan.io/address/0x2704979baf77722a1ed87f718d5535230b576682#code) needs its token to name this game; at the block the token names none and no player is recorded.

## Reviewer notes

### Mechanism

__callback (line 2414) accepts only Provable's callback address (line 2415). For a bet it calls oraclize_randomDS_proofVerify__returnCode (line 2423); the Ledger proof check calls verifySig (line 1175), which recovers through safer_ecrecover (line 1068), and safer_ecrecover calls the precompile with call(3000, 1, 0, size, 128, size, 32) (line 1230). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the output buffer keeps the hash, the signer compare fails, and returnCode is non-zero. The bet branch then sends the stake back (line 2425) instead of drawing; the two lottery branches require returnCode == 0 (lines 2462, 2497) and revert. The fault runs in this address's own runtime code (bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL); Game creates no other contract. At the block, placeBet reverts: an ETH bet calls investToken.gameDividends (line 2583) and a token bet calls sendToGame (line 2246), both onlyGame (line 1928), and the token 0x0ab1...a9bc has gameAddress zero. players(0) reverts, so no bet was ever placed. The token's owner 0xfe41...65e5 is an account with no code and can call setGameAddress (line 2041); the Game owner 0xa0cb...6fd4 can also point setInvestToken at another token. bonusToken is unset, so the lotteries have never run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: the EIP-1967 slot is empty, upgradeTo is absent, and the owner setters (lines 2383-2405) change gas price, callback gas, beneficiary, tokens and withdraw ETH; none touches the literal 3,000 gas.
- Ruled out: Same payout on both outcomes: the proof result gates the bet branch (draw versus stake refund) and the lottery branches (draw versus revert).
- Ruled out: Fault only in creation code it deploys: the 3,000-gas call is in this address's runtime code, and the source has no contract creation.
- Ruled out: Path closed for good: the Game owner and the token owner are accounts with no code that can still reopen betting, and Provable's connector admin is an account with no code that can register a callback sender, so the path is dormant, not closed.
- Ruled out: A wrong verdict that takes others' funds: a failed proof refunds the bettor's stake, so players do not lose; the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that returns the bettor's stake (task #2225).
