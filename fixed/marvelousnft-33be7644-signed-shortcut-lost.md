---
id: marvelousnft-33be7644-signed-shortcut-lost
format: 2
title: MarvelousNFT token holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  name: MarvelousNFT
  code: verified
  code_url: https://etherscan.io/address/0x33be7644c0e489b3a0c639d103392d4f3e338158#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - what
- id: verify-call
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1723
  - 1726
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - evidence-1
  - justification
  - what
- id: exec-relay
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1738
  - 1740
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function data and the user's address appended
  for:
  - what
- id: ecrecover
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1773
  - 1782
  has: signer ==
  says: verify compares the recovered ECDSA signer with the user address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1573
  - 1585
  has: sender = msg.sender;
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-override
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1863
  - 1866
  has: return ContextMixin.msgSender();
  says: the token's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
- id: approve-body
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1176
  - 1179
  has: _approve(_msgSender(), spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  file: MarvelousNFT.sol
  lines:
  - 1157
  - 1160
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never calls or exposes ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: name
  call: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  fn: name()(string)
  is: MarvelousNFT
  says: the token's name is MarvelousNFT
  for:
  - what
- id: paused
  call: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x33be7644c0e489b3a0c639d103392d4f3e338158'
  fn: totalSupply()(uint256)
  is: '274999995450000000000000000'
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-33be76441, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MarvelousNFT ERC-20: executeMetaTransaction accepts only an ecrecover match, no ERC-1271; direct
    approve and transfer stay open: PQ-19 INFORMATIONAL notice. Not paused, not a proxy, holds 0 ETH. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires verify, which compares the user with ecrecover (MarvelousNFT.sol:1723-1726,1773-1782); direct calls act for msg.sender (1573-1585); paused() false reads it live"
  claims: "090a34bb0569733a9f78de98d091224884ff0189e1a3bb736fa86c9a0bae7723"
related: []
---

## What happens

MarvelousNFT is an ERC-20 token, not paused, with a supply of about 275 million. A holder can act through a signed meta-transaction that a relayer submits, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x33be7644c0e489b3a0c639d103392d4f3e338158#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve and transfer](https://etherscan.io/address/0x33be7644c0e489b3a0c639d103392d4f3e338158#code) act for the direct caller; the contract reads an appended user address only when it calls itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (MarvelousNFT.sol, lines 1710-1744) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature and requires verify (lines 1723-1726). verify (lines 1766-1783) requires userAddress != 0 and compares it with ecrecover over the EIP-712 digest. On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 1738-1740). The token's _msgSender (lines 1863-1866) is ContextMixin.msgSender (lines 1568-1587), which returns msg.sender for any caller other than the contract itself, so approve, transfer, transferFrom, burn and the role functions act for the direct caller. Under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with 'Signer and signature do not match'; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify compares the ecrecover result directly, and the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: another signed function: the verified source has ecrecover only in verify (line 1776); there is no permit.
- Ruled out: an unused implementation or proxy: no EIP-1967 implementation slot is set, the study's copy table lists no other runner, and the token holds a supply of about 275 million at this address.
- Ruled out: a paused path: paused() is false at the block; the pause is under the admin role, held by one address.
- Ruled out: value: the address holds no ETH or priced token at the block; it holds 18.2 of its own tokens as fee pools, which are unpriced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
