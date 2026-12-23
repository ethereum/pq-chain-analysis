---
id: contract-ab83d96d-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xab83d96de35bad6f234178fbb6507203488e9626"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab83d96de35bad6f234178fbb6507203488e9626#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 728790
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EXTCODESIZE gate at 0x1627 on withdraw; player 153 (22.83 ETH) withdraws without code and reverts with Safe code or a 7702 designator; contract holds 466.116 ETH"
  claims: "ee4801efa8077b831e06df4347fe96b68bf02d61855974329dea78d51acfeee8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "58f6977dc8a5f126836ee32d89788403c2d5e6b6fdd2cf7a45e8606ff0f43150"
related: []
checks:
- id: name
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "name()(string)"
  is: "Gold Apple"
  says: "the contract answers the name Gold Apple"
  for:
  - notes
- id: gate-reason
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "5b33600032821461162457600080fd5b50803b801561166b57"
  says: "the withdraw path requires the caller to be the transaction origin, reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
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
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: "0x"
  says: "withdraw called from player 153, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: 139
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: 153
  says: "the address is player 153 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 153
  is:
  - 1188174533583414253
  - 0
  - 0
  - 1652024869149851
  - 165698816120715710
  - 21479404929826059066
  - 0
  says: "player 153 has 22.83 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  override:
    "0x912e07d3454869b2b52e554f1d0ec9012daa5606":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  override:
    "0x912e07d3454869b2b52e554f1d0ec9012daa5606":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  override:
    "0x912e07d3454869b2b52e554f1d0ec9012daa5606":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: contract-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xab83d96de35bad6f234178fbb6507203488e9626"
  is: "466116182044031566405"
  says: "the contract holds 466.116 ETH"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b610200606051116100dd577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260006102605260006102805260006102a05260006102c05260e0610200602461010073ab83d96de35bad6f234178fbb6507203488e96265afa156100d7576102005161022051016102405101610260510161028051016102a051016102c051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000012700000000000000000000000000000000000000000000001dc0d4ceab21c39081'
  says: 'a loop over all 512 player ids: 295 have vaults, 548.8505 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0xab83d96de35bad6f234178fbb6507203488e9626'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064c49c021ea24527d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 1 is 0xe074769b, whose vaults add up to 116.1776 ETH
  for:
  - whose
  - notes
- id: operator-1-code
  bytecode: '0xab83d96de35bad6f234178fbb6507203488e9626'
  has: e074769b1f54e7382d4c8d28fcf09c90e40a55c8
  says: the game's running code names 0xe074769b
  for:
  - whose
  - notes
---

## What happens

Gold Apple is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xab83d96de35bad6f234178fbb6507203488e9626#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 153](https://etherscan.io/address/0x912e07d3454869b2b52e554f1d0ec9012daa5606), owed 22.83 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the gate bytes are 5b33600032821461162457600080fd5b50803b801561166b57; EXTCODESIZE at offset 0x1627). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 153 (0x912e07d3454869b2b52e554f1d0ec9012daa5606), which has no code and has sent 139 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(153) gives 22.83 ETH across its vaults; the contract holds 466.116 ETH.
- Whose: the operator's own accounts, named in the game's code: player 1 (0xe074769b, 116.1776 ETH). Together 116.1776 ETH, 21.2% of the 548.8505 ETH that all vaults claim (more than the 466.1162 held), so mixed. All 512 player ids were read.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; backed the contract's balance with a check and dropped the unchecked count of players with a vault balance; named the gate's disassembly offset.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 295 players owed 548.85053612 ETH; 3 refused today (0.52179368 ETH): 0xb327d112a560f832765a12c72451de40af3c2be2 (0.51768647 ETH, delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b), 0xb74d5f0a81ce99ac1857133e489bc2b4954935ff (0.00192221 ETH, delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b), 0xfce240fe5b1667773731c899729498287ad199b4 (0.00218500 ETH, delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b); 3 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
