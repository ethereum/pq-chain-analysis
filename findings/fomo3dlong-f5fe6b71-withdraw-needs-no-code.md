---
id: fomo3dlong-f5fe6b71-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 55171
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  line: 226
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  line: 227
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  lines:
  - 513
  - 515
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  line: 545
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  line: 574
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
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
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  data: "0x3ccfd60b"
  from: "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  data: "0x3ccfd60b"
  from: "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f"
  override:
    "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f"
  is: 168
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f"
  is: 5
  says: "the address is player 5 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 5
  is:
  - 0
  - 96327921089625565
  - 24505284950806421
  says: "player 5 has 0.1208 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  has: "ed8c249b7eb8d5b3cf7e0d6ccfa270249f7c0cef"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e"
  file: "FoMo3Dlong.sol"
  line: 1115
  has: "require (msg.sender == address(PlayerBook)"
  says: "only the PlayerBook can set a player's address in the game"
  for:
  - notes
  - justification
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b607f606051116100b0577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073f5fe6b716c0cd0e88059d8b3d8385c086012eb0e5afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000156c99604d643778'
  says: 'a loop over all 127 players: 20 are owed 1.5438 ETH together'
  for:
  - evidence-3
  - notes
- id: prize-division
  source: '0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e'
  file: FoMo3Dlong.sol
  line: 1666
  has: _win.mul(plyr_[_pid].lbks / count)
  says: payLast divides a buyer's share before multiplying, so a shared prize rounds to nothing
  for:
  - evidence-3
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout; PlayerBook only assigns ids to new addresses. WETH reverts, player succeeds, same player given 1 byte of code reverts."
  claims: "39179634f4793da3572300c0dfaccd0030d662f6c03e4d78e723b6b02d414df1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read: the vaults claim 1.5438 of the 38.1353 ETH held."
  claims: "f0e3b5e5ebe1934080609a03ac18ca83bd0f47e0a18bc8f6f033e077c89d9633"
related: []
---

## What happens

FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 5](https://etherscan.io/address/0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f#code), holding 0.1208 ETH, succeeds.
- The vaults of all players add up to 1.5438 of the 38.1353 ETH [held](https://etherscan.io/address/0xf5fe6b716c0cd0e88059d8b3d8385c086012eb0e); almost all the rest was never credited to anyone.

## Reviewer notes

### Mechanism

withdraw (lines 513-515) carries isHuman, which reads extcodesize of the caller (lines 226-227) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 545, 574). A player's address is set once when it first registers, by the PlayerBook at 0xED8c249B7EB8d5b3cF7e0d6CcFA270249f7C0CeF held as a constant in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 5 (0xfde6d621dfcb6847697ab4964bb5e92ac02eef3f), which has no code and has sent 168 transactions, it succeeds. The player's vaults: 0.1208 ETH. Value read: $55,171.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the team's fees (ceo, cfo, coo, cto: lines 1258-1261, 1406-1408, 1416-1419). The PlayerBook has no verified source; its runtime code has the same function selectors as the verified PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811. Player 5 given one byte of code (a state override) is refused with "sorry humans only".
- The other 36.5915 ETH: nearly all prize money. payLast (line 1666) divides before it multiplies, so a prize shared by several last buyers credits none of them (rounds 1 and 2: 48% of 76.07 ETH); 0.08 more is the airdrop pot and the open pot. Nothing moves the lost prizes.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3653): the gate reads the caller's code, not tx.origin; listed the other ETH sends; noted the PlayerBook is unverified; added the player-with-code check.
- 2026-12-23: #4849: every player read: the vaults claim 1.5438 of the 38.1353 ETH held.
