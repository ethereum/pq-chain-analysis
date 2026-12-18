---
id: contract-09b30efa-7702-own-key-only
format: 2
title: DelegateTransfer account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x09b30efa98f8ca71929a5bd2391c30c8d7c36684"
  name: DelegateTransfer
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeab26646e92d96fa434c9748ad99e4a43623c944#code
  proxy_of:
  copies: 74
  family: '0xf24ed79c30465377ad75016b34c90466153a5da42792543167a5ff298e5b08e8'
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
  code: '0x09b30efa98f8ca71929a5bd2391c30c8d7c36684'
  is: delegation
  target: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  says: the account's code is an EIP-7702 delegation to DelegateTransfer
  for:
  - evidence-2
  - justification
  - name
  - what
- id: nonce
  nonce: '0x09b30efa98f8ca71929a5bd2391c30c8d7c36684'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09b30efa98f8ca71929a5bd2391c30c8d7c36684'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: name
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 20
  has: contract DelegateTransfer {
  says: the verified logic is DelegateTransfer
  for:
  - name
  - what
- id: own1
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 115
  has: require(signer == address(this), "Signer must be self");
  says: transferAll moves a token balance only when ecrecover returns the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 148
  has: require(signer == address(this), "Signer must be self");
  says: transferAllNative moves the ETH balance only when ecrecover returns the account itself
  for:
  - action
  - evidence-1
  - what
- id: own3
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 183
  has: require(signer == address(this), "Signer must be self");
  says: batchPayout pays out only when ecrecover returns the account itself
  for:
  - action
  - evidence-1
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
reviews: []
related: []
---

## What happens

This account runs DelegateTransfer through an EIP-7702 delegation, which keeps working. Anyone may submit a signed transfer or payout; it runs only if the signature recovers the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0xeab26646e92d96fa434c9748ad99e4a43623c944#code) moves tokens or ETH only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x09b30efa98f8ca71929a5bd2391c30c8d7c36684) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to DelegateTransfer 0xeab26646e92d96fa434c9748ad99e4a43623c944 (verified on Sourcify/Blockscout/Routescan, not on Etherscan). Its three state-changing functions, transferAll (lines 89-120), transferAllNative (lines 125-154) and batchPayout (lines 161-198), have no caller check: each bumps nonces[address(this)], recovers the signer of an EIP-712 digest with ecrecover and requires it to be non-zero and equal to address(this) (lines 113-115, 146-148, 181-183). The only state is the nonce mapping; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 74 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xeab26646e92d96fa434c9748ad99e4a43623c944)
- the delegate 0xeab26646e92d96fa434c9748ad99e4a43623c944 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x09b30efa98f8ca71929a5bd2391c30c8d7c36684: not verified
- Sourcify/Blockscout/Routescan for 0xeab26646e92d96fa434c9748ad99e4a43623c944: verified, name DelegateTransfer
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (DelegateTransfer.sol): every signed path requires signer == address(this); no function checks msg.sender.
- Ruled out: another key, owner or module: the only state is nonces.
- Ruled out: a fixed gas amount: ecrecover is called with all gas.
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Copies: 74 accounts delegate to 0xeab26646e92d96fa434c9748ad99e4a43623c944 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's source is verified on Sourcify/Blockscout/Routescan but not on Etherscan, which the Evidence links; is the Etherscan link the right one for readers?
