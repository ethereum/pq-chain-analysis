---
id: publiclock-f429bb80-signed-shortcut-lost
format: 2
title: Unlock key owners lose the signed cancel when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A key owner whose account takes real code loses the signed cancel; the direct cancel refunds by a
  2,300-gas transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  name: PublicLock
  code: verified
  code_url: https://etherscan.io/address/0xf429bb8044bf4b21c65e3ec459eb3010197c6f82#code
  copies: 122
  family: 77c073c106b2fd6cc03e4a0653ad9e66
  upgradeable: 'no'
  admin: '0xc0f32eba9a4192d93209e83e03b95be7f81036d7'
value:
  usd: 1802
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Cancel with cancelAndRefund from the owner's account, not a signed cancel, and check its new code accepts
  a 2,300-gas transfer.
evidence_level: source
checks:
- id: recover
  source: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  file: PublicLock.sol
  lines:
  - 2031
  - 2036
  has: ECDSA.recover(
  says: cancelAndRefundFor requires the ECDSA-recovered address to equal _keyOwner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  file: PublicLock.sol
  line: 1952
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: direct
  source: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  file: PublicLock.sol
  lines:
  - 2014
  - 2017
  has: _cancelAndRefund(msg.sender);
  says: cancelAndRefund cancels the caller's own key with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-sender
  source: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  file: PublicLock.sol
  line: 2129
  has: _transfer(msg.sender, refund);
  says: the refund is paid to msg.sender
  for:
  - what
- id: transfer-2300
  source: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  file: PublicLock.sol
  line: 532
  has: address(uint160(_to)).transfer(_amount);
  says: an ether refund is a 2,300-gas transfer
  for:
  - action
  - justification
  - what
- id: ether-lock
  call: '0xf429bb8044bf4b21c65e3ec459eb3010197c6f82'
  fn: tokenAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: this lock is priced in ether
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f429bb80, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification/action: cancelAndRefund pays msg.sender by address.transfer (2,300 gas,
    lines 2129 and 532) on an ether lock; a migrated owner whose code does not accept it cannot cancel by the direct
    route either, so the card must say ''unless the new code accepts a 2,300-gas transfer''.; impact: liveness should
    be funds-locked under the registry rule for a 2,300-gas-only ETH exit. (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unlock PublicLock (verified): cancelAndRefundFor requires the ECDSA-recovered address to equal the
    key owner, no ERC-1271, cancelAndRefund by the owner''s own account stays open. The refuter objected that the
    direct cancel refunds an ether lock by address.transfer (2,300 gas, PublicLock.sol 2129 and 532; tokenAddress()
    is zero), so impact is funds-locked under the registry rule and the card must say the new code may refuse the
    transfer: I changed impact, What happens, justification and action and added the refuter''s three checks. INFORMATIONAL
    PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cancelAndRefundFor needs ECDSA.recover==_keyOwner (PublicLock.sol:2031-2036), no 1271; direct cancelAndRefund (2014) remains with 2300-gas transfer (532); checks ok."
  claims: "decf7c54a717a019ff0d91ed718e4cf1da3a1e0b9ceb8307b517242ab02afd9e"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The key owner can send the transaction and have its wallet vouch for the exact approval before its chosen helper calls cancelAndRefundFor. The approval binds that caller (2031–2036, 2105–2106). The helper, not the owner, receives the refund (2129) and can accept the 2,300-gas transfer (532)."
related: []
---

## What happens

A key owner of this Unlock lock can sign an approval that lets another account cancel the key. The lock checks the signature with ECDSA only. A migrated owner loses that route; cancelAndRefund still works, but refunds by a 2,300-gas transfer that new code may refuse.

## Evidence

- [cancelAndRefundFor](https://etherscan.io/address/0xf429bb8044bf4b21c65e3ec459eb3010197c6f82#code) passes only if the ECDSA-recovered address equals the key owner.
- [cancelAndRefund](https://etherscan.io/address/0xf429bb8044bf4b21c65e3ec459eb3010197c6f82#code) cancels the caller's own key with no signature.

## Reviewer notes

### Mechanism

cancelAndRefundFor (lines 2025-2041) recovers the signer of getCancelAndRefundApprovalHash(_keyOwner, msg.sender) with ECDSA.recover (ecrecover, line 1952) and requires it to equal _keyOwner; there is no ERC-1271 branch. It then bumps the owner's nonce and runs _cancelAndRefund(_keyOwner), which pays the refund to msg.sender (the relayer), not the owner. cancelAndRefund (line 2014) runs _cancelAndRefund(msg.sender): same cancel and same refund rules (hasValidKey), refund to the owner. The refund is sent with Solidity transfer (2,300 gas, line 532) in ETH locks; an owner's new code must accept that for the direct path to pay out. incrementNonce (line 2047) voids a pending approval. Impact follows the 2,300-gas rule (the lock is priced in ether and refunds by address.transfer to msg.sender): funds-locked unless the new code accepts it; the refuter objected to liveness.

### Checks

- Header facts: this address alone, at block 26,438,999; 122 addresses run this code.
- Ruled out: ERC-1271 fallback for owners with code: the check at lines 2031-2036 has none.
- Ruled out: A lock manager path that replaces the signer: the signer is the key owner, set by no function.
- Ruled out: Another direct path: cancelAndRefund is the same act, open to any key owner by a direct call.
- Ruled out: Refund goes to the relayer on the signed path, so the owner loses no funds when it closes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
