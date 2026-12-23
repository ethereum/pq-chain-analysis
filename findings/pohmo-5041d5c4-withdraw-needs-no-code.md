---
id: pohmo-5041d5c4-withdraw-needs-no-code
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
  address: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  name: "POHMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5041d5c444c2d730b406ae5ec9199cd8e47e463c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4861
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
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 200
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 201
  has: "require("
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  lines:
  - 467
  - 469
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 499
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 528
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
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
  call: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  data: "0x3ccfd60b"
  from: "0x908599102d61a59f9a4458d73b944ec2f66f3b4f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x908599102d61a59f9a4458d73b944ec2f66f3b4f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x908599102d61a59f9a4458d73b944ec2f66f3b4f"
  is: 1106
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x908599102d61a59f9a4458d73b944ec2f66f3b4f"
  is: 21
  says: "the address is player 21 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 21
  is:
  - 0
  - 34222097122594486
  - 0
  says: "player 21 has 0.034222 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 202
  has: "require(_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction's sender"
  for:
  - notes
- id: pid-new
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1076
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1085
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1040
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 171
  has: "PlayerBook = PlayerBookInterface(playerbook);"
  says: "the constructor sets the PlayerBook once"
  for:
  - notes
- id: book-read
  storage: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  slot: "0x0"
  is: "0xedebe7749b91a475918750842256f23fbe8e3029"
  says: "the PlayerBook the game holds at the block"
  for:
  - notes
- id: book-new
  source: "0xedebe7749b91a475918750842256f23fbe8e3029"
  file: "PlayerBook.sol"
  line: 346
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xedebe7749b91a475918750842256f23fbe8e3029"
  file: "PlayerBook.sol"
  line: 350
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1166
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1166
  has: "admin.transfer(_dev);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1168
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1168
  has: "POHToken.call.value(_PoH)(bytes4(keccak256(\"sendDividends()\")));"
  says: "endRound sends ETH to POHToken"
  for:
  - whose
  - notes
- id: send-1251
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1251
  has: "if (!address(admin).call.value(_dev)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1275
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1275
  has: "POHToken.call.value(_PoH)(bytes4(keccak256(\"sendDividends()\")));"
  says: "distributeExternal sends ETH to POHToken"
  for:
  - notes
- id: send-1289
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1289
  has: "admin.transfer(msg.value);"
  says: "potSwap forwards incoming ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 132
  has: "address private admin = msg.sender;"
  says: "admin is set here"
  for:
  - notes
- id: decl-token
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 170
  has: "POHToken = POHCONTRACT(token);"
  says: "POHToken is set here (in the constructor)"
  for:
  - notes
- id: com-pot
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1147
  has: "uint256 _dev = (_pot / 50);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: com-poh
  source: "0x5041d5c444c2d730b406ae5ec9199cd8e47e463c"
  file: "POHMO.sol"
  line: 1149
  has: "uint256 _PoH = (_pot.mul(potSplit_[_winTID].poh)) / 100;"
  says: "the round-end dividend share is a cut of the pot"
  for:
  - whose
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6035606051116100b0577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260606102006024610100735041d5c444c2d730b406ae5ec9199cd8e47e463c5afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000159f7b78d9a3d1b'
  says: 'a loop over all 53 players: 13 are owed 0.0974 ETH together'
  for:
  - evidence-3
  - whose
  - notes
- id: open-pot
  call: '0x5041d5c444c2d730b406ae5ec9199cd8e47e463c'
  data: '0x747dff42'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006999850700000000000000000000000000000000000000000000000000000000699930a70000000000000000000000000000000000000000000000000000ad8cccb475a10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the sixth value, the open pot, is 0.000191 ETH
  for:
  - whose
  - notes
- id: buy-shares
  source: '0x5041d5c444c2d730b406ae5ec9199cd8e47e463c'
  file: POHMO.sol
  line: 1304
  has: _eth.mul(14)
  says: 14% comes off each buy before the pot; 1% to the operator and 10% for referrals are all that is paid of it
  for:
  - evidence-3
  - notes
- id: token-refuses
  call: '0x3ab063a3f88a8c8ad1527b13cdfe46c50ba5cb74'
  fn: sendDividends()()
  from: '0x5041d5c444c2d730b406ae5ec9199cd8e47e463c'
  reverts: true
  says: POHToken refuses the game's sendDividends() call
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size and tx.origin gate on withdraw, its full payout, and the PlayerBook's write-once address; the round-end share to admin makes whose mixed."
  claims: "3a1aee7f0e802fb18760bf9e387036ef2d97fa2f9fac27d86c27d006402bda3c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose mixed to users; the ETH in no vault explained."
  claims: "d641f63dcc0f33ecc039170755fb1dbee6bf5a8371e82341586f3693caa14499"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5041d5c444c2d730b406ae5ec9199cd8e47e463c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts; [player 21](https://etherscan.io/address/0x908599102d61a59f9a4458d73b944ec2f66f3b4f), holding 0.034222 ETH, succeeds.
- The vaults of all players add up to 0.0974 of the 3.1033 ETH [held](https://etherscan.io/address/0x5041d5c444c2d730b406ae5ec9199cd8e47e463c); almost all the rest was never credited to anyone.

## Reviewer notes

### Mechanism

withdraw (POHMO.sol lines 467-469) carries isHuman, which requires the caller to be the transaction's sender (line 202) and reads the code size of the caller, reverting unless it is zero (lines 200-201). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 499 and 528). A player's address comes from the PlayerBook at 0xedebe7749b91a475918750842256f23fbe8e3029, set once by the constructor (line 171); the game holds it in slot 0 at the block. The game writes it itself only for a caller new to the game (lines 1076 and 1085); otherwise only the PlayerBook may set it (line 1040). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 346 and 350), so an id keeps the address it was created for. The other sends of ETH, in endRound, distributeExternal and potSwap (lines 1166, 1168, 1251, 1275 and 1289), pay admin and POHToken only (admin is set at line 132; POHToken is set in the constructor at line 170). When a round ends, a share of the pot goes to the operator (lines 1147, 1149, 1166 and 1168); the open pot is under 0.00019 ETH, so almost none of the money is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts; from player 21 (0x908599102d61a59f9a4458d73b944ec2f66f3b4f), which has no code and has sent 1106 transactions, it succeeds. Its vaults: 0.034222 ETH. No player with a balance holds an EIP-7702 delegation today.
- Whose: the operator's part is 12% of the open pot (0.00019 ETH) plus nothing in its own accounts (0.0000 ETH): 0.00% of the 3.1033 ETH held, so users. Of 53 players, 13 are owed 0.0974 ETH.
- The other 3.0059 ETH: POHToken refuses the payment (`token-refuses`) and the game ignores that, so its shares stay; and line 1304 takes 14% off each buy but pays only 11%. Nothing moves it.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: confirmed.
- 2026-12-23: #4849: every player read; `whose` mixed to users; the ETH in no vault explained.
