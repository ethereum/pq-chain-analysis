---
id: consent7702account-4dc465f9-7702-own-key-only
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
  address: "0x4dc465f9e3c7ded9054383d055782ab13104eb2f"
  name: "Consent7702Account"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x117a540d7a319757a9c49492b4fa577f30b73b6d#code
  proxy_of:
  copies: 1
  family: '0x465063fd82436803f4debd7f350fcf380b16a191c50105dbc49ed9e90c6f13a5'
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
  code: '0x4dc465f9e3c7ded9054383d055782ab13104eb2f'
  is: delegation
  target: '0x117a540d7a319757a9c49492b4fa577f30b73b6d'
  says: the account's code is an EIP-7702 delegation to 0x117a540d
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x4dc465f9e3c7ded9054383d055782ab13104eb2f'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4dc465f9e3c7ded9054383d055782ab13104eb2f'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0x117a540d7a319757a9c49492b4fa577f30b73b6d'
  file: Consent7702.sol
  line: 10
  has: 'contract Consent7702Account {'
  says: the verified logic is Consent7702Account
  for:
  - name
  - what

- id: own1
  source: '0x117a540d7a319757a9c49492b4fa577f30b73b6d'
  file: Consent7702.sol
  line: 46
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
  claims: "586cd38a3379bd50ad858e29a50d041a546854aff0da4e534f72e80a0ddd7f52"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignedTransfer requires _recover(digest, signature) == address(this); no owner, stored signer or ERC-1271 path in the verified source"
  claims: "471b4a658b5258723075dc29799fb1e9f1513893c3418fc84b9b800794e984c8"
related: []
---

## What happens

This account runs Consent7702Account through an EIP-7702 delegation, which keeps working. Its one signed transfer pays only on a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x117a540d7a319757a9c49492b4fa577f30b73b6d#code) pays a signed transfer only when the signature recovers to the account itself.
- It has no stored signer, owner or [ERC-1271 path](https://etherscan.io/address/0x117a540d7a319757a9c49492b4fa577f30b73b6d#code); only the fixed forwarder may submit.
- The [account](https://etherscan.io/address/0x4dc465f9e3c7ded9054383d055782ab13104eb2f) delegates to this logic, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account is an EOA whose code is the EIP-7702 indicator to Consent7702Account at 0x117a540d (verified, no owner, no upgrade). Its only state-changing function, executeSignedTransfer, runs only for the immutable forwarder and pays a fixed amount of one immutable token after _recover over the eth_sign digest of (account, token, forwarder, recipient, amount, nonce, deadline, chain id) returns the account's own address. There is no stored signer, owner or ERC-1271 path. With this logic as real code the account's key would recover nothing, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x117a540d7a319757a9c49492b4fa577f30b73b6d)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x4dc465f9e3c7ded9054383d055782ab13104eb2f: not verified
- Sourcify/Blockscout for 0x117a540d7a319757a9c49492b4fa577f30b73b6d: verified, name Consent7702Account
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 1 accounts delegated to 0x117a540d at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
