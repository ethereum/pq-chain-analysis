---
id: contract-2711847f-withdraw-needs-no-code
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
  address: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  name: "MegaFomo"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2711847ffe2a0dd128197c3a6fe193fad1995ef3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 26085
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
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
  note: "tools/verify_card.py, another model, from --prepare: EXTCODESIZE gate at 0x1097 on withdraw; player 33 (3.698 ETH) withdraws without code and reverts with Safe code or a 7702 designator; other sends pay the game's book"
  claims: "32fb9735951844470c9bfe80d60ab88bc7590a8be6ef6b7e633a48205bf89844"
related: []
checks:
- id: name
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  fn: "name()(string)"
  is: "MegaFomo"
  says: "the contract answers the name MegaFomo"
  for:
  - name
  - notes
- id: gate-reason
  bytecode: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  has: "5b50803b80156110db57"
  says: "the withdraw path reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: origin-check
  bytecode: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  has: "336000328214611094576040805160e560020a"
  says: "the withdraw path also requires the caller to be the transaction origin"
  for:
  - notes
- id: caller-with-code
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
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
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  data: "0x3ccfd60b"
  from: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  is: "0x"
  says: "withdraw called from player 33, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  is: 10
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  is: 33
  says: "the address is player 33 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 33
  is:
  - 0
  - 3698007321552394930
  - 0
  says: "player 33 has 3.698 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  data: "0x3ccfd60b"
  from: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  override:
    "0xce6435997bdecea3cad529bb953a3a130665d6ad":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  data: "0x3ccfd60b"
  from: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  override:
    "0xce6435997bdecea3cad529bb953a3a130665d6ad":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  data: "0x3ccfd60b"
  from: "0xce6435997bdecea3cad529bb953a3a130665d6ad"
  override:
    "0xce6435997bdecea3cad529bb953a3a130665d6ad":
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
  - "0x2711847ffe2a0dd128197c3a6fe193fad1995ef3"
  is: "16683384950242500718"
  says: "the contract holds 16.683 ETH"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
---

## What happens

MegaFomo is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0x2711847ffe2a0dd128197c3a6fe193fad1995ef3#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 33](https://etherscan.io/address/0xce6435997bdecea3cad529bb953a3a130665d6ad), owed 3.698 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the code-size test bytes are 5b50803b80156110db57; EXTCODESIZE at offset 0x1097). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 33 (0xce6435997bdecea3cad529bb953a3a130665d6ad), which has no code and has sent 10 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(33) gives 3.698 ETH; the contract holds 16.683 ETH.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; backed the contract's balance with a check and dropped the unchecked count of players with a vault balance; named the gate's disassembly offset.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 127 players owed 28.16756341 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
