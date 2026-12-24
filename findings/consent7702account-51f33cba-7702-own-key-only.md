---
id: consent7702account-51f33cba-7702-own-key-only
format: 2
title: Consent7702Account account's signed transfers stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x51f33cba852c0eb5966e2920664e7460baf796dc"
  name: "Consent7702Account"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf2fd3b15843131064f5c604f04778730c682523#code
  proxy_of:
  copies: 7
  family: '0x70919874ee87410736e3936d3c4d2c4e86b09ea50ae68e88c4f8efb1c65ba62b'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x51f33cba852c0eb5966e2920664e7460baf796dc'
  is: delegation
  target: '0xaf2fd3b15843131064f5c604f04778730c682523'
  says: the account's code is an EIP-7702 delegation to 0xaf2fd3b1
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x51f33cba852c0eb5966e2920664e7460baf796dc'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51f33cba852c0eb5966e2920664e7460baf796dc'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0xaf2fd3b15843131064f5c604f04778730c682523'
  file: NNNew7702.sol
  line: 8
  has: 'contract Consent7702Account {'
  says: the verified logic is Consent7702Account
  for:
  - name
  - what

- id: own1
  source: '0xaf2fd3b15843131064f5c604f04778730c682523'
  file: NNNew7702.sol
  line: 51
  has: 'require(_recover(digest, signature) == address(this), "wallet signature required");'
  says: executeSignedTransfer pays only on a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the own checks show every signed path of the verified logic compares the recovered signer with the account itself; no stored key"
  claims: "8a698d32af43254df88ed4ddac29fedd10a9d23af05559efa8d2c04ebbc485b6"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignedTransfer requires _recover(digest, signature) == address(this); no owner, stored signer or ERC-1271 path in the verified source"
  claims: "5fd417806f1fdfa17b91ea0ecc2d5be33cbe2ef29039f13d75346751e0d8696a"
related: []
---

## What happens

This account runs Consent7702Account through an EIP-7702 delegation, which keeps working. Its one signed transfer pays only on a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xaf2fd3b15843131064f5c604f04778730c682523#code) pays a signed transfer only when the signature recovers to the account itself.
- It has no stored signer, owner or [ERC-1271 path](https://etherscan.io/address/0xaf2fd3b15843131064f5c604f04778730c682523#code); only the fixed forwarder may submit.
- The [account](https://etherscan.io/address/0x51f33cba852c0eb5966e2920664e7460baf796dc) delegates to this logic, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account is an EOA whose code is the EIP-7702 indicator to Consent7702Account at 0xaf2fd3b1 (verified, no owner, no upgrade). Its only state-changing function, executeSignedTransfer, runs only for the immutable forwarder and pays a fixed amount of one immutable token after _recover over the eth_sign digest of (account, token, forwarder, recipient, amount, nonce, deadline, chain id) returns the account's own address. There is no stored signer, owner or ERC-1271 path. With this logic as real code the account's key would recover nothing, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xaf2fd3b15843131064f5c604f04778730c682523)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x51f33cba852c0eb5966e2920664e7460baf796dc: not verified
- Sourcify/Blockscout for 0xaf2fd3b15843131064f5c604f04778730c682523: verified, name Consent7702Account
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 7 accounts delegated to 0xaf2fd3b1 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-24: copies stay 7, every account on the delegate at block 26,590,000 (#3670).
