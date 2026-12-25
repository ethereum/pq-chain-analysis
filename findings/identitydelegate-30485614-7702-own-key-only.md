---
id: identitydelegate-30485614-7702-own-key-only
format: 2
title: This account's ETH locks if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  move the ETH first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  name: IdentityDelegate
  code: verified
  code_url: https://etherscan.io/address/0xe25baccf2d6cb800739bfaa6aae067afca9fa976#code
  copies: 1
value:
  usd: 491
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  is: delegation
  target: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  says: the account's code is an EIP-7702 delegation to the verified IdentityDelegate logic
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  is: 1223
  says: 'the account has sent 1,223 transactions: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  is: '271928487961669243'
  says: the account holds 0.27 ETH
  for:
  - action
  - evidence-3
- id: engine
  call: '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  fn: ENGINE()(address)
  is: '0xc4c617b49ec94497771fb4cbe3f999463ca8fda7'
  says: the one engine allowed to act as this account
  for:
  - evidence-3
  - what
- id: owner
  call: '0xc4c617b49ec94497771fb4cbe3f999463ca8fda7'
  fn: OWNER()(address)
  is: '0x304856144a8cc390cd59c76f7df2dcd8174ba549'
  says: the engine's owner is this account
  for:
  - evidence-3
  - what
  - whose
- id: name
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  line: 25
  has: contract IdentityDelegate {
  says: the verified logic is IdentityDelegate
  for:
  - name
  - what
- id: recover
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  line: 122
  has: ECDSA.tryRecover(hash, signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  line: 123
  has: 'signer == address(this) ? ERC1271_MAGIC : ERC1271_INVALID;'
  says: the ERC-1271 reply is valid only when the account's own key signed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setallowed
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  lines:
  - 60
  - 63
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: only the account itself can change the allowlist
  for:
  - evidence-2
  - what
- id: act
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  line: 85
  has: if (msg.sender != ENGINE) revert Unauthorized();
  says: only the engine can call act
  for:
  - evidence-2
  - what
- id: actcall
  source: '0xe25baccf2d6cb800739bfaa6aae067afca9fa976'
  file: src/IdentityDelegate.sol
  line: 99
  has: (bool ok, bytes memory result) = target.call(data);
  says: act calls its target without sending ETH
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30485614, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA (nonce 1,223) delegated by EIP-7702 to IdentityDelegate, holding 0.27 ETH and owning its
    one engine; ERC-1271 replies recover only the account''s own key and no function sends ETH out. If the account
    took this logic as real code its key would stop counting and its ETH would lock. PQ-20 migration notice, INFORMATIONAL
    (re-rated from LOW), funds-locked. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (src/IdentityDelegate.sol:121-124) accepts only signer == address(this); no function sends ETH (act value-less call, line 99); node confirms delegation, engine owner, 0.27 ETH"
  claims: "82b083f66d097f259e12d39cbce2189e538ac1eeeaf1a3f1e560c7d2a727896f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "9ca2b8a8d5674eb421fc69864f54cfaad1eb3f4729275463f785d57015ad2708"
related: []
---

## What happens

This account runs IdentityDelegate through an EIP-7702 delegation, which keeps working; it lends its address to one engine contract it owns. Its ERC-1271 replies accept only its own key. As real code that key stops counting, EIP-3607 stops it sending, and no function moves its ETH out.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe25baccf2d6cb800739bfaa6aae067afca9fa976#code) answers ERC-1271 only for signatures that recover to the account's own address.
- Its [other functions](https://etherscan.io/address/0xe25baccf2d6cb800739bfaa6aae067afca9fa976#code) let only the engine act, with no ETH sent, and only the account itself change its allowlist.
- The [account](https://etherscan.io/address/0x304856144a8cc390cd59c76f7df2dcd8174ba549) delegates to this logic, owns the engine it serves and holds 0.27 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1,223) whose code is the EIP-7702 indicator to IdentityDelegate 0xe25b...a976. Its one recovery is isValidSignature (lines 121-124): ECDSA.tryRecover (OpenZeppelin, ecrecover at line 190) and the magic value only when the signer is address(this); no stored key or other ERC-1271 path. act (lines 77-115) is callable only by the immutable ENGINE 0xc4c6...fda7, whose OWNER() is this account; it calls an allowlisted target with no ETH value (line 99) and reverts if the wallet's tokenIn or tokenOut balance falls (lines 108, 112). setAllowed (lines 60-65) needs msg.sender == address(this). receive() accepts ETH; no function sends ETH. As a delegation, EIP-8151 still recovers the account. If the account took this logic as real code, its key would recover nothing (ERC-1271 replies fail), EIP-3607 would stop it sending, and nothing could move its 0.27 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: the only signature check is the account's own isValidSignature, which compares the recovered address with address(this) (line 123); no second key or code-size branch.
- Ruled out: direct-path: setAllowed needs a call from the account itself (line 61), which real code cannot send (EIP-3607); act is the engine's only and sends no ETH (lines 85, 99).
- Ruled out: breaks-by-itself: no fixed gas amount; tryRecover uses plain ecrecover with all gas, and the dossier lists no replays; the three latest transactions to it did not revert.
- Ruled out: unused-implementation: this is a live EOA (nonce 1,223, 0.27 ETH) delegating to the logic, not the logic itself; the logic 0xe25b...a976 and other accounts running it are their own rows.
- Ruled out: value-whose: the 0.27 ETH is this account's own balance, read at the block; it holds no priced tokens per the tool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
