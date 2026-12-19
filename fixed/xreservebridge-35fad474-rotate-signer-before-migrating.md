---
id: xreservebridge-35fad474-rotate-signer-before-migrating
format: 2
title: XReserve bridge signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits stop only if the signer's account moves to real code; the owner can set a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35fad4746a20229c8c833103643401df0c8121ca'
  name: XReserveBridge
  code: verified
  code_url: https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x35fad4746a20229c8c833103643401df0c8121ca'
  file: contracts/XReserveBridge.sol
  line: 79
  has: if (_signerAddress != ECDSA.recover(hash, signature)) {
  says: the deposit is refused unless the ECDSA-recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x35fad4746a20229c8c833103643401df0c8121ca'
  file: contracts/XReserveBridge.sol
  lines:
  - 87
  - 92
  has: IXReserve(_xReserveContract).depositToRemote(
  says: the user's tokens are pulled and deposited to the xReserve contract after the signature check
  for:
  - what
- id: rotate
  source: '0x35fad4746a20229c8c833103643401df0c8121ca'
  file: contracts/XReserveBridge.sol
  lines:
  - 151
  - 154
  has: function setSignerAddress(address signerAddress_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x35fad4746a20229c8c833103643401df0c8121ca'
  fn: owner()(address)
  is: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x35fad4746a20229c8c833103643401df0c8121ca'
  fn: getSignerAddress()(address)
  is: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
  says: the stored signer is the owner's account
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
  is: 483
  says: the signer and owner account has sent 483 transactions
  for:
  - notes
- id: paused
  call: '0x35fad4746a20229c8c833103643401df0c8121ca'
  fn: paused()(bool)
  is: false
  says: deposits are not paused
  for:
  - notes
- id: pool
  call: '0x35fad4746a20229c8c833103643401df0c8121ca'
  fn: getCommissionPoolAmount(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 64800
  says: the USDC commission pool kept for the operator
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35fad4746a20229c8c833103643401df0c8121ca'
  is: 64800
  says: the USDC held equals the commission pool
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-35fad474, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xReserve bridge entry, used alone and not paused: fundsInXReserve accepts a USDC deposit only
    when ECDSA recovers the one stored signer key, with no ERC-1271 path; deposits pass straight to xReserve in
    the same call. A signer whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL,
    re-rated from LOW: the owner, the same live account, replaces the key with setSignerAddress first. The 64,800
    USDC units held are the operator''s commission pool. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover must equal stored signer, not paused, owner (same live account) can replace it; held USDC is the commission pool. INFORMATIONAL PQ-17 fits."
  claims: "b66b83409f11d4f327b70f0ad2a64893a2fbbba4a7dc107bb68fd17df446e5d2"
related: []
---

## What happens

This bridge sends a user's USDC deposit on to xReserve only with a signature from one stored signer key, checked with ECDSA. If that signer's account takes real code, every deposit is refused; an EIP-7702 delegation keeps working. The owner, today the same account, can replace the key.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code) reverts unless the recovered address equals the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

fundsInXReserve (XReserveBridge.sol, lines 67-112) hashes the deposit parameters with the sender, this address and the chain id (lines 114-137), recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all remaining gas, and reverts with InvalidSignature unless it equals _signerAddress (line 79). It then pulls the user's tokens, keeps the commission in _commissionPools and deposits the rest to the xReserve contract. setSignerAddress (lines 151-154) is onlyOwner. At the block the signer and the owner are both 0x407de7fb7a42d6856ae16650be02036bb63fc16b, an account without code and nonce 483. The owner's setter is a direct call, so the owner can rotate the key even after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: fundsInXReserve has none (lines 67-112), and no function deposits without the signature.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin with all gas (ECDSA.sol line 142).
- Ruled out: proxies or copies: the address is not a proxy, and no proxy or copy runs this code in the study's tables; it runs alone.
- Ruled out: a paused or retired contract: paused() is false at the block, and the commission pool holds 64,800 USDC units, so deposits have gone through.
- Ruled out: user funds at stake: the USDC held equals the commission pool exactly (64,800 units); the commission collector withdraws it by a direct call, without a signature (lines 184-189).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
