---
id: contract-852f969d-7702-own-key-only
format: 2
title: Account's ETH locks if it takes this wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x852f969df47b2741e5d028e74e31ecdd46d67633'
  code: verified
  code_url: https://etherscan.io/address/0x55786c38e1f653afdd308c00a525dc438778e16a#code
  copies: 2
  family: '0x920e5af7c20ab2a6f2a1ef0db9245874692483a358d9b9946e51ba5aaabcde0d'
value:
  usd: 5
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x852f969df47b2741e5d028e74e31ecdd46d67633'
  is: delegation
  bytes: 23
  target: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  says: the account's code is a 23-byte EIP-7702 delegation to the wallet logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x852f969df47b2741e5d028e74e31ecdd46d67633'
  is: '2674636433141137'
  says: the account holds 0.00267 ETH at the block
  for:
  - evidence-2
  - what
  - whose
- id: entry
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpend7702.sol
  lines:
  - 315
  - 323
  has: function executeWalletRelaySwap(
  says: executeWalletRelaySwap hands the wallet swap to the relay module
  for:
  - evidence-1
  - what
- id: own
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpendBase.sol
  line: 1098
  has: if (_recover(digest, ownerSignature) != address(this)) revert InvalidSignature();
  says: the wallet swap accepts only an owner signature that recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recov
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpendBase.sol
  line: 2046
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: erc1271
  selector: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate's runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: owneronly
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpendBase.sol
  lines:
  - 886
  - 888
  has: if (msg.sender != address(this)) revert NotOwner();
  says: owner-only functions require the call to come from the account itself
  for:
  - notes
- id: session
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpendBase.sol
  line: 1461
  has: if (_recover(digest, sessionSignature) != sessionKey) revert InvalidSignature();
  says: session-key calls compare the recovered signer with a stored session key, not the account
  for:
  - notes
- id: sessionstate
  call: '0x852f969df47b2741e5d028e74e31ecdd46d67633'
  fn: sessionOf(bytes32,address)((uint128,uint128,uint128,uint64,uint64,bool,bool))
  args:
  - '0xde8f17fc8ee7ef800c43fd792c9e507c4aa4117cf99cd300ff893d2dd47e9c11'
  - '0xd2797fF8B7B34DB415DA4fbB413e7c4a754A736E'
  is:
  - '120000000'
  - '120000000'
  - '0'
  - '1793839218'
  - '0'
  - false
  - true
  says: the one stored session has limit 120 USDC, nothing deployed, and expiry 1793839218
  for:
  - notes
- id: active
  source: '0x55786c38e1f653afdd308c00a525dc438778e16a'
  file: src/SessionSpendBase.sol
  line: 1750
  has: if (session.expiresAt <= block.timestamp) revert SessionExpired();
  says: a session call reverts once the stored session has expired
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouches; an EIP-7702 delegation
    still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-852f969d, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EIP-7702 account 0x852f969d delegating to verified SessionSpend7702 logic 0x55786c38: executeWalletRelaySwap
    recovers the owner with ECDSA and requires the recovered address to equal the account itself, with no ERC-1271
    selector and the only session expired at the block; as real code its own signature recovers nothing and EIP-3607
    stops it sending. PQ-20 migration notice, INFORMATIONAL, funds-locked: the account holds 0.00267 ETH ($5, users''
    funds). Fix: keep the EIP-7702 delegation or move to account logic with another key. Refuter agreed; confirmed
    (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the account is a 23-byte EIP-7702 delegation to SessionSpend7702 holding 0.00267 ETH, whose wallet swap requires ecrecover == address(this) with no ERC-1271 path, and the only stored session has expired, so the card's PQ-20 migration notice is settled."
  claims: "c443f2ed7910b40446c251f007e31665e9f44faddd9a4dd36f7746e6dcf7e814"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "9b1bd52ff5411915b8e5d7ded4548493c67e3b7712c0b022dadb9b6e9194c4be"
related: []
---

## What happens

The account holds ETH and runs SessionSpend7702 logic as an EIP-7702 delegation that keeps working. Its wallet swap accepts only a signature recovering the account itself, with no ERC-1271 function. As real code, its own signature recovers nothing and it cannot send transactions, so its ETH locks.

## Evidence

- The [verified wallet logic](https://etherscan.io/address/0x55786c38e1f653afdd308c00a525dc438778e16a#code) recovers the signer with ECDSA and requires the account itself.
- The [account](https://etherscan.io/address/0x852f969df47b2741e5d028e74e31ecdd46d67633) delegates to this logic and holds 0.00267 ETH at the block.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md), ecrecover returns nothing for an account with real code unless its own code vouches; a delegation still recovers.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0x55786c38e1f653afdd308c00a525dc438778e16a (SessionSpend7702, verified). executeWalletRelaySwap (SessionSpend7702.sol lines 315-323) delegatecalls the relay module; SessionSpendRelay.executeWalletRelaySwap (SessionSpendRelay.sol lines 343-355) calls _validateWalletRelaySwap (SessionSpendBase.sol lines 1079-1113), which binds the EIP-712 digest to address(this) and reverts InvalidSignature unless _recover(digest, ownerSignature) == address(this) (line 1098). _recover calls ecrecover (line 2046) and rejects the zero address (line 2047). The delegate has no isValidSignature function (selector 0x1626ba7e absent). Its other signature checks compare the recovered signer with a stored session key (line 1461), not the account; the one stored session expired before this block (expiresAt 1793839218 against block timestamp 1794969479; _assertActive reverts at line 1750), so no session-key call is active. As a delegation, ecrecover returns the account; EIP-8151 exempts delegation indicators. If the account takes this logic as real code, ecrecover returns nothing for the account, _recover reverts, and EIP-3607 stops the account sending transactions, so the ETH it holds cannot move.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the delegate's runtime code has no isValidSignature selector (0x1626ba7e absent), and the wallet swap compares the recovered address only with address(this) (SessionSpendBase.sol line 1098).
- Ruled out: A stored owner key: the delegate's other signature checks recover a stored session key (SessionSpendBase.sol line 1461), a separate delegated key, not the account; the one stored session expired before this block (expiresAt 1793839218 against block timestamp 1794969479; line 1750 reverts SessionExpired), so no session-key call is active at the block.
- Ruled out: A direct unsigned call doing the same swap: the onlyOwner functions require msg.sender == address(this) (SessionSpendBase.sol lines 886-888) and cover settings, sessions and vault surplus recovery; none performs the wallet swap, and the swap entry (SessionSpend7702.sol lines 315-323) reaches only the owner-signature check (line 1098).
- Ruled out: Another signature comparison against the account: the delegate's signature checks compare the recovered signer with address(this) at SessionSpendBase.sol line 1098 (the wallet swap) and with a stored session key at line 1461 (session calls).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,438,999 (#3670).
