---
id: scaleswaptoken-1fbd3df0-signed-shortcut-lost
format: 2
title: ScaleSwapToken holders lose the gasless relay once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops, and only for a holder whose account takes real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  name: ScaleSwapToken
  code: verified
  code_url: https://etherscan.io/address/0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x460b1dfd89acdfa46e9d06c44870411f0e8f6b29'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; a direct approve or transfer keeps
  working.
evidence_level: source
checks:
- id: meta-recover
  source: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  file: ScaleSwapToken.sol
  lines:
  - 232
  - 239
  has: "signer ==\r\n            ecrecover("
  says: the relay recovers the signer with ecrecover and requires the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-body
  source: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  file: ScaleSwapToken.sol
  lines:
  - 167
  - 175
  has: function executeMetaTransaction(
  says: the relay is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  file: ScaleSwapToken.sol
  lines:
  - 242
  - 250
  has: if (msg.sender == address(this)) {
  says: the appended address becomes the caller only when the contract calls itself
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  file: ScaleSwapToken.sol
  lines:
  - 420
  - 430
  has: function approve(address spender, uint256 amount)
  says: approve acts for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1fbd3df0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ScaleSwapToken relays executeMetaTransaction calls whose ECDSA signature must recover to the
    user the call names, while approve and transfer act for the caller directly. PQ-19 migration notice, severity
    moved from the study''s LOW to INFORMATIONAL. The refuter agreed: a real relayed call succeeded at the block,
    approve is open, and no ERC-1271 selector exists.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction's verify (lines 225-239) requires signer == ecrecover over the meta-transaction hash, and approve acts for _msgSender, so only the relayed path stops."
  claims: "079ca6f4b8ae8a382e87f486a0ef8035310ef53cb19291a9cec837e5b8f0df9e"
related: []
---

## What happens

ScaleSwapToken lets a holder act through a relayed call signed with ECDSA, and the recovered signer must be the user the relay names. A holder whose account takes real code loses that signed path; an EIP-7702 delegation still works, and a direct approve or transfer stays open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6#code) recovers the signer with ecrecover and requires it to be the user address in the call.
- [approve](https://etherscan.io/address/0x1fbd3df007eb8a7477a1eab2c63483dcc24effd6#code) acts for the caller without a signature, so a direct call stays open.

## Reviewer notes

### Mechanism

executeMetaTransaction (ScaleSwapToken.sol line 167) builds the meta-transaction hash and verify (lines 225-239) requires signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), v, r, s). The relayed call runs on this contract with the user address appended, and _msgSender (lines 272-285) returns that address only when msg.sender is the contract itself. approve (lines 420-430) and transfer (lines 390-397) act for _msgSender, so a direct call from the account sets msg.sender itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ecrecover's answer against the named user, with no signature check on that account.
- Ruled out: a function only the relay reaches: approve and transfer are public and act for the caller.
- Ruled out: a fixed amount of gas on the recovery: the call forwards all gas.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
