---
id: contract-19a21c17-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x19a21c1715494413a5052924234c58d24b09b15c"
  name: "Fomo4d"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x19a21c1715494413a5052924234c58d24b09b15c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 847
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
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
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; the other ETH sends go to the registerAgent fee wallets, the fee addresses and player 1's end-of-round share, never to a vault."
  claims: "b6aa044ea658b62c2ad83426070f17f11787a5496a9ea5da62d7f3452500407b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "e572627435b724850797c45fdf9a959b02b8396a9b8ccabc909fdcc66451cad2"
related: []
checks:
- id: "name"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  fn: "name()(string)"
  is: "Fomo4d"
  says: "the contract answers the name Fomo4d"
  for:
  - "name"
  - "notes"
- id: "gate-reason"
  bytecode: "0x19a21c1715494413a5052924234c58d24b09b15c"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0x19a21c1715494413a5052924234c58d24b09b15c"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 54878243114224407
  - 61738023503502459
  - 0
  - 0
  says: "player 1 has 0.1166 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  data: "0x3ccfd60b"
  from: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: "0x"
  says: "withdraw called from player 1, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: "empty"
  says: "player 1 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: 2
  says: "player 1's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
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
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  data: "0x3ccfd60b"
  from: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  override:
    "0xfcaec29e70d57d769e35f62c3b1563470d1766b0":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "delegated-vaults"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 0
  - 0
  - 0
  - 80235585642120
  - 0
  says: "player 10 has 0.0000802 ETH in its vaults"
  for:
  - "evidence-3"
  - "notes"
- id: "delegated-code"
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - "evidence-3"
- id: "delegated-refused"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - "evidence-3"
  - "notes"
- id: "code-size"
  bytecode: "0x19a21c1715494413a5052924234c58d24b09b15c"
  has: "5b50803b80156117cc57"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player-id"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - "evidence-2"
  - "notes"
- id: "player10-id"
  call: "0x19a21c1715494413a5052924234c58d24b09b15c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 10
  says: "the address is player 10 of this game"
  for:
  - "evidence-3"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x19a21c1715494413a5052924234c58d24b09b15c"
  is: 541674120151494315
  says: "the contract holds 0.5417 ETH"
  for:
  - "notes"
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b600d606051116100d1577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260006102605260006102805260006102a05260c061020060246101007319a21c1715494413a5052924234c58d24b09b15c5afa156100cb576102005161022051016102405101610260510161028051016102a051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000076b32cc073fe6de'
  says: 'a loop over all 13 player ids: 12 have vaults, 0.5346 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0x19a21c1715494413a5052924234c58d24b09b15c'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c2f778aab88b1700000000000000000000000000000000000000000000000000db5667c00f9c7b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 1 is 0xfcaec29e, whose vaults add up to 0.1166 ETH
  for:
  - whose
  - notes
- id: operator-1-book
  call: '0xfe7f432aeb34162d1e0e2452d36e7793b5224c8e'
  data: '0x10f01eba000000000000000000000000fcaec29e70d57d769e35f62c3b1563470d1766b0'
  at: 6277869
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xfcaec29e is player 1 from the block that created the player book
  for:
  - whose
  - notes
- id: operator-2
  call: '0x19a21c1715494413a5052924234c58d24b09b15c'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000de2efb3b47617800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 2 is 0xe45cf1ee, whose vaults add up to 0.0625 ETH
  for:
  - whose
  - notes
- id: operator-2-book
  call: '0xfe7f432aeb34162d1e0e2452d36e7793b5224c8e'
  data: '0x10f01eba000000000000000000000000e45cf1ee4904a6899714188c42fa7005570df3ed'
  at: 6277869
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 0xe45cf1ee is player 2 from the block that created the player book
  for:
  - whose
  - notes
---


## What happens

Fomo4d is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0x19a21c1715494413a5052924234c58d24b09b15c#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xfcaec29e70d57d769e35f62c3b1563470d1766b0) succeeds with 0.1166 ETH in its vault; the same call reverts once that account has code.
- [Player 10](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.0000802 ETH in its vaults.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. The other ETH sends pay the PlayerBook and the game's fee addresses, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 1 (no code, 2 transactions) it succeeds; with a state override that gives player 1 one byte of code it reverts with the same reason. getPlayerVaults(1) gives 0.1166 ETH; player 10 holds an EIP-7702 delegation, has 0.0000802 ETH in its vaults, and withdraw reverts today. The contract holds 0.5417 ETH.
- Whose: the operator's own accounts, registered as the player book was created: player 1 (0xfcaec29e, 0.1166 ETH), player 2 (0xe45cf1ee, 0.0625 ETH). Together 0.1792 ETH, 33.1% of the 0.5417 ETH held, so mixed. All 13 player ids were read.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size, player-id and balance checks added; unchecked scan count dropped and helper-contract wording replaced.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 12 players owed 0.53457683 ETH; 1 refused today (0.00008024 ETH): 0xb327d112a560f832765a12c72451de40af3c2be2 (0.00008024 ETH, delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b); 1 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
