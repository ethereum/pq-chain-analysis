---
id: contract-1cd10b65-7702-own-key-only
format: 2
title: OneShotExecutor account loses its signed call if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1cd10b65307d033066e10111b3e1466dd435b88d"
  name: OneShotExecutor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178#code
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x1cd10b65307d033066e10111b3e1466dd435b88d'
  is: delegation
  target: '0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178'
  says: the account's code is an EIP-7702 delegation to OneShotExecutor
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0x1cd10b65307d033066e10111b3e1466dd435b88d'
  is: 194
  says: 'the account''s transaction nonce is 194: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cd10b65307d033066e10111b3e1466dd435b88d'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178'
  file: contracts/OneShotExecutor.sol
  line: 12
  has: contract OneShotExecutor {
  says: the verified logic is OneShotExecutor
  for:
  - name
  - what
- id: own
  source: '0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178'
  file: contracts/OneShotExecutor.sol
  lines:
  - 40
  - 41
  has: require(signer != address(0) && signer == address(this), "bad sig");
  says: a signed call runs only when ecrecover returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: once
  source: '0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178'
  file: contracts/OneShotExecutor.sol
  lines:
  - 21
  - 23
  has: used[opNonce] = true;
  says: the operation nonce is the constant 0, refused once used
  for:
  - evidence-2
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
reviews: []
related: []
---

## What happens

This account runs OneShotExecutor through an EIP-7702 delegation, which keeps working. A sponsor runs a call only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178?tab=contract) runs a signed call only when the signature recovers the account itself.
- The [same code](https://eth.blockscout.com/address/0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178?tab=contract) allows one signed call in all: its operation nonce is fixed at zero and marked used.
- The [account](https://etherscan.io/address/0x1cd10b65307d033066e10111b3e1466dd435b88d) delegates to this logic, has nonce 194 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to OneShotExecutor 0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178 (verified on Blockscout, not on Etherscan). executeWithSig(to, value, data, sig) uses the constant operation nonce 0, refuses it once used and marks it used (lines 21-23), hashes chainid, address(this) and the call, recovers the signer with ecrecover and requires it to be non-zero and equal to address(this) (lines 40-41), then makes the call. It has no owner, stored key, ERC-1271 path or other function. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178)
- the delegate 0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1cd10b65307d033066e10111b3e1466dd435b88d: not verified
- Sourcify/Blockscout/Routescan for 0xf4b07fc8fc7693aa9b72a3b0e4273ef3c39e9178: verified, name OneShotExecutor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source; Sourcify/Blockscout/Routescan: verified as OneShotExecutor, contracts/OneShotExecutor.sol.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The logic allows one signed call in all (the operation nonce is fixed at 0); whether used[0] is already set at this account was not read, and if it is, the signed path is already closed and only the delegation itself is at stake.
