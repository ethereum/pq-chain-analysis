---
id: contract-68a4a628-withdraw-needs-no-code
format: 2
title: "Depositors who move their account to code cannot withdraw their ETH"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a depositor moves its account to code; then every withdraw refuses it."
category: migration-notice
pattern: PQ-26
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x68a4a62855c064ac5b814b61df24589f311631d5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell depositors to withdraw their ETH before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  has: "333b15"
  says: "the runtime code reads the code size of the caller (CALLER, EXTCODESIZE, ISZERO)"
  for:
  - what
  - action
  - evidence-1
- id: gate-reason
  bytecode: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  has: "4e6f20636f6e74726163742063616c6c7320616c6c6f776564"
  says: "the runtime code carries the revert reason No contract calls allowed"
  for:
  - what
  - evidence-1
- id: eth-withdraw-with-code
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x973cbcd8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the ETH withdraw 0x973cbcd8 called from an address with code reverts at the code-size check"
  for:
  - what
  - action
  - justification
  - evidence-2
- id: second-withdraw-with-code
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x7be8f3c7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the second withdraw 0x7be8f3c7 called from an address with code reverts at the same check"
  for:
  - what
  - evidence-2
- id: token-withdraw-with-code
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x0d04cf310000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "No contract calls allowed"
  says: "the withdraw 0x0d04cf31 that names a token, called from an address with code, reverts at the same check"
  for:
  - what
  - evidence-2
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous checks has code"
  for:
  - evidence-2
- id: eth-withdraw-without-code
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x973cbcd8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "It is not valid rapid Cline! "
  says: "the same ETH withdraw from a codeless account passes the code-size check and stops at the signature"
  for:
  - what
  - justification
  - evidence-2
- id: second-withdraw-without-code
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x7be8f3c7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "It is not valid rapid Cline! "
  says: "the second withdraw from a codeless account passes the code-size check and stops at the signature"
  for:
  - what
  - evidence-2
- id: caller-code
  code: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: sweep-address
  bytecode: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  has: "73110b50dd796a66131cea7973d4ffd68cd681889e"
  says: "the code holds the fixed address 0x110b50dd796a66131cea7973d4ffd68cd681889e that its sweep pays"
  for:
  - what
  - notes
- id: sweep-gate
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts: true
  says: "the sweep 0x51ceceb9 refuses another caller"
  for:
  - notes
- id: sweep-fixed-caller
  call: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  data: "0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x110b50dd796a66131cea7973d4ffd68cd681889e"
  is: "0x"
  says: "the same sweep passes when the fixed address sends it"
  for:
  - what
  - notes
- id: depositor-a7d5
  storage: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  slot: "0x8cc61b7bba5df490820fc6ba24f8d4841af241ce87786bb9579ce1683b5ecf90"
  is: "0x00000000000000000000000000000000000000000000000000005af3107a4000"
  says: "depositor 0xa7d5fc25ef8836f879b0d09ab3917005c885611f has 0.0001 ETH recorded"
  for:
  - evidence-3
  - notes
- id: depositor-7230
  storage: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  slot: "0x2b11a6287f0b6b6bf268d5bbafc5d64c0dd604012782f1318f103d6f9fc22184"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a51010"
  says: "depositor 0x7230cdf9c76976e88271a5ba41961240c0c157aa has 0.000001 ETH recorded"
  for:
  - evidence-3
  - notes
- id: depositor-a13f
  storage: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  slot: "0xba5c077dd27ac26c7ddfbf6f032aaa51bd6a5b5d9ac83a24284cbcb80ba61634"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a50fff"
  says: "depositor 0xa13f835c0d434b70a47c6ab818a11d30ca7471c8 has 0.000001 ETH recorded"
  for:
  - evidence-3
  - notes
- id: depositor-22e9
  storage: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  slot: "0x8799e1904bce2c8fc234da5a66c877d2e7a98d11b6fa4eeea26ccc411811d85e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "depositor 0x22e970c8fffd9303ceaf054ecf9b427112220161 has 1 wei recorded"
  for:
  - notes
- id: deposit-tx
  tx: "0x2b1dbe9a22eed31e5b133d1f99ae5d9f60864df29744e30d8f806b0e7deca2ae"
  to: "0x68a4a62855c064ac5b814b61df24589f311631d5"
  ok: true
  says: "a 0.001 ETH deposit succeeded"
  for:
  - evidence-3
  - notes
- id: real-passes
  call: '0x68a4a62855c064ac5b814b61df24589f311631d5'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000116886276640020000000000000000000000000000000000000000000013d24add709031a114c6000000000000000000000000a13f835c0d434b70a47c6ab818a11d30ca7471c8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418259763d6bfa99396120fb04cbd74b8769e7608c504590c1aa9879bae74f136722619904635eb57c49caab5b36d6f1bc0916641624e961d01f2e5bfc8bb257311c00000000000000000000000000000000000000000000000000000000000000'
  at: 21902352
  from: '0xa13f835c0d434b70a47c6ab818a11d30ca7471c8'
  is: 0x
  says: a real withdraw passes one block before it was sent
  for:
  - what
  - evidence-2
  - notes
- id: real-with-code
  call: '0x68a4a62855c064ac5b814b61df24589f311631d5'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000116886276640020000000000000000000000000000000000000000000013d24add709031a114c6000000000000000000000000a13f835c0d434b70a47c6ab818a11d30ca7471c8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418259763d6bfa99396120fb04cbd74b8769e7608c504590c1aa9879bae74f136722619904635eb57c49caab5b36d6f1bc0916641624e961d01f2e5bfc8bb257311c00000000000000000000000000000000000000000000000000000000000000'
  at: 21902352
  from: '0xa13f835c0d434b70a47c6ab818a11d30ca7471c8'
  override:
    '0xa13f835c0d434b70a47c6ab818a11d30ca7471c8':
      code: '0x00'
  reverts_with: No contract calls allowed
  says: the same withdraw is refused once its sender's account has code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real withdraw passes and is refused once its sender has code; every payout to a depositor has that gate, the only other payout goes to one fixed address, and the code cannot change."
  claims: "af502390f7f407869efbf0a57aa5c6ace547de911cc266589f28820c57a76c5e"
related: []
---

## What happens

This contract keeps each depositor's ETH and pays it back only through withdraw functions that require the depositor's signature and refuse a caller that has code. A depositor whose account moves to code cannot withdraw, and the only other payout goes to one fixed address. The code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x68a4a62855c064ac5b814b61df24589f311631d5#code) reads the caller's code size and reverts with "No contract calls allowed".
- A [real withdraw](https://etherscan.io/tx/0xcbbbe139161e90c382147f9bc190998571e3a7069f3fa0d28aa6ab7cdc870e49) passes one block earlier; the same call reverts with "No contract calls allowed" once its sender's account has code.
- The [contract](https://etherscan.io/address/0x68a4a62855c064ac5b814b61df24589f311631d5#code) records 0.0001 ETH and smaller amounts for its depositors after deposits such as [this one](https://etherscan.io/tx/0x2b1dbe9a22eed31e5b133d1f99ae5d9f60864df29744e30d8f806b0e7deca2ae).

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation and its runtime bytecode. The deposit 0x336d477f(address,bytes) adds msg.value to mapping[caller][0xdead] in slot 14. The payouts 0x973cbcd8, 0x7be8f3c7, 0x6f1076a9, 0x0d04cf31, 0x0b8ddc28 and the batch form 0x1c9fea0c start with CALLER EXTCODESIZE ISZERO and revert "No contract calls allowed" for a caller with code; each then recovers a signature over the request and requires it to equal the caller ("It is not valid rapid Cline! ") before it pays the caller. The only other value movement is 0x51ceceb9, which requires msg.sender == 0x110b50dd796a66131cea7973d4ffd68cd681889e and sends the contract's ETH and a named token to that address. OWNER and ORACLE (both 0x6deb265a76e16676ea71e3805245bb29fad9f002) can set a fee and oracle entries; neither pays a depositor. The signature itself is the depositor's own and the depositor sends the call, so the amended EIP-8151 vouch would cover it; the code-size gate is what locks.

### Checks

- eth_getCode at block 26,680,000: 21,766 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x68a4a62855c064ac5b814b61df24589f311631d5: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $0
- At block 26,680,000 the contract holds 102,000,000,000,016 wei, which equals the recorded balances of the five accounts that sent its 29 transactions (logs of blocks 21,894,823 to 21,902,360): 0xa7d5fc25 0.0001 ETH, 0x7230cdf9 and 0xa13f835c 0.000001 ETH each, 0x22e970c8 1 wei, 0xa246295b none.
- 0x973cbcd8, 0x7be8f3c7, 0x6f1076a9, 0x0d04cf31, 0x0b8ddc28 and 0x1c9fea0c from WETH revert "No contract calls allowed"; from 0x8cc22505 (no code) with a zero signature they revert "It is not valid rapid Cline! ".
- The deposit tx 0x2b1dbe9a recorded 0.001 ETH in mapping[0x22e970c8][0xdead] (slot 14), read by tracing it at the block before.
- 0x51ceceb9 from 0x8cc22505 reverts. Ruled out: an upgrade, an owner payout to depositors, an ERC-1271 path.
- The five kinds of withdraw used so far (one transaction of each) all pass one block earlier and all revert at the gate once the sender has code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4709 (census rows whose sampled call recovered its sender's own key): the recovered key is the caller's own, which the amended EIP-8151 covers, but every payout also refuses a caller with code; filed as the same issue as 0x4c45aa7b.
- 2026-12-23: #4819: confirmed by another agent; a real withdraw run with and without code at its sender.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; at 26,699,774, the number refused is not established.
