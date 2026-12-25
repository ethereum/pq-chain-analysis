---
id: contract-2a0797f4-7702-own-key-only
format: 2
title: StealthSeller account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad"
  name: StealthSeller
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8#code
  proxy_of:
  copies: 2
  family: '0x549fe74ec07cef11c419fc8b1fab56d31828f07a580079060459f344bba50446'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad'
  is: delegation
  target: '0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8'
  says: 'the account''s code is an EIP-7702 delegation to StealthSeller'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad'
  is: '4110940400000'
  says: 'the account holds 0.00000411 ETH'
  for:
  - evidence-3
- id: name
  source: '0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8'
  file: src/StealthSeller.sol
  line: 21
  has: 'contract StealthSeller is ReentrancyGuardTransient {'
  says: 'the verified logic is StealthSeller'
  for:
  - name
  - what
- id: own
  source: '0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8'
  file: src/StealthSeller.sol
  line: 118
  has: 'if (err != ECDSA.RecoverError.NoError || signer != address(this)) revert BadSignature();'
  says: 'a signed sale or transfer runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8'
  file: src/StealthSeller.sol
  line: 57
  has: 'signer == address(this) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: 'the ERC-1271 answer accepts only a signature recovering the account itself'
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "b13e5a6955d7fc90a38ca40aa0dd0373bb5b63a7d2b6ef1130077448b27dbd08"
related: []
---

## What happens

This account runs StealthSeller through an EIP-7702 delegation, which keeps working. A relayer sells or sends what the account holds only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8#code) runs a signed sale or transfer only when the signature recovers the account itself.
- Its [ERC-1271 answer](https://etherscan.io/address/0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8#code) also accepts only a signature recovering the account itself.
- The [account](https://etherscan.io/address/0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad) delegates to this logic, has nonce 1 and holds 0.00000411 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to StealthSeller 0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8 (verified). sell and send build an EIP-712 digest with address(this) in the domain and call _check, which requires tryRecover to give address(this) (line 118). isValidSignature, which Permit2 asks, accepts only the same signer (line 57). There is no owner or admin and no other function that moves funds. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8)
- the delegate 0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x2a0797f47de20ee9a9f36ea7265227c01f99d5ad: not verified
- Sourcify/Blockscout/Routescan for 0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8: verified, name StealthSeller
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (src/StealthSeller.sol): sell and send both pass through _check (line 118); isValidSignature compares with address(this) (line 57); the only storage is the used-nonce map.
- Ruled out: another key, owner or admin: none in the contract.
- Copies: 2 accounts delegate to 0xdbbe95bf9f029710dd3f3e9db5b3b7a7e9df5aa8 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). The nonce mark is written before the check and reverted with it. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
