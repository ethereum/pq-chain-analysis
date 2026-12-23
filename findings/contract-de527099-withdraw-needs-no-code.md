---
id: contract-de527099-withdraw-needs-no-code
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
  address: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde527099f9ecf94a67bc94c676694453f6bda781#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 22096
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
  note: "tools/verify_card.py, another model, from --prepare: EXTCODESIZE gate at 0x1735 on withdraw; player 52 (1.231 ETH) withdraws without code and reverts with Safe code or a 7702 designator; contract holds 14.132 ETH"
  claims: "1b075d324f27b7d3329707c6fec84694da952d0cd65edd772fa387e0714d30df"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "7100b2f6c44d4cad3fb2f5f00d70939dca98d0f62245f500d3ccf80c2b7574c2"
related: []
checks:
- id: name
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "name()(string)"
  is: "Green World"
  says: "the contract answers the name Green World"
  for:
  - notes
- id: gate-reason
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "5b33600032821461173257600080fd5b50803b801561177957"
  says: "the withdraw path requires the caller to be the transaction origin, reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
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
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: "0x"
  says: "withdraw called from player 52, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: 1
  says: "the player's key has sent a transaction"
  for:
  - notes
- id: player-id
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: 52
  says: "the address is player 52 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256)"
  args:
  - 52
  is:
  - 0
  - 1231161115222591766
  - 0
  - 0
  says: "player 52 has 1.231 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  override:
    "0x9745e983360c503f0de958c352187aa3fdd28c31":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  override:
    "0x9745e983360c503f0de958c352187aa3fdd28c31":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  override:
    "0x9745e983360c503f0de958c352187aa3fdd28c31":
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
  - "0xde527099f9ecf94a67bc94c676694453f6bda781"
  is: "14132357089345812290"
  says: "the contract holds 14.132 ETH"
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
      code: '0x60016060526000608052600060a0525b60a4606051116100bb577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526000610260526080610200602461010073de527099f9ecf94a67bc94c676694453f6bda7815afa156100b557610200516102205101610240510161026051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000004d000000000000000000000000000000000000000000000000c21a3cb8fcef41d7'
  says: 'a loop over all 164 player ids: 77 have vaults, 13.9866 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0xde527099f9ecf94a67bc94c676694453f6bda781'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000059b5b914bd2d00380000000000000000000000000000000000000000000000000000000000000000'
  says: player 1 is 0xe4b3a6f1, whose vaults add up to 6.4643 ETH
  for:
  - whose
  - notes
- id: operator-1-book
  call: '0x1b7fc3c951e24f5894c733373c52b7abdb9c4613'
  data: '0x10f01eba000000000000000000000000e4b3a6f1556aec6de2a7c8accdfb288d2bfb3371'
  at: 6204056
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xe4b3a6f1 is player 1 from the block that created the player book
  for:
  - whose
  - notes
---

## What happens

Green World is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0xde527099f9ecf94a67bc94c676694453f6bda781#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 52](https://etherscan.io/address/0x9745e983360c503f0de958c352187aa3fdd28c31), owed 1.231 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the gate bytes are 5b33600032821461173257600080fd5b50803b801561177957; EXTCODESIZE at offset 0x1735). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 52 (0x9745e983360c503f0de958c352187aa3fdd28c31), which has no code and has sent 1 transaction, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(52) gives 1.231 ETH; the contract holds 14.132 ETH.
- Whose: the operator's own accounts, registered as the player book was created: player 1 (0xe4b3a6f1, 6.4643 ETH). Together 6.4643 ETH, 45.7% of the 14.1324 ETH held, so mixed. All 164 player ids were read.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; backed the contract's balance with a check and dropped the unchecked count of players with a vault balance; named the gate's disassembly offset.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 77 players owed 13.98655836 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
