---
id: swap-4572f255-signed-shortcut-lost
format: 2
title: Swap makers lose signed orders if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a maker whose account takes real code; the maker can still authorize a sender directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x4572f2554421bd64bef1c22c8a81840e8d496bea"
  name: "Swap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4572f2554421bd64bef1c22c8a81840e8d496bea#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell makers to authorize a delegate signer or sender with authorizeSigner or authorizeSender before their account takes real code.
evidence_level: source
checks:
- id: swap-sig
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  line: 1911
  has: require(isValid(order, _domainSeparator),
  says: swap() settles an order with a signature only if the signature is valid
  for:
  - what
  - evidence-1
- id: isvalid
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  line: 2079
  has: return order.signature.signatory == ecrecover(
  says: the order signature is valid only when ecrecover returns the order's signatory
  for:
  - what
  - evidence-1
  - justification
- id: nosig
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  line: 1901
  has: require(isSignerAuthorized(order.signer.wallet, msg.sender),
  says: with no signature (v = 0), swap() needs only a caller the maker authorized
  for:
  - what
  - evidence-2
  - justification
  - action
- id: authsigner
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  line: 2012
  has: signerAuthorizations[msg.sender][authorizedSigner] = true;
  says: the maker authorizes a delegate by a direct call to authorizeSigner
  for:
  - evidence-2
  - action
- id: no1271
  selector: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so a maker with code is not asked another way
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
sources:
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

AirSwap's Swap settles a trade when the maker's signature recovers to the order's signatory, or when the caller is the maker or a sender the maker authorized. A maker whose account takes real code no longer recovers, so its signed orders stop; the authorized path stays.

## Evidence

- [Swap.sol](https://sourcify.dev/#/lookup/0x4572f2554421bd64bef1c22c8a81840e8d496bea) accepts a signed order only when ecrecover returns the order's signatory.
- With no signature, [the same swap()](https://sourcify.dev/#/lookup/0x4572f2554421bd64bef1c22c8a81840e8d496bea) needs only a caller the maker authorized through authorizeSigner.

## Reviewer notes

### Mechanism

swap() (Swap.sol 1863) checks expiry and the maker's nonce, then, when the order carries a signature, requires the signatory to be the maker or a signer the maker authorized and isValid to pass (1906-1913). isValid recovers an EIP-712 or eth_sign digest with ecrecover and compares it with the signatory (2074-2100); the code has no ERC-1271 path. With v = 0 the order needs no signature: the caller must be the maker or a sender the maker authorized (1895-1902, isSignerAuthorized 2061-2067), set by the maker's direct call to authorizeSigner (2007-2016). Under EIP-8151 a maker whose account has real code recovers nothing, so its signed orders fail; the direct and delegated paths remain.

Pattern: PQ-19, a signed shortcut beside a direct path for the same act. Not PQ-21, because the direct path exists; not PQ-17, because no key is stored and each order names its own signatory. The amended text covers it: the maker's wallet can vouch in the taker's transaction, or the maker authorizes a delegate by a direct call. So once another reader confirms it, this entry belongs in fixed/.

### Checks

- eth_getCode at block 26,438,999: 8,249 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0x4572f2554421bd64bef1c22c8a81840e8d496bea: verified, name Swap
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Found as a live caller of the census family 859af16b183a, whose removed row (AirSwap's PreSwapChecker) is other, view-only code (#4097).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-20: judged from the verified source (#4097); a candidate, as its finder filed it.
