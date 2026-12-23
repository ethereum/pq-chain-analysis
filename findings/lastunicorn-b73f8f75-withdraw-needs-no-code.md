---
id: lastunicorn-b73f8f75-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  name: "LastUnicorn"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb73f8f75cc233ec7a451d44859e06167e47c1942#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 761
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 175
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 176
  has: "non smart contract address only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  lines:
  - 442
  - 444
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 471
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 499
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "non smart contract address only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  data: "0x3ccfd60b"
  from: "0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa"
  is: 21
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 103900989488798824
  - 0
  says: "player 7 has 0.103901 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1059
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1068
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1023
  has: "msg.sender == address(UnicornBook)"
  says: "only the UnicornBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 114
  has: "0x98547788f328e1011065E4068A8D72bacA1DDB49"
  says: "the UnicornBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x98547788f328e1011065e4068a8d72baca1ddb49"
  file: "PlayerBook.sol"
  line: 403
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the UnicornBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x98547788f328e1011065e4068a8d72baca1ddb49"
  file: "PlayerBook.sol"
  line: 407
  has: "plyr_[pID_].addr = _addr;"
  says: "the UnicornBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1133
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1133
  has: "if (!address(TeamUnicorn).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to TeamUnicorn"
  for:
  - whose
  - notes
- id: send-1242
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1242
  has: "if (!address(TeamUnicorn).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to TeamUnicorn"
  for:
  - notes
- id: decl-teamunicorn
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 113
  has: "0xBB14004A6f3D15945B3786012E00D9358c63c92a"
  says: "TeamUnicorn is a constant of the code"
  for:
  - notes
- id: com-pot
  source: "0xb73f8f75cc233ec7a451d44859e06167e47c1942"
  file: "LastUnicorn.sol"
  line: 1117
  has: "uint256 _com = (_pot / 10);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6043606051116100b0577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073b73f8f75cc233ec7a451d44859e06167e47c19425afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000006bcdee464776c32'
  says: 'a loop over all 67 players: 30 are owed 0.4855 ETH, the game''s whole balance'
  for:
  - whose
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e53-0a04-7530-bbcd-e65a70b5c309, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full payout, and the UnicornBook's write-once address; the round-end share to TeamUnicorn makes whose mixed."
  claims: "95312b403d141f4833bea5618ad136ece36be9bc3cec143b4dfff538082f6b3e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read from state; whose mixed to users, because the vaults claim the whole balance."
  claims: "c75fec45dde51c2b019d06c052309a34fec3dd4d9dc20a91957495eba8042b5c"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xb73f8f75cc233ec7a451d44859e06167e47c1942#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 7](https://etherscan.io/address/0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa), holding 0.103901 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (LastUnicorn.sol lines 442-444) carries isHuman, which reads the code size of the caller and reverts with "non smart contract address only" unless it is zero (lines 175-176). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 471 and 499). A player's address comes from the UnicornBook at 0x98547788f328e1011065E4068A8D72bacA1DDB49, a constant of the code (line 114). The game writes it itself only for a caller new to the game (lines 1059 and 1068); otherwise only the UnicornBook may set it (line 1023). The UnicornBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 403 and 407), so an id keeps the address it was created for. The other sends of ETH, in endRound and distributeExternal (lines 1133 and 1242), pay TeamUnicorn only (TeamUnicorn is a constant of the code, line 113). When a round ends, a share of the pot goes to the operator (lines 1117 and 1133), but its one round has been shared out, so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 7 (0xdeadbeef9c8846c434b2b55b73d735d51ceac1aa), which has no code and has sent 21 transactions, it succeeds. Its vaults: 0.103901 ETH. No player with a balance holds an EIP-7702 delegation today.
- Whose: all 67 players were read: 30 are owed 0.485508 ETH, the whole balance, so no pot is left for the operator to cut; none of its own accounts is owed anything.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: confirmed.
- 2026-12-23: #4849: every player read from state; `whose` mixed to users, because the vaults claim the whole balance.
