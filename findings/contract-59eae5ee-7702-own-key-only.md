---
id: contract-59eae5ee-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x59eae5ee9f92685a595ecf92e4c0587305be1529"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: delegation
  target: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  says: 'the account''s code is an EIP-7702 delegation to BatchCallAndSponsor'
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: 166
  says: 'the account''s transaction nonce is 166: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: own
  bytecode: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102e8576040517f08c379a0'
  says: ADDRESS is compared (EQ) with a value on the stack; otherwise the call reverts with an error string
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  bytecode: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  has: '5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461010a57'
  says: ADDRESS is compared (EQ) with CALLER, and the code jumps on only when they match
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '7862980028900'
  says: the account holds 0.000007863 WETH
  for:
  - evidence-3
- id: bal-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '1'
  says: the account holds 0.000000000000000001 stETH
  for:
  - evidence-3
- id: bal-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '962617429564008765'
  says: the account holds 0.9626 USDe
  for:
  - evidence-3
- id: bal-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '156575018258983900'
  says: the account holds 0.1566 UNI
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate's bytecode compares ADDRESS with the recovery and with CALLER, as in the BatchCallAndSponsor design; the WETH, stETH, USDe and UNI balances match the block"
  claims: "f08deaa57fe345272288cde7dfd02658b985fcdc46f204d9f499afc259bde446"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00?tab=contract) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://eth.blockscout.com/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00?tab=contract) runs an unsigned batch only on the account's own call.
- The [account](https://etherscan.io/address/0x59eae5ee9f92685a595ecf92e4c0587305be1529) delegates to this logic, has nonce 166, holds no ETH and holds 0.000007863 WETH, 0.000000000000000001 stETH, 0.9626 USDe and 0.1566 UNI.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00 (verified on Sourcify/Blockscout/Routescan, not on Etherscan, one flattened file). execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this). execute(calls) (0x3f707e6b) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00)
- the delegate 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x59eae5ee9f92685a595ecf92e4c0587305be1529: not verified
- Sourcify/Blockscout/Routescan for 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 4 priced tokens = $2
- Source read (BatchCallAndSponsor.sol on Blockscout, EIP7702Batch.sol on Routescan): the signed path compares the recovered address with address(this); the unsigned path requires msg.sender == address(this); the only storage is the nonce. The bytecode checks do not depend on which site answers.
- Ruled out: another key, owner or module: no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the delegate's source is verified on Blockscout/Routescan (EIP7702Batch.sol on Routescan, BatchCallAndSponsor.sol on Blockscout), not on Etherscan; the source checks now read the bytecode, so the check does not depend on which site answers; balance checks now name the priced tokens it holds.
