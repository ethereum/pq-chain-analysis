---
id: dummyerc20-935faa2f-signed-shortcut-lost
format: 2
title: Holders who move to real code lose DummyERC20's signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its own account to real code; that holder's direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  name: DummyERC20
  code: verified
  code_url: https://etherscan.io/address/0x935faa2fcec6ab81265b301a30467bbc804b43d3#code
  copies: 2
  family: eb46e9a558e04d2b740e8a35490aa23d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed relayed calls stop once their account takes real code; they can call transfer and
  approve directly.
evidence_level: source
checks:
- id: entry
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 31
  has: function executeMetaTransaction(
  says: the relayed entry point that takes the user, the call data and an ECDSA signature
  for:
  - evidence-1
  - what
- id: nonce
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 39
  has: 'nonce: nonces[userAddress],'
  says: the signed message includes the user's current nonce
  for:
  - evidence-3
- id: compare
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 45
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the signature must verify for the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 94
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: the named user must not be the zero address
  for:
  - evidence-3
- id: recover
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 97
  has: ecrecover(
  says: verify returns whether the named user equals the address ecrecover recovers
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 59
  - 60
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - what
- id: inner-ok
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 62
  has: require(success, "Function call not successful");
  says: the relayed call must succeed
  for:
  - evidence-3
- id: direct-sender
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/common/ContextMixin.sol
  line: 20
  has: sender = msg.sender;
  says: for a direct call the acting account is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 115
  - 116
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - what
- id: bases
  source: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  file: contracts/root/RootToken/DummyERC20.sol
  lines:
  - 10
  - 14
  has: NativeMetaTransaction,
  says: the token inherits only ERC20, NativeMetaTransaction and ContextMixin
  for:
  - evidence-3
- id: code
  code: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  is: contract
  says: the token's code is present at the block
  bytes: 4988
  for:
  - what
- id: no-1271
  bytecode: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x935faa2fcec6ab81265b301a30467bbc804b43d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the EIP-1967 implementation slot is empty: not a proxy, no upgrade path'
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
- who: r-935faa2f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): DummyERC20''s signed relay checks ECDSA
    only against the user named in the call; transfer and approve stay open directly. Live: no pause, owner or upgrade
    path. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == userAddress (NativeMetaTransaction.sol:31-62,94-97) with no guard; transfer/approve act for msg.sender (ERC20.sol:115-116,134-135, ContextMixin.sol:20)"
  claims: "9abd7cb1303b6f11f9958fd9679f6e239449660e15fa10ea6885e2c4987b79f1"
related: []
---

## What happens

DummyERC20 lets a holder sign a call with ECDSA so that a relayer sends it, and accepts it when the signature recovers the holder named in the call. The path is live. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x935faa2fcec6ab81265b301a30467bbc804b43d3#code) requires ecrecover to return the named user, then runs the signed call as that user.
- [transfer and approve](https://etherscan.io/address/0x935faa2fcec6ab81265b301a30467bbc804b43d3#code) act for the direct caller, so each relayed act stays open by a plain call.
- The [code](https://etherscan.io/address/0x935faa2fcec6ab81265b301a30467bbc804b43d3#code) has no owner and no ERC-1271 call; the signed path checks the signer, the user's nonce and the inner call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 31-65) hashes {nonce: nonces[userAddress], from: userAddress, functionSignature} with the EIP-712 domain set in the constructor; verify (lines 87-103) requires userAddress to be nonzero and to equal ecrecover of that hash. On a match it bumps the user's nonce (line 50) and calls the contract itself with the call data followed by userAddress (lines 59-60); ContextMixin.msgSender reads that address back when the caller is the contract itself (line 9), else returns msg.sender (line 20). transfer and approve (ERC20.sol, lines 115-116 and 134-135) act for _msgSender, which is the caller in a direct call. The contract inherits only ERC20, NativeMetaTransaction and ContextMixin (lines 10-14): no owner, pause, window or cap guards the path, and it is not a proxy, so nothing can change it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature and the runtime code lacks selector 0x1626ba7e.
- Ruled out: a stored or replaceable signer (PQ-17): the recovered address is compared with the userAddress argument (line 96).
- Ruled out: a fixed gas amount (PQ-14): the built-in ecrecover forwards all gas.
- Ruled out: an own-signature-only exit (PQ-16): transfer and approve are also open by a direct call that acts for msg.sender.
- Ruled out: not in use here: the address is a standalone token with a constructor, not a proxy (EIP-1967 slot empty), and its code is present at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
