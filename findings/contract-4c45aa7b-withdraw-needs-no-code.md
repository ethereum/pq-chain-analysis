---
id: contract-4c45aa7b-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their ETH"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-21
block: 26679000
contract:
  address: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their ETH before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "333b15"
  says: "the runtime code reads the code size of the caller (CALLER, EXTCODESIZE, ISZERO) in six places"
  for:
  - action
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "4e6f20636f6e74726163742063616c6c7320616c6c6f776564"
  says: "the runtime code carries the revert reason No contract calls allowed"
  for:
  - what
  - evidence-1
- id: eth-withdraw-selector
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "63973cbcd8"
  says: "the dispatcher pushes the selector 0x973cbcd8 of an ETH withdraw function"
  for:
  - what
  - evidence-1
- id: second-withdraw-selector
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "634199c94e"
  says: "the dispatcher pushes the selector 0x4199c94e of the second withdraw function"
  for:
  - what
  - evidence-1
- id: token-withdraw-selector
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "63039c0f51"
  says: "the dispatcher pushes the selector 0x039c0f51 of the token withdraw function"
  for:
  - what
  - evidence-1
- id: sweep-address
  bytecode: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  has: "73e1e7913e08cd1b7dea896fff676f83dbb773b8fd"
  says: "the code holds the fixed address 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd that only its sweep can pay"
  for:
  - notes
- id: withdraw-with-code
  call: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  data: "0x973cbcd8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the ETH withdraw called from an address with code reverts at the code-size check"
  for:
  - action
  - what
  - evidence-2
  - justification
- id: second-with-code
  call: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  data: "0x4199c94e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the second withdraw called from an address with code reverts at the same check"
  for:
  - what
  - evidence-2
- id: token-withdraw-with-code
  call: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  data: "0x039c0f510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the token withdraw called from an address with code reverts at the same check"
  for:
  - what
  - evidence-2
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous checks has code"
  for:
  - evidence-2
- id: withdraw-without-code
  call: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  data: "0x973cbcd8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "It is not valid rapid Cline! "
  says: "the same withdraw from a codeless account passes the code-size check and stops at the signature"
  for:
  - action
  - what
  - evidence-2
  - justification
- id: second-without-code
  call: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  data: "0x4199c94e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "invalid length"
  says: "the second withdraw from a codeless account passes the code-size check and stops at the signature length"
  for:
  - what
  - evidence-2
- id: caller-code
  code: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: caller-nonce
  nonce: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: 371
  says: "the calling account's key has sent transactions"
  for:
  - notes
- id: player-balance
  storage: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  slot: "0x2e459b2d0a9b1d9087c4fbf310dc015c75fa15e74f7a171ead92d5482390328d"
  is: "0x1ff973cafa8000"
  says: "player 0x7230cdf9c76976e88271a5ba41961240c0c157aa has 0.009 ETH recorded"
  for:
  - evidence-3
  - notes
- id: other-player-balance
  storage: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  slot: "0x2bb2f55940a9d74388fd48491d83c34f3df546e74811feab1f835914528514d6"
  is: "0x38d7ea4c68000"
  says: "player 0xaf3f8cf98d118eca07fe35621684d042875f8f52 has 0.001 ETH recorded"
  for:
  - evidence-3
  - notes
- id: deposit-tx
  tx: "0x3f5e01de94ffbe6c5e73fc339fc7197bb52768df18bb26498fc81847e7e0ac11"
  to: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  ok: true
  says: "a player's 0.01 ETH deposit succeeded while the contract ran"
  for:
  - evidence-2
  - notes
- id: withdraw-tx
  tx: "0x402a9238eb97462f29bf4e30987554cbe45e9dfc0476ddb01c451a08cb839687"
  to: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  ok: true
  says: "a player's withdraw succeeded from an account without code"
  for:
  - evidence-2
  - notes
- id: token-withdraw-tx
  tx: "0x24b56d7f2c8de30b75062f514429846782fcddb0f020ad9b2f35896ff7ad1ab4"
  to: "0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b"
  ok: true
  says: "a player's token withdraw paid 2.97 USDC to the account without code"
  for:
  - notes
sources:
- who: "skylenet:T-01a2992d-10f9-748f-a181-b290ce5f0c01, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. All three withdraw functions start with a caller code-size check ('No contract calls allowed'), and the only other value path pays a fixed sweep address, so no path pays a player with code; the 0.01 ETH held equals the two depositors' recorded balances (users). PQ-26, funds-locked, INFORMATIONAL; no correction."
  claims: "6a3542ef7cb1d93a27ab3aaa47c39ba94619a15d2a6c518e3e3a7c00694a525d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. All three withdraw functions start with a caller code-size check ('No contract calls allowed'), and the only other value path pays a fixed sweep address, so no path pays a player with code; the 0.01 ETH held equals the two depositors' recorded balances (users). PQ-26, funds-locked, INFORMATIONAL. No correction beyond naming the action's checks (the code-size gate and the withdraw refusal from code)."
  claims: "0c59c72fe8a08a698bc2eb861039870cd40d70b4c1fb29e6652f7cdc628cdd24"
related: []
---

## What happens

This contract keeps each player's ETH deposit and pays it back in its withdraw functions, which require the player's signature and refuse a caller that has code. A player whose account moves to code cannot withdraw, and the fixed sweep address cannot pay it either. The code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b#code) reads the caller's code size and reverts with "No contract calls allowed" in the deposit and the three withdraw functions.
- Called from a contract, the [withdraws](https://etherscan.io/address/0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b#code) revert with "No contract calls allowed"; from a codeless account they pass the gate and stop at the signature.
- The [contract](https://etherscan.io/address/0x4c45aa7b3f444d98bf4c870578d92ee1910c4d3b#code) holds 0.01 ETH, recorded as 0.009 ETH and 0.001 ETH for two depositors.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation and its runtime bytecode. The dispatcher has a deposit 0x336d477f and three payouts: an ETH withdraw 0x973cbcd8(uint256,uint128,address,bytes), a second withdraw 0x4199c94e(uint256,address,bytes) and a token withdraw 0x039c0f51(uint256,address,address,bytes). Each starts with CALLER EXTCODESIZE ISZERO and jumps to the revert reason "No contract calls allowed" when the caller has code. Each then calls a shared checker 0x17c0, which hashes the request with 0x0e05, wraps it as an Ethereum signed message, recovers the signer with ecrecover (0x1496) and requires it to equal the caller, reverting "It is not valid rapid Cline! " otherwise. The deposit 0x336d477f adds msg.value to mapping[caller][0xdead] in slot 0x0c; the ETH withdraw 0x973cbcd8 pays that recorded balance to the caller, and 0x4199c94e pays the recorded token balance minus a fee from slot 1 (100 = 1%) to the caller and the fee to slot 4 (0xccbc1cb2cebab2d6956d8355f90a0d1e395b96e9). The only other value movement is 0x51ceceb9, which requires msg.sender == 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd and sends the contract's ETH and tokens to that address, so no path pays a coded player. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Header facts: this address alone, at block 26,679,000; not verified, not a proxy, no upgrade selector; value $15 = 0.01 ETH; owner() and admin() give no answer.
- At block 26,679,000: mapping[0x7230cdf9c76976e88271a5ba41961240c0c157aa][0xdead] in slot 0x0c is 0.009 ETH and mapping[0xaf3f8cf98d118eca07fe35621684d042875f8f52][0xdead] is 0.001 ETH; together they equal the contract's 0.01 ETH.
- 0x973cbcd8 from WETH reverts "No contract calls allowed"; from 0x8cc22505687941aec66019c4f0d5d304482dd74b (no code, 371 transactions) with a dummy signature it reverts "It is not valid rapid Cline! ". 0x4199c94e and 0x039c0f51 behave the same, stopping at "invalid length" for an empty signature.
- The deposit tx 0x3f5e01de…0ac11 and the withdraws 0x402a9238…9687 and 0x24b56d7f…1ab4 succeeded while the callers had no code.

### History

- 2026-12-21: filed from #4208's ranking of #3514's inactive matches (PQ-26), read at block 26,679,000.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; at 26,699,774, the number refused is not established.
