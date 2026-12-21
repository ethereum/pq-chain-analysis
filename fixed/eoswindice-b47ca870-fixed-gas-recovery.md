---
id: eoswindice-b47ca870-fixed-gas-recovery
format: 2
title: EOSWINDice's fixed 3,000-gas signature check would refund every bet
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant in code that is not a proxy and has no upgrade function.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  name: EOSWINDice
  code: verified
  code_url: https://etherscan.io/address/0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep this game paused or unconfigured, and run any new game on a contract that gives the signature check
  all its gas.
evidence_level: source
checks:
- id: gas
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1137
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: bytes
  bytecode: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
- id: ver
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 976
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1899
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback settles each bet
  for:
  - what
- id: skip
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1909
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0){
  says: a failed Ledger proof takes the refund branch
  for:
  - evidence-2
  - what
- id: refund
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1919
  has: data.player.transfer(data.etherReceived);
  says: the refund branch sends the bet back
  for:
  - evidence-2
  - what
  - whose
- id: refundon
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: REFUNDSACTIVE()(bool)
  is: true
  says: refunds are on at the block
  for:
  - what
- id: setproof
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1687
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set in the constructor
  for:
  - justification
- id: no-proxy
  storage: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: bankroller
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: BANKROLLER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no bankroll contract is set at the block
  for:
  - what
- id: maxwin
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  line: 1866
  has: <= getMaxWin());
  says: play requires the maximum win, read from the bankroll
  for:
  - what
- id: maxwinx
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: getMaxWin()(uint256)
  reverts: true
  says: getMaxWin reverts at the block, so play reverts too
  for:
  - what
- id: played
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: GAMESPLAYED()(uint256)
  is: 0
  says: no roll was ever played
  for:
  - what
- id: setonce
  source: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  file: EOSWINDice.sol
  lines:
  - 1742
  - 1749
  has: require(msg.sender == OWNER && BANKROLLER == address(0));
  says: the owner can set the bankroll once while it is unset
  for:
  - action
  - what
- id: owner
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: OWNER()(address)
  is: '0x2207358972e37f663a5480dbaa09715e8b0fc4ff'
  says: the owner
  for:
  - action
  - what
- id: ownercode
  code: '0x2207358972e37f663a5480dbaa09715e8b0fc4ff'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x2207358972e37f663a5480dbaa09715e8b0fc4ff'
  is: 981
  says: the owner has sent transactions
  for:
  - action
  - what
- id: pause
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: setGamePaused(bool)()
  args:
  - true
  from: '0x2207358972e37f663a5480dbaa09715e8b0fc4ff'
  is: ''
  says: a simulated pause by the owner succeeds
  for:
  - action
- id: pausex
  call: '0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919'
  fn: setGamePaused(bool)()
  args:
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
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
- who: r-b47ca870, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: EOSWINDice (verified): the Ledger proof''s signatures are recovered by safer_ecrecover with call(3000,
    1, ...) (line 1137), so under EIP-8151 no proof verifies and every callback refunds the bet. CRITICAL, PQ-14:
    a gas amount fixed in code with no update path (no proxy, no upgradeTo, proof type set only in the constructor),
    whatever it holds. Dormant but not closed: BANKROLLER is unset and the live owner can still set it once. Fix:
    keep the game unconfigured and use a new contract. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOSWINDice (verified): the Ledger proof's signatures are recovered by safer_ecrecover with call(3000, 1, ...) (line 1137), so under EIP-8151 no proof verifies and every callback refunds the bet. CR..."
  claims: "52b0b843992ad40768aec66a59b1e5c200fd0aca5f43c335b4f01c7610367656"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the refund branch sends the bet back, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "5b6ab50bc315fd2da348456367ebcea12d60d9d9d9c738e033c051bb88e708bb"
related: []
---

## What happens

EOSWINDice settles dice bets in an Oraclize callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every bet is refunded instead. No bankroll is set, so bets revert and none was ever played; the owner can set one. Oraclize's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919#code) calls the signature precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xb47ca870d543da6d8ed64b5ea86d240cfbbdc919#code) refunds the bet when the Ledger proof fails; only a passed proof settles it.

## Reviewer notes

### Mechanism

play (line 1855 on) requires getMaxWin, which reads BANKROLLER.getBankroll() (line 1732), then asks the bankroll to pay the oracle (line 1873) and sends a Provable random query. __callback (line 1899) checks the oracle sender, then oraclize_randomDS_proofVerify__returnCode (line 1909). The Ledger proof's signatures go through verifySig, which compares the recovered address with the expected key (line 976) and recovers with safer_ecrecover: call(3000, 1, ...) at line 1137, a constant 3,000 gas (bytecode 6001610bb8f1). Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, no proof verifies, and every callback takes the refund branch (line 1919; REFUNDSACTIVE is true), so no bet can ever settle. The proof type is set only in the constructor (line 1687). At the block BANKROLLER is zero, so getMaxWin and every play revert; GAMESPLAYED and LIABILITIES are 0. The owner, an account with no code and 981 transactions, can set a bankroll once with setBankrollerContractOnce (lines 1740-1750) and can pause the game with setGamePaused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, upgradeTo is absent, and the 3,000 is a literal in safer_ecrecover; no setter changes the proof type.
- Ruled out: locked funds: the contract holds no ETH and LIABILITIES is 0; a refund path (refund, line 1831) returns a bet without a signature after six hours.
- Ruled out: path closed for good: the owner is a live account and setBankrollerContractOnce has never been used (BANKROLLER is zero), so the game can still be started.
- Ruled out: the fixed Ledger key in the proof check: it is checked through the same fixed-gas call, so this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the refund path's own source line (task #2225).
