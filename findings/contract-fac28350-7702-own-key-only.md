---
id: contract-fac28350-7702-own-key-only
format: 2
title: 'App account''s funds lock if it takes its logic as real code'
status: confirmed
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
  - whose
- id: nonce
  nonce: '0xfac28350a0d8189e5c776d6e06a83235e4ed47b8'
  is: 9
  says: 'the account''s transaction nonce is 9: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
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
  says: 'the recovery-to-ADDRESS comparison inside isValidSignature, reached only when CALLER equals a zero immutable (never)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-gate
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 5b5f336001600160a01b037f000000000000000000000000000000000000000000000000000000000000000016148015610a2d57
  says: 'isValidSignature (0x09ab) first tests CALLER == a zero immutable; when false it jumps to 0x0a2d'
  for:
  - evidence-1
  - what
- id: no1271-skip
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 163f145b15610abb57
  says: 'at 0x0a2d a false flag jumps to 0x0abb, past the recovery'
  for:
  - evidence-1
  - what
- id: no1271-ret
  bytecode: '0xe646b9dfb9028fe4f902782d90433d7cc82a8470'
  has: 5b50505b506001600160e01b03195b
  says: 'at 0x0abb the answer is NOT(2^224-1), the 0xffffffff refusal'
  for:
  - evidence-1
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-op: validateUserOp passes only recovery == ADDRESS; no1271-gate/skip/ret: isValidSignature always refuses; ep: EntryPoint v0.9 gate; bal: 0.00138 ETH."
  claims: "1d628252e6fe97c6777256019255d762e7be9c92323bb1277e81b94005f16257"
related: []
---

## What happens

This account runs unverified app logic through an EIP-7702 delegation, which keeps working. Its ERC-4337 operations pass only on a signature from its own key; its ERC-1271 answer is always no. As real code its key would recover nothing and it could not send transactions, so the ETH it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0xe646b9dfb9028fe4f902782d90433d7cc82a8470#code) validates a user operation only when the signature recovers the account itself; its isValidSignature never answers valid in this build.
- Its [account functions](https://etherscan.io/address/0xe646b9dfb9028fe4f902782d90433d7cc82a8470#code) check that the caller is the ERC-4337 EntryPoint v0.9.
- The [account](https://etherscan.io/address/0xfac28350a0d8189e5c776d6e06a83235e4ed47b8) delegates to this logic, has nonce 9 and holds 0.00138 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 (19,697 bytes). validateUserOp (0xacd) recovers through a tryRecover-style helper (precompile 1, all gas, 0x3c4a) and returns 0 only when the result equals ADDRESS (0xbbf). isValidSignature (0x9ab) first needs CALLER to equal a zero immutable (0x9ad-0x9d8), else returns 0xffffffff (0xabb): it never answers valid. The functions that act for the account require CALLER to be the immutable EntryPoint v0.9 (0x28cf, 0x2f8a, 0xacf, 0xbdc, 0x19f4, 0x22bc, 0x237f, 0x25a4); those behind 0x28cf also need a zero immutable to be non-zero (0x2918-0x2999), so they always revert. Token callbacks 0x579cbd73 and 0x8562a71b need CALLER == TLOAD(0) (0x363a), set only behind the EntryPoint gates; onERC721Received's CALLER checks sit behind a zero immutable. No SLOAD or SSTORE: no stored key or owner. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, no operation would validate, and EIP-3607 would stop it sending, so what it holds would lock. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe646b9dfb9028fe4f902782d90433d7cc82a8470)
- the delegate 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for the account and for 0xe646b9dfb9028fe4f902782d90433d7cc82a8470: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $2; one multicall of balanceOf over the priced tokens returned 0 for each at the block
- Ruled out: another key or owner: both recovery sites compare with ADDRESS, and the code has no SLOAD or SSTORE.
- Ruled out: a CALLER gate that lets another party act: the gates found compare CALLER with the EntryPoint, with a zero immutable, or with a transient value set only behind the EntryPoint gates.
- Copies: 2 accounts delegate to 0xe646b9dfb9028fe4f902782d90433d7cc82a8470 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: isValidSignature never answers valid, the 0x28cf-gated functions always revert, `whose` backed; "the ETH it holds", ERC-1271 refusal checked; `copies` (2) is the finder's scan count and stays unconfirmed until its list is published.
