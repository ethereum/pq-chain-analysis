---
id: maskhumanv2-6d77496b-signed-shortcut-lost
format: 2
title: MaskHuman NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls need the user's ECDSA signature; the same functions stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  name: MaskhumanV2
  code: verified
  code_url: https://etherscan.io/address/0x6d77496b7c143d183157e8b979e47a0a0180e86b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32f4b63a46c1d12ad82cabc778d75abf9889821a'
value:
  usd: 953
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send transfers and approvals directly from the account, not as signed relayed calls, once it takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  lines:
  - 1615
  - 1618
  has: signer ==
  says: verify requires ecrecover to return the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 1552
  has: function executeMetaTransaction(
  says: the public relay entry point
  for:
  - evidence-1
  - what
- id: relay
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  lines:
  - 1580
  - 1581
  has: address(this).call(
  says: the relay calls the contract's own function with the user's address appended
  for:
  - action
  - justification
  - what
- id: sender
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 1406
  has: if (msg.sender == address(this)) {
  says: the appended address is used only for self-calls; otherwise the sender is msg.sender
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 683
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom is open to the owner calling directly
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d77496b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MaskhumanV2 (verified): relayed calls (executeMetaTransaction) check the holder only with plain
    ecrecover (no ERC-1271); holders can still transfer and approve directly. Re-rated from LOW to INFORMATIONAL
    PQ-19. The presale signer is this address''s separate rotate-signer row. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms executeMetaTransaction requires raw ecrecover to equal userAddress (no ERC-1271) and that every relayed act (transfer, approve, setApprovalForAll, owner functions) stays open by a direct call through _msgSender; PQ-19 migration-notice, INFORMATIONAL, liveness and the action follow the rules."
  claims: "6ea3154346bd719902157d6b3cfc0fef7358cc093a630f31dbe79572484bb1c7"
related: []
---

## What happens

This MaskHuman NFT contract runs any of its own functions for a user who signs a relayed call with ECDSA. A user whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The user can still call transfers and approvals directly, so nothing is locked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6d77496b7c143d183157e8b979e47a0a0180e86b#code) recovers the signer with ecrecover and requires it to be the user named in the call.

## Reviewer notes

### Mechanism

executeMetaTransaction (line 1552) builds the EIP-712 meta-transaction with the user's nonce, verify (lines 1608-1622) requires ecrecover to return the userAddress argument, then calls address(this) with the function data and userAddress appended (line 1580). ContextMixin.msgSender (line 1406) reads that appended address when msg.sender is the contract itself; _msgSender (line 1702) uses it. Every relayed function (transferFrom, approve, setApprovalForAll) checks _msgSender, which is msg.sender on a direct call, so the holder keeps the act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verify compares the raw ecrecover output with the user and has no code check or isValidSignature (lines 1608-1622).
- Ruled out: Fixed gas: ecrecover is a Solidity built-in call with all gas.
- Ruled out: presaleBuy checks a separate stored signer (_signerAddress, settable by the owner via setSignerAddress); that is another issue (a stored signer to rotate) and is not part of this card.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
