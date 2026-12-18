---
id: contract-ab344b99-7702-own-key-only
format: 2
title: EIP7702Wallet account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xab344b991c718e0faf4cb6e0d8dadf76fe203501"
  name: EIP7702Wallet
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d43ef8907bbe0009e85c5661d7c48b10f83799d#code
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
  code: '0xab344b991c718e0faf4cb6e0d8dadf76fe203501'
  is: delegation
  target: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  says: 'the account''s code is an EIP-7702 delegation to EIP7702Wallet'
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xab344b991c718e0faf4cb6e0d8dadf76fe203501'
  is: 12
  says: 'the account''s transaction nonce is 12: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab344b991c718e0faf4cb6e0d8dadf76fe203501'
  is: '899633643894'
  says: 'the account holds 0.0000009 ETH'
  for:
  - evidence-3
- id: name
  source: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  file: contracts/EIP7702Wallet.sol
  line: 10
  has: 'contract EIP7702Wallet is EIP712, ReentrancyGuard {'
  says: 'the verified logic is EIP7702Wallet'
  for:
  - name
  - what
- id: own
  source: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  file: contracts/EIP7702Wallet.sol
  lines:
  - 82
  - 85
  has: 'require(signer == address(this), "Invalid Wallet Signature");'
  says: 'a sponsored transfer runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  selector: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  fn: sponsoredTransfer(address,address,uint256,address,uint256,uint256,bytes)
  says: 'the code dispatches sponsoredTransfer'
  for:
  - evidence-2
  - what
- id: domain
  selector: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  fn: eip712Domain()
  says: 'the code dispatches the view eip712Domain'
  for:
  - evidence-2
- id: station
  selector: '0x2d43ef8907bbe0009e85c5661d7c48b10f83799d'
  fn: gasStationAddress()
  says: 'the code dispatches the view gasStationAddress'
  for:
  - evidence-2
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
reviews: []
related: []
---

## What happens

This account runs EIP7702Wallet through an EIP-7702 delegation, which keeps working. Its only function, a sponsored token transfer, runs only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2d43ef8907bbe0009e85c5661d7c48b10f83799d#code) runs a sponsored transfer only when the signature recovers the account itself.
- The [logic](https://etherscan.io/address/0x2d43ef8907bbe0009e85c5661d7c48b10f83799d#code) has no other function that writes, and no owner or stored key.
- The [account](https://etherscan.io/address/0xab344b991c718e0faf4cb6e0d8dadf76fe203501) delegates to this logic, has nonce 12 and holds 0.0000009 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to EIP7702Wallet 0x2d43ef8907bbe0009e85c5661d7c48b10f83799d (verified on Sourcify/Blockscout/Routescan, not on Etherscan). sponsoredTransfer(token, to, amount, feeToken, feeAmount, nonce, signature) (line 48) marks the nonce used, recovers the EIP-712 digest with ECDSA and requires the signer to be address(this) (lines 82-85), then moves the token and pays the fee to a fixed gas station. It is the only external function. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2d43ef8907bbe0009e85c5661d7c48b10f83799d)
- the delegate 0x2d43ef8907bbe0009e85c5661d7c48b10f83799d is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xab344b991c718e0faf4cb6e0d8dadf76fe203501: not verified
- Sourcify/Blockscout/Routescan for 0x2d43ef8907bbe0009e85c5661d7c48b10f83799d: verified, name EIP7702Wallet
- value at block 26,650,000: 0.00 ETH + 1 priced token = $2
- Source read (contracts/EIP7702Wallet.sol): one external function that writes (line 48), the signer compared with address(this) (line 85); storage is a nonce and a used-nonce map.
- Runtime selectors: 0x78d4665d sponsoredTransfer, 0x84b0196e eip712Domain, 0x2b57fa9f gasStationAddress; no other entry.
- Ruled out: another key, owner or module: none in the contract.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's source is verified on Sourcify/Blockscout/Routescan but not on Etherscan, which the Evidence links; is the Etherscan link the right one for readers?
