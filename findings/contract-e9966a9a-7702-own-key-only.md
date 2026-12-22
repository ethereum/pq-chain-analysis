---
id: contract-e9966a9a-7702-own-key-only
format: 2
title: PaySmartSwap account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7"
  name: PaySmartSwap
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04c875295ab02c078858be7012b027b8b8a3ee48#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 22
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
  code: '0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7'
  is: delegation
  target: '0x04c875295ab02c078858be7012b027b8b8a3ee48'
  says: the account's code is an EIP-7702 delegation to PaySmartSwap
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7'
  is: 6
  says: 'the account''s transaction nonce is 6: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7'
  is: '1'
  says: the account holds 1 wei
  for:
  - evidence-3
- id: name
  source: '0x04c875295ab02c078858be7012b027b8b8a3ee48'
  file: contracts/swap/PaySmartSwap.sol
  line: 26
  has: 'contract PaySmartSwap is ReentrancyGuard {'
  says: 'the verified logic is PaySmartSwap'
  for:
  - name
  - what
- id: own
  source: '0x04c875295ab02c078858be7012b027b8b8a3ee48'
  file: contracts/swap/PaySmartSwap.sol
  line: 150
  has: 'require(signer == address(this), "Invalid signature");'
  says: 'a sponsored order runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x04c875295ab02c078858be7012b027b8b8a3ee48'
  file: contracts/swap/PaySmartSwap.sol
  line: 87
  has: 'require(msg.sender == address(this), "Only self-call allowed");'
  says: 'smartSwap and transferWithFee run only when the account calls itself'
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
  note: "tools/verify_card.py, another model, from --prepare: PaySmartSwap.sol:150 requires signer == address(this) in execute, and :87 (onlySelf) gates smartSwap and transferWithFee; deleg, nonce and bal back the account facts"
  claims: "d93c9ab6f7f1e0b38bc7273f02234a2df930bc2d6c6d2c1876b46a0b24e3fb71"
related: []
---

## What happens

This account runs PaySmartSwap through an EIP-7702 delegation, which keeps working. A paymaster runs a swap only on a signature recovering the account itself; the swap and transfer functions need a self-call. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x04c875295ab02c078858be7012b027b8b8a3ee48#code) runs a sponsored order only when the signature recovers the account itself.
- Its [swap and transfer functions](https://etherscan.io/address/0x04c875295ab02c078858be7012b027b8b8a3ee48#code) run only when the account calls itself.
- The [account](https://etherscan.io/address/0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7) delegates to this logic, has nonce 6 and holds 1 wei.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to PaySmartSwap 0x04c875295ab02c078858be7012b027b8b8a3ee48 (verified). execute(data, signature, orderIndex, deadline) (lines 120-174) may be called only by a paymaster the registry authorises; it hashes the order with address(this) and chain id, recovers the EIP-191 signer and requires it to be address(this) (line 150), then self-calls data. smartSwap and transferWithFee are onlySelf (line 87), and transferWithFee also requires from == address(this) == msg.sender (lines 242-243). The registry whitelists paymasters and routers and supplies the fee collector and the approve spender at run time; it adds no signer. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x04c875295ab02c078858be7012b027b8b8a3ee48)
- the delegate 0x04c875295ab02c078858be7012b027b8b8a3ee48 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe9966a9adcdd7f231bfc10bfb177f5eaaaf159f7: not verified
- Sourcify/Blockscout/Routescan for 0x04c875295ab02c078858be7012b027b8b8a3ee48: verified, name PaySmartSwap
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $22
- Source read on Etherscan: execute is the only entry open to another caller.
- Ruled out: another key, owner or module: the registry decides who may submit, never who signs.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
