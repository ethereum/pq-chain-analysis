---
id: contract-fac28350-7702-own-key-only
format: 2
title: 'App account''s funds lock if it takes its logic as real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xfac28350a0d8189e5c776d6e06a83235e4ed47b8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfac28350a0d8189e5c776d6e06a83235e4ed47b8#code
  proxy_of:
  copies: 2
  family: '0xf368da5291d4ccf5a7e509a406acfa8fa4e5d1929344e8d3edc9a662fcfbb81d'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0xfac28350a0d8189e5c776d6e06a83235e4ed47b8'
  is: delegation
  target: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0xe646b9df'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xfac28350a0d8189e5c776d6e06a83235e4ed47b8'
  is: 9
  says: 'the account''s transaction nonce is 9: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfac28350a0d8189e5c776d6e06a83235e4ed47b8'
  is: '1375941949145694'
  says: the account holds 0.00138 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 6001600160a01b03821630145b15610ab85750630b135d3f60e11b
  says: 'the recovered address must equal ADDRESS for the code to reach the ERC-1271 magic value 0x1626ba7e'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-op
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 6001600160a01b03821630145b610bcc576001610bce565b5f5b60
  says: 'a second site: the masked recovered address equal to ADDRESS gives 0, any other gives 1 (the ERC-4337 validation result)'
  for:
  - evidence-1
  - what
- id: erc1271
  selector: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  fn: 'isValidSignature(bytes32,bytes)'
  says: the logic has an ERC-1271 isValidSignature
  for:
  - evidence-1
- id: v4337
  selector: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  fn: 'validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)'
  says: the logic has the ERC-4337 validateUserOp
  for:
  - evidence-1
- id: ep
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 336001600160a01b037f000000000000000000000000433709009b8330fda32311df1c2afa402ed8d0091614
  says: CALLER is compared with the immutable address 0x433709009b8330fda32311df1c2afa402ed8d009 (the ERC-4337 EntryPoint v0.9)
  for:
  - evidence-2
  - action
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified app logic through an EIP-7702 delegation, which keeps working. Its ERC-4337 operations and ERC-1271 answers pass only on a signature from its own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0xe646b9dfb9028fe4f902782d90433d7cc82a8470#code) validates a user operation and answers isValidSignature only when the signature recovers the account itself.
- Its [account functions](https://etherscan.io/address/0xe646b9dfb9028fe4f902782d90433d7cc82a8470#code) check that the caller is the ERC-4337 EntryPoint v0.9.
- The [account](https://etherscan.io/address/0xfac28350a0d8189e5c776d6e06a83235e4ed47b8) delegates to this logic, has nonce 9 and holds 0.00138 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 (19,697 bytes), an app account with about seventy selectors. isValidSignature and validateUserOp recover the signature through a tryRecover-style helper and compare the masked result with ADDRESS (offsets 0xa9f, 0xbbf). The functions that act for the account require CALLER to be the immutable EntryPoint v0.9 (offsets 0xacf, 0xbdc, 0x19f4, 0x22bc and others); one path compares CALLER with an immutable that is zero (offset 0x9b6). The code has no SLOAD or SSTORE, so no stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, no operation would validate, and EIP-3607 would stop it sending, so what it holds would lock. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe646b9dfb9028fe4f902782d90433d7cc82a8470)
- the delegate 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfac28350a0d8189e5c776d6e06a83235e4ed47b8: not verified
- Sourcify/Blockscout/Routescan for 0xe646b9dfb9028fe4f902782d90433d7cc82a8470: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: another key or owner: both recovery sites compare with ADDRESS, and the code has no SLOAD or SSTORE.
- Ruled out: a CALLER gate that lets another party act: the gates found compare CALLER with the EntryPoint, with a zero immutable, or with values read during NFT and token callbacks.
- Ruled out: another key or owner: both recovery sites compare with ADDRESS, and the code has no SLOAD or SSTORE.
- Copies: 2 accounts delegate to 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The logic is 19,697 bytes and was not fully traced; the CALLER checks at offsets 0x8d3 and 0x96f compare with a value an external call returns, and CALLER is passed to token calls at offsets 0x1535 and 0x15c0; these were not followed.
- Whether the recovery helper forwards all gas to precompile 1 was not read.
