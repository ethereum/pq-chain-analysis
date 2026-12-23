---
id: contract-5d2088e4-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it and only the team can pay out."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5d2088e4b9e0e0e925a7349a64066821a6d310eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 202
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw before moving their accounts to code; for one who has not, pay it out with clearBalance."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; admin-pays and admin-only show the team-only clearBalance, whose CALL at 0x1128 sends ADDRESS BALANCE to the named address."
  claims: "cd03bca119cd411ccafdc72f0297f04bc1722b543233775c91090c6928d52cc6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "05c0ae951de31af6de36adddb2ca0d4e46e11684c96df07bc36172f7b696325b"
related: []
checks:
- id: "gate-reason"
  bytecode: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 38550675252908
  - 0
  - 0
  says: "player 3 has 0.0000385 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  data: "0x3ccfd60b"
  from: "0x4081b64517703cd9a7e7370d7b787938a803f218"
  is: "0x"
  says: "withdraw called from player 3, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0x4081b64517703cd9a7e7370d7b787938a803f218"
  is: "empty"
  says: "player 3 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0x4081b64517703cd9a7e7370d7b787938a803f218"
  is: 55
  says: "player 3's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  data: "0x3ccfd60b"
  from: "0x4081b64517703cd9a7e7370d7b787938a803f218"
  override:
    "0x4081b64517703cd9a7e7370d7b787938a803f218":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  has: "5b50803b801561167e57"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player-id"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4081b64517703cd9a7e7370d7b787938a803f218"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - "evidence-2"
  - "notes"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  is: 129101602743864021
  says: "the contract holds 0.1291 ETH"
  for:
  - "notes"
- id: "admin-pays"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  data: "0x32ba65aa0000000000000000000000004081b64517703cd9a7e7370d7b787938a803f218"
  from: "0xe003d8a487ef29668d034f73f3155e78247b89cb"
  is: "0x"
  says: "clearBalance called by the team key, sending the balance to player 3, succeeds"
  for:
  - "what"
  - "justification"
  - "action"
  - "evidence-3"
- id: "admin-only"
  call: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  data: "0x32ba65aa0000000000000000000000004081b64517703cd9a7e7370d7b787938a803f218"
  from: "0x4081b64517703cd9a7e7370d7b787938a803f218"
  reverts_with: "only team just can activate"
  says: "clearBalance called by anyone else reverts"
  for:
  - "evidence-3"
- id: "admin-sweeps"
  bytecode: "0x5d2088e4b9e0e0e925a7349a64066821a6d310eb"
  has: "73e003d8a487ef29668d034f73f3155e78247b89cb"
  says: "the code names the team key"
  for:
  - "notes"
- id: "admin-nonce"
  nonce: "0xe003d8a487ef29668d034f73f3155e78247b89cb"
  is: 163
  says: "the team key has sent transactions"
  for:
  - "action"
- id: "admin-code"
  code: "0xe003d8a487ef29668d034f73f3155e78247b89cb"
  is: "empty"
  says: "the team key is an account without code"
  for:
  - "action"
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6091606051116100bb577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260006102605260806102006024610100735d2088e4b9e0e0e925a7349a64066821a6d310eb5afa156100b557610200516102205101610240510161026051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000003600000000000000000000000000000000000000000000000062a33304587df1cc'
  says: 'a loop over all 145 player ids: 54 have vaults, 7.1076 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0x5d2088e4b9e0e0e925a7349a64066821a6d310eb'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004edf6e6398d235800000000000000000000000000000000000000000000000012f31a8a6e875b37'
  says: player 1 is 0x87d9390e, whose vaults add up to 1.7207 ETH
  for:
  - whose
  - notes
- id: operator-1-code
  bytecode: '0x5d2088e4b9e0e0e925a7349a64066821a6d310eb'
  has: 87d9390eca10eddf906a6398552a6121d01fe01d
  says: the game's running code names 0x87d9390e
  for:
  - whose
  - notes
- id: operator-11
  call: '0x5d2088e4b9e0e0e925a7349a64066821a6d310eb'
  data: '0x63066434000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001718fdced99cb400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 11 is 0x5e62ad58, whose vaults add up to 0.0065 ETH
  for:
  - whose
  - notes
- id: operator-11-code
  bytecode: '0x5d2088e4b9e0e0e925a7349a64066821a6d310eb'
  has: 5e62ad58d850bf7f920e30384b7e96fdadb14de2
  says: the game's running code names 0x5e62ad58
  for:
  - whose
  - notes
---


## What happens

This unverified game keeps players' balances and pays them in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw; only the team key can then move its balance, by sending the whole contract balance to one address.

## Evidence

- The [runtime code](https://etherscan.io/address/0x5d2088e4b9e0e0e925a7349a64066821a6d310eb#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0x4081b64517703cd9a7e7370d7b787938a803f218) succeeds with 0.0000385 ETH in its vault; the same call reverts once that account has code.
- [clearBalance](https://etherscan.io/address/0x5d2088e4b9e0e0e925a7349a64066821a6d310eb#code) lets the team key send the whole balance to any address; anyone else is refused.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. clearBalance (0x32ba65aa, the CALL at 0x1128) sends the whole balance to an address the team key 0xe003d8a4... names. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 3 (no code, 55 transactions) it succeeds; with a state override that gives player 3 one byte of code it reverts with the same reason. getPlayerVaults(3) gives 0.0000385 ETH. The contract holds 0.1291 ETH.
- Whose: the operator's own accounts, named in the game's code: player 1 (0x87d9390e, 1.7207 ETH), player 11 (0x5e62ad58, 0.0065 ETH). Together 1.7272 ETH, 24.3% of the 7.1076 ETH that all vaults claim (more than the 0.1291 held), so mixed. All 145 player ids were read.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): clearBalance found to let the team key pay out; justification, action, What and Mechanism corrected; admin, code-size, player-id and balance checks added; scan count dropped.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 54 players owed 7.10758073 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
