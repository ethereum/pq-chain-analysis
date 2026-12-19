---
id: smarttoken-f78df34a-signed-shortcut-lost
format: 2
title: SAT token's signed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed transfers stop for a holder with real code; direct transfers still work and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  name: SmartToken
  code: verified
  code_url: https://etherscan.io/address/0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before turning signed transfers on, tell holders whose accounts take real code to use transfer directly.
evidence_level: source
checks:
- id: recover
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  line: 464
  has: address signer = ecrecover(
  says: delegateTransferAndCall recovers the signer of the transfer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonce-check
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  lines:
  - 471
  - 474
  has: nonce == signerAccount.nonce
  says: the recovered signer must match its own stored nonce; no code or ERC-1271 check follows
  for:
  - evidence-1
  - what
- id: debit
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  line: 477
  has: signerAccount.balance = signerAccount.balance.sub(value.add(fee));
  says: the signer's balance pays the value and the sender's fee
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  line: 291
  has: function transfer(address to, uint256 value) public liquid returns (bool) {
  says: a holder can transfer its balance by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: delegate-off
  call: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  fn: isDelegateEnable()(bool)
  is: false
  says: signed transfers are switched off at the block
  for:
  - evidence-2
  - what
- id: set-delegate
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  line: 601
  has: function setDelegate(bool delegate) public onlyIssuer {
  says: the issuer can switch signed transfers on
  for:
  - action
  - evidence-2
  - what
- id: only-issuer
  source: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  file: SmartToken.sol
  line: 150
  has: require(issuer == msg.sender);
  says: onlyIssuer admits only the issuer as caller
  for:
  - evidence-2
  - what
- id: issuer
  call: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  fn: issuer()(address)
  is: '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  says: the issuer at the block
  for:
  - evidence-2
  - what
- id: issuer-eoa
  code: '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  is: empty
  says: the issuer is an account without code
  for:
  - what
- id: issuer-nonce
  nonce: '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  min: 56
  says: the issuer has sent transactions, so its key is live
  for:
  - what
- id: issuer-holds
  call: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  is: '20180627000000000000000000'
  says: the issuer's balance
  for:
  - what
- id: supply
  call: '0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81'
  fn: totalSupply()(uint256)
  is: '20180627000000000000000000'
  says: the total supply equals the issuer's balance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f78df34a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SmartToken''s only ecrecover is the holder-signed delegateTransferAndCall; direct transfer does
    the same for the caller, so this is a signed shortcut holders lose (PQ-19 INFORMATIONAL), not a stored key to
    rotate; setIssuer and the issuer checks use msg.sender, and FsTKAuthority is a separate contract. Signed transfers
    are off at the block (isDelegateEnable false); the issuer (a live account that holds the whole supply) can turn
    them on with setDelegate. FsTKAuthority 0x88dc3f75 is its own row. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateTransferAndCall recovers via ecrecover and debits the signer (464-477); transfer (291) stays direct; isDelegateEnable false, setDelegate onlyIssuer, issuer live EOA"
  claims: "70d999b22907c9bc5fe71ecb25c9028e040872591db20c396ad85dc3c114df74"
related: []
---

## What happens

Holders can sign a transfer that another account sends for a fee, or transfer directly. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Signed transfers are off; the issuer, holding the whole supply, can turn them on.

## Evidence

- [delegateTransferAndCall](https://etherscan.io/address/0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81#code) recovers the signer with ecrecover and debits that signer's balance; it asks no account code.
- [isDelegateEnable](https://etherscan.io/address/0xf78df34a4eff59cff1d7fdc8e323a1da0a0dda81#readContract) is false; setDelegate, callable only by the issuer, turns signed transfers on.

## Reviewer notes

### Mechanism

delegateTransferAndCall (lines 447-493) is gated by liquid and canDelegate. It recovers the signer with ecrecover over (nonce, fee, to, value, data, delegator) at line 464, requires the signer's stored nonce and that delegator is zero or the caller (471-474), then debits value plus fee from the signer's balance (477) and pays the recipient and the caller. Under EIP-8151 a signer with real code recovers nothing, so the signed path stops for that holder; transfer (291) and transferAndCall (416) move the same balance by a direct call. canDelegate reads isDelegateEnable, which is false at the block; setDelegate (601) is onlyIssuer (150), and the issuer is an EOA with 56 transactions that holds the whole supply. The old row read setIssuer and setFsTKAuthority as signer rotation: setIssuer and confirmSetIssuer check msg.sender (161-169), and the authority is an external contract asked by call, so no stored key is compared with a recovered address here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer that can be rotated (the old root issue): the only ecrecover is in delegateTransferAndCall and it is compared with no stored key; issuer checks compare msg.sender (lines 150, 166).
- Ruled out: an ERC-1271 or code-size path for signers with code: lines 464-475 have none.
- Ruled out: a path closed for good: isDelegateEnable is false, but setDelegate lets the issuer, a live EOA, turn it on.
- Ruled out: a break with nobody migrating: the ecrecover is a Solidity builtin that forwards all available gas, with no fixed amount.
- Ruled out: the FsTKAuthority contract at 0x88dc3f7554ef092ea5c750cec7dfd31d732a2794 (slot 0) may check signatures in isApproved for setMetadata and setLiquid; that is that contract's own code, not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
