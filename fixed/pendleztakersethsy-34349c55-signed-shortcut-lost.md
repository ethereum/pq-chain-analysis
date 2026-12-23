---
id: pendleztakersethsy-34349c55-signed-shortcut-lost
format: 2
title: Pendle Zircuit rsETH SY holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account has real code still calls approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34349c5569e7b846c3558961552d2202760a9789'
  name: PendleZtakeRsETHSY
  code: verified
  code_url: https://etherscan.io/address/0x6e3f84a3a03723315187a56cfdbb8af23a3e1554#code
  proxy_of: '0x6e3f84a3a03723315187a56cfdbb8af23a3e1554'
  copies: 2
  family: da31b26f1fcf77caa896857c7f50a7e8
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 55
  basis: held
activity:
  txs_90d: 324
impact: liveness
action: Tell holders that permit fails once their account takes real code, and that approve keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x6e3f84a3a03723315187a56cfdbb8af23a3e1554'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6e3f84a3a03723315187a56cfdbb8af23a3e1554'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x34349c5569e7b846c3558961552d2202760a9789'
  fn: totalSupply()(uint256)
  is: '26119759894152611820'
  says: the token has supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34349c55-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (PendleERC20PermitUpg, lines 36-55) builds the EIP-712 hash, recovers the signer with
    ECDSA.recover and requires signer == owner before _approve. approve (PendleERC20Upg, lines 144-148) sets the
    same allowance for msg.sender with no signature. INFORMATIONAL PQ-19 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers the signer by ECDSA only and requires signer == owner, while approve stays open by direct call, so PQ-19 INFORMATIONAL migration-notice fits the rules; checks pass and the header facts match the node."
  claims: "a833a656ab60b21d1d3656db0f17e0267c5746534505ee7fd97834c6cc1c9e18"
related: []
---

## What happens

This Pendle yield token lets a holder approve a spender with an ECDSA permit signature, and also by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6e3f84a3a03723315187a56cfdbb8af23a3e1554#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 fallback.

## Reviewer notes

### Mechanism

permit (PendleERC20PermitUpg, lines 36-55) builds the EIP-712 hash, recovers the signer with ECDSA.recover and requires signer == owner before _approve. approve (PendleERC20Upg, lines 144-148) sets the same allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 51-52).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: paused: paused() is false at the block, and the token has supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
