---
id: contract-f4ae64c5-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf4ae64c5c4fb632d0e0d77097b957941c399d26e"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x775c8d470cc8d4530b8f233322480649f4fab758#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1265
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: delegation
  target: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: 336
  says: 'the account''s transaction nonce is 336: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '874787271958643257'
  says: the account holds 0.875 ETH
  for:
  - evidence-3
- id: name
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  lines:
  - 59
  - 60
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  line: 72
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '11563046'
  says: the account holds 11.563046 USDC
  for:
  - evidence-3
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '42714882000095'
  says: the account holds 0.0000427 WETH
  for:
  - evidence-3
- id: bal-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '202103480342710956'
  says: the account holds 0.2021 DAI
  for:
  - evidence-3
- id: bal-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '39798828170132511'
  says: the account holds 0.0398 LINK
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
  note: "tools/verify_card.py, another model, from --prepare: the verified delegate requires the recovered signer to equal address(this) (lines 59-60) and msg.sender == address(this) (line 72); the ETH and four token balances match the block"
  claims: "edb757a429811e9a5f69ec34c5d40eac01e77cff583e71d2c5d2e88b7de84f94"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x775c8d470cc8d4530b8f233322480649f4fab758?tab=contract) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://eth.blockscout.com/address/0x775c8d470cc8d4530b8f233322480649f4fab758?tab=contract) runs an unsigned batch only on the account's own call, and stores no other key, owner or module.
- The [account](https://etherscan.io/address/0xf4ae64c5c4fb632d0e0d77097b957941c399d26e) delegates to this logic, has nonce 336 and holds 0.875 ETH, 11.563046 USDC, 0.0000427 WETH, 0.2021 DAI and 0.0398 LINK.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x775c8d470cc8d4530b8f233322480649f4fab758 (verified on Sourcify/Blockscout/Routescan, not on Etherscan). execute(calls, signature) (selector 0x6171d1c9, lines 48-63) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) (0x3f707e6b, lines 71-74) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x775c8d470cc8d4530b8f233322480649f4fab758)
- the delegate 0x775c8d470cc8d4530b8f233322480649f4fab758 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf4ae64c5c4fb632d0e0d77097b957941c399d26e: not verified
- Sourcify/Blockscout/Routescan for 0x775c8d470cc8d4530b8f233322480649f4fab758: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.87 ETH + 4 priced tokens = $1,265
- Source read (eip7702/src/BatchCallAndSponsor.sol): every signed path compares the recovered address with address(this) (lines 59-60); the unsigned path requires msg.sender == address(this) (line 72); the only storage is the nonce.
- Ruled out: another key, owner or module: the contract has no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18; the source read is the one verified on Blockscout/Routescan.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the Evidence now links the delegate's verified source on Blockscout; balance checks now name the priced tokens it holds.
