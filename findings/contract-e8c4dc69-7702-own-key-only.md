---
id: contract-e8c4dc69-7702-own-key-only
format: 2
title: SponsoredTokenTransfer account stops working if it moves to real code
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
  address: "0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d"
  name: SponsoredTokenTransfer
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x063e432918291cf11d92fff349808493deeeeeee#code
  proxy_of:
  copies: 1
  family:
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d'
  is: delegation
  target: '0x063e432918291cf11d92fff349808493deeeeeee'
  says: the account's code is an EIP-7702 delegation to SponsoredTokenTransfer
  for:
  - evidence-2
  - justification
  - name
  - what
- id: nonce
  nonce: '0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: name
  source: '0x063e432918291cf11d92fff349808493deeeeeee'
  file: a.sol
  line: 9
  has: contract SponsoredTokenTransfer {
  says: the verified logic is SponsoredTokenTransfer
  for:
  - name
  - what
- id: own
  source: '0x063e432918291cf11d92fff349808493deeeeeee'
  file: a.sol
  line: 82
  has: if (ecrecover(transferDigest(payment), v, r, s) != address(this)) revert InvalidSignature();
  says: executeTransfer reverts unless ecrecover returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0x063e432918291cf11d92fff349808493deeeeeee'
  file: a.sol
  line: 73
  has: if (msg.sender != payment.relayer) revert UnauthorizedRelayer();
  says: only the relayer named in the signed transfer can submit it
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the relayer named in the signed struct, together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "3c7075fac32d50ce9ef1144ecbe69c947c8c2675cdc7176df7c1e994c284cf16"
related: []
---

## What happens

This account runs SponsoredTokenTransfer through an EIP-7702 delegation, which keeps working. The named relayer sends its tokens only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x063e432918291cf11d92fff349808493deeeeeee#code) sends a token only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SponsoredTokenTransfer 0x063e432918291cf11d92fff349808493deeeeeee (verified). Its only state-changing function, executeTransfer (lines 71-93), runs only away from the implementation's own address (line 72), only for the relayer named in the signed struct (line 73), before a deadline and at the stored nonce, and reverts unless ecrecover over the EIP-712 digest returns address(this) (line 82); it then bumps the nonce and calls the token's transfer. The only state is the nonce in a fixed slot; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x063e432918291cf11d92fff349808493deeeeeee)
- the delegate 0x063e432918291cf11d92fff349808493deeeeeee is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe8c4dc69a2b30bb671502d5a0d22ce9c65cc753d: not verified
- Sourcify/Blockscout/Routescan for 0x063e432918291cf11d92fff349808493deeeeeee: verified, name SponsoredTokenTransfer
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (a.sol, verified on Etherscan as SponsoredTokenTransfer): the only signed path compares ecrecover with address(this) (line 82).
- Ruled out: another key, owner or module: the only state is the nonce.
- Ruled out: a fixed gas amount: ecrecover is called with all gas.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the relayer named in the signed struct, together with a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
