---
id: contract-76d2e2dd-withdraw-needs-no-code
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
  address: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  name: "RedGreenLight"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3365
  whose: mixed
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
  note: "tools/verify_card.py, another model, from --prepare: EXTCODESIZE gate at 0x231 on withdraw; player 7 (0.640 ETH) withdraws without code and reverts with Safe code or a 7702 designator; contract holds 2.152 ETH"
  claims: "14929043d4a9d57cee81f90d8d36938176c9773de1c538a9ca7342752c4aa302"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "640f28f792e72682ea61a4228f647bc0edfa0f0b68746c4964bb69b4070eec3c"
related: []
checks:
- id: name
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  fn: "name()(string)"
  is: "RedGreenLight"
  says: "the contract answers the name RedGreenLight"
  for:
  - name
  - notes
- id: gate-reason
  bytecode: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  has: "5b33600032821461022e57600080fd5b50803b801561027557"
  says: "the withdraw path requires the caller to be the transaction origin, reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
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
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  data: "0x3ccfd60b"
  from: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  is: "0x"
  says: "withdraw called from player 7, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  is: 22
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 0
  - 0
  - 0
  - 0
  - 640243391071511640
  - 0
  says: "player 7 has 0.640 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  data: "0x3ccfd60b"
  from: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  override:
    "0xfe3446b96285b0a1dab5133d1476df00caef5e22":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  data: "0x3ccfd60b"
  from: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  override:
    "0xfe3446b96285b0a1dab5133d1476df00caef5e22":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  data: "0x3ccfd60b"
  from: "0xfe3446b96285b0a1dab5133d1476df00caef5e22"
  override:
    "0xfe3446b96285b0a1dab5133d1476df00caef5e22":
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
  - "0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e"
  is: "2152192672427824173"
  says: "the contract holds 2.152 ETH"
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
      code: '0x60016060526000608052600060a0525b600a606051116100dc577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260006102605260006102805260006102a05260006102c05260e061020060246101007376d2e2dde91e9ae3a5c2f51c03437827c8faf43e5afa156100d6576102005161022051016102405101610260510161028051016102a051016102c051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000001cd23fb4bf1f711c'
  says: 'a loop over all 10 player ids: 10 have vaults, 2.0768 ETH in all'
  for:
  - whose
  - notes
- id: operator-2
  call: '0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000bef0ec5a79d9c7d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: player 2 is 0x6bcf7503, whose vaults add up to 0.8599 ETH
  for:
  - whose
  - notes
- id: operator-2-book
  call: '0xb0b756f75e29ca70bb71e8b874051c461ec41a2f'
  data: '0x10f01eba0000000000000000000000006bcf75035c0d48b3dfb6a9d1f291ec0b692032b3'
  at: 6548506
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 0x6bcf7503 is player 2 from the block that created the player book
  for:
  - whose
  - notes
---

## What happens

RedGreenLight is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0x76d2e2dde91e9ae3a5c2f51c03437827c8faf43e#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0xfe3446b96285b0a1dab5133d1476df00caef5e22), owed 0.640 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the gate bytes are 5b33600032821461022e57600080fd5b50803b801561027557; EXTCODESIZE at offset 0x231). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0xfe3446b96285b0a1dab5133d1476df00caef5e22), which has no code and has sent 22 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(7) gives 0.640 ETH; the contract holds 2.152 ETH.
- Whose: the operator's own accounts, registered as the player book was created: player 2 (0x6bcf7503, 0.8599 ETH). Together 0.8599 ETH, 40.0% of the 2.1522 ETH held, so mixed. All 10 player ids were read.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; backed the contract's balance with a check and dropped the unchecked count of players with a vault balance; named the gate's disassembly offset.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 10 players owed 2.07679242 ETH; 1 refused today (0.00593033 ETH): 0xb3983acd99eeb23bcf357e1b408f4b3aa183f41c (0.00593033 ETH, delegation to 0x36c4cfecf1a9160fc9957df367f14928645cd113); 1 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
