---
id: servicevoucher-ebe5d811-signed-shortcut-lost
format: 2
title: ServiceVoucher holders whose accounts take real code lose signed transfers
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  name: ServiceVoucher
  code: verified
  code_url: https://etherscan.io/address/0xebe5d81159ad916a2f80c5a85e1473eeab715709#code
  copies: 2
  family: 71ad7c6102619210f0ce73dd2c9633d1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point holders whose accounts take real code to transfer, which needs no signature, instead of signed transfers.
evidence_level: source
checks:
- id: ecdsa
  source: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  file: ServiceVoucher.sol
  line: 436
  has: address signer = ecrecover(
  says: delegateTransferAndCall takes its signer from ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  file: ServiceVoucher.sol
  line: 449
  has: signerAccount.balance = signerAccount.balance.sub(value.add(fee));
  says: the recovered address's balance pays the value and the relayer's fee
  for:
  - evidence-1
  - what
- id: direct
  source: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  file: ServiceVoucher.sol
  lines:
  - 263
  - 267
  has: function transfer(address to, uint256 value) public liquid returns (bool) {
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  file: ServiceVoucher.sol
  line: 432
  has: canDelegate
  says: the signed transfer requires isDelegateEnable
  for:
  - what
- id: setter
  source: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  file: ServiceVoucher.sol
  lines:
  - 593
  - 595
  has: function setDelegate(bool delegate) public onlyFsTKAuthorized {
  says: only an address the authority contract approves can switch signed transfers on
  for:
  - notes
- id: 'off'
  call: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  fn: isDelegateEnable()(bool)
  args: []
  is: false
  says: signed transfers are switched off at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: authority
  storage: '0xebe5d81159ad916a2f80c5a85e1473eeab715709'
  slot: '0x0'
  is: '0x00000000000000000000010088dc3f7554ef092ea5c750cec7dfd31d732a2794'
  says: slot 0 holds the authority contract 0x88dc3f75...
  for:
  - notes
- id: authority-code
  code: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  is: contract
  says: the authority is a contract at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ServiceVoucher (FsTK): delegateTransferAndCall recovers the signer with ecrecover and spends that
    signer''s own balance, while plain transfer needs no signature; setFsTKAuthority swaps the authority contract,
    not a signing key. Moved from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19), INFORMATIONAL.
    Dormant at the block (isDelegateEnable false, totalSupply 0). It stays a candidate on the author''s open question,
    which the refuter could not settle either (its verdict was unsure on exactly this): which addresses the authority
    0x88dc3f75 approves to turn signed transfers back on or mint, and whether any can still act. No corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateTransferAndCall debits the ecrecover signer (ServiceVoucher.sol:436,449); transfer (263) moves the caller's own balance; isDelegateEnable false and supply 0 read at block"
  claims: "f8ff6f3a726f518c151bbfe3b60990c04a2b8a34b019ae51735cfbb68fb24333"
related: []
---

## What happens

This voucher token moves a holder's tokens on an ECDSA-signed transfer that a relayer submits, or on a direct transfer. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Signed transfers are switched off and no tokens exist at the block.

## Evidence

- [delegateTransferAndCall](https://etherscan.io/address/0xebe5d81159ad916a2f80c5a85e1473eeab715709#code) spends the balance of the address ecrecover returns; transfer needs no signature.
- In the [contract](https://etherscan.io/address/0xebe5d81159ad916a2f80c5a85e1473eeab715709#readContract), isDelegateEnable is false and totalSupply is 0.

## Reviewer notes

### Mechanism

delegateTransferAndCall (lines 419-465) requires isLiquid and isDelegateEnable (canDelegate, line 432), recovers the signer with ecrecover over (nonce, fee, to, value, data, delegator) (line 436), requires the signer's nonce and that delegator is zero or the caller (lines 443-446), then debits the recovered address's balance by value plus fee (line 449). transfer (lines 263-271) moves the caller's own balance with no signature. setDelegate (lines 593-595) toggles the signed path and is guarded by onlyFsTKAuthorized (line 124), which asks the external authority contract stored in slot 0 (0x88dc3f7554ef092ea5c750cec7dfd31d732a2794, a contract at the block). mint, consume and transferToken are guarded the same way.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored signer key (the old root issue): the recovered address is never compared with a stored key; setFsTKAuthority replaces an authority contract asked by call, not a signing key (lines 123-141).
- Ruled out: an ERC-1271 path for holders with real code: delegateTransferAndCall has none (lines 419-465).
- Ruled out: a break with nobody migrating: ecrecover is called with all gas by the compiler; no fixed gas amount in the source.
- Ruled out: funds at stake today: totalSupply is 0 and the address holds $0 of ETH and priced tokens at the block.
- Ruled out: onlyFsTKApproved (isApproved) is declared but no function here uses it; any signature check inside the authority contract is that contract's own.

### Questions

- Which addresses does the authority contract 0x88dc3f7554ef092ea5c750cec7dfd31d732a2794 approve for setDelegate and mint on this token, and can any of them still act? Its source is not in the dossier, and the answer needs its logs or code read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
