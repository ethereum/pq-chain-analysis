---
id: hapeteens721a-7c89587b-signed-shortcut-lost
format: 2
title: HAPE TEENS holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path breaks, and only for a holder that moves to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  name: HapeTeens721A
  code: verified
  code_url: https://etherscan.io/address/0x7c89587bfbb13ef941b8d2667abfa84c00dea358#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb940f841019a7052a1f3f38846c06d88795cb9dc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders to transfer and approve by direct call, not relayed meta-transactions, once their accounts
  take real code.
evidence_level: source
checks:
- id: verify
  source: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  file: HapeTeens721A.sol
  lines:
  - 1635
  - 1636
  has: signer ==
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  file: HapeTeens721A.sol
  lines:
  - 1598
  - 1600
  has: address(this).call(
  says: after the signature matches, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  file: HapeTeens721A.sol
  line: 1914
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user for a relayed call and msg.sender otherwise
  for:
  - action
  - justification
  - what
- id: direct
  source: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  file: HapeTeens721A.sol
  line: 1227
  has: if (msg.sender == address(this)) {
  says: only a call from the contract itself reads the appended user; a direct call uses msg.sender
  for:
  - action
  - justification
  - what
- id: transfer-auth
  source: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  file: HapeTeens721A.sol
  line: 1034
  has: bool isApprovedOrOwner = (_msgSender() == from ||
  says: a transfer is allowed for the token's holder or someone it approved
  for:
  - whose
- id: paused
  call: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  fn: mintActive()(bool)
  is: false
  says: minting is paused at the block
  for:
  - what
- id: supply
  call: '0x7c89587bfbb13ef941b8d2667abfa84c00dea358'
  fn: totalSupply()(uint256)
  is: 197
  says: 197 tokens exist at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c89587b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HAPE TEENS (ERC721A): executeMetaTransaction (lines 1626-1643) checks the relayed signature with
    ecrecover only, no ERC-1271 path; direct transfers and approvals use msg.sender and keep working. A holder whose
    account takes real code loses only relayed calls. Re-rated LOW to INFORMATIONAL PQ-19. Minting is off (197 tokens),
    the owner is an account without code who can turn it back on. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: executeMetaTransaction verifies with ecrecover and appends the signer as the caller, direct calls use msg.sender, minting is paused with 197 tokens. INFORMATIONAL PQ-19 fits."
  claims: "594b2055b1ff9586b8e79906ec5e222939f54ff488911391b66d99751897c0f1"
related: []
---

## What happens

This NFT collection runs a relayed call on behalf of a user who signed it with ECDSA, and treats that user as the caller. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and direct calls stay open. Minting is paused; 197 tokens exist.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7c89587bfbb13ef941b8d2667abfa84c00dea358#code) requires the named user to equal the address ecrecover returns, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1570-1604) builds a MetaTransaction from the user's nonce, verify (lines 1626-1643) requires userAddress to equal ecrecover of the EIP-712 hash, the nonce is increased, and address(this).call runs functionSignature with userAddress appended. _msgSender is overridden (line 1914) to ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself (line 1227) and msg.sender otherwise. So transferFrom, approve, setApprovalForAll and owner functions accept the signer as caller through the relay, and the same functions are open to a direct call from the holder (approval check at line 1034 uses _msgSender, which is msg.sender for a direct call).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: verify has none (lines 1626-1643).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas forwarded, and the dossier lists no replay that fails.
- Ruled out: a rechecked signature held by another party: the signature is used in the same call that checks it.
- Ruled out: a locked asset: the address holds no ETH at the block, and every relayed act is also a direct call; mint is not reachable through the relay at all (callerIsUser requires tx.origin == msg.sender).
- Ruled out: the owner: an account without code at the block, which calls its functions directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
