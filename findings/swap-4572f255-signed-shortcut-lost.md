---
id: swap-4572f255-signed-shortcut-lost
format: 2
title: Makers lose signed orders on AirSwap's Swap if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker whose account takes real code; the maker can still authorize a delegate signer directly.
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
action: Tell makers to authorize a delegate signer with authorizeSigner before their account takes real code.
evidence_level: source
checks:
- id: swap-sig
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  lines:
  - 1908
  - 1912
  has: require(isValid(order, _domainSeparator),
  says: swap() with a signature requires the signatory to be authorized by the maker and the signature to be valid
  for:
  - what
  - evidence-1
- id: isvalid
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  lines:
  - 2074
  - 2079
  has: return order.signature.signatory == ecrecover(
  says: the order signature is valid only when ecrecover returns the order's signatory
  for:
  - what
  - evidence-1
  - justification
- id: nosig
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  lines:
  - 1896
  - 1902
  has: require(isSignerAuthorized(order.signer.wallet, msg.sender),
  says: with no signature (v = 0), swap() requires the caller to be authorized on the signer side
  for:
  - what
  - evidence-2
  - justification
  - action
- id: is-signer-auth
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  lines:
  - 2061
  - 2066
  has: "return ((authorizer == delegate) ||"
  says: isSignerAuthorized accepts the maker itself or a delegate the maker authorized
  for:
  - what
  - evidence-2
  - justification
  - action
- id: authsigner
  source: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  file: Swap.sol
  lines:
  - 2007
  - 2012
  has: signerAuthorizations[msg.sender][authorizedSigner] = true;
  says: the maker authorizes a delegate signer by a direct call to authorizeSigner
  for:
  - what
  - evidence-2
  - justification
  - action
- id: no1271
  selector: '0x4572f2554421bd64bef1c22c8a81840e8d496bea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so a maker with code is not asked another way
  for:
  - what
  - evidence-1
  - justification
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
reviews:
- who: "skylenet:T-01a29634-496c-75e5-a034-31ba47e729d3, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap() needs ecrecover to return the signatory (1908-1912, 2074-2079); with v=0 the maker or an authorized signer suffices (1896-1902, 2007-2015); no ERC-1271, $0 held, path live."
  claims: "bfbe14ac535a5ee16ae035e47199ac6502efd08f2f2b04409eb0df209f8dba98"
related: []
---

## What happens

AirSwap's Swap settles an order when the maker's signature recovers to the order's signatory, or, with no signature, when the caller is the maker or a signer the maker authorized. A maker whose account takes real code no longer recovers, so its signed orders stop; the authorized path stays.

## Evidence

- [Swap.sol](https://sourcify.dev/#/lookup/0x4572f2554421bd64bef1c22c8a81840e8d496bea) accepts a signed order only when ecrecover returns the order's signatory.
- With no signature, [the same swap()](https://sourcify.dev/#/lookup/0x4572f2554421bd64bef1c22c8a81840e8d496bea) accepts the maker or a caller the maker authorized through authorizeSigner.

## Reviewer notes

### Mechanism

swap() (Swap.sol 1863) checks the order's expiry and the maker's nonce, then, when the order carries a signature, requires the signatory to be the maker or a signer the maker authorized and isValid to pass (1908-1912). isValid recovers an EIP-712 or eth_sign digest with ecrecover and compares it with the signatory (2074-2100); the code has no ERC-1271 path. With v = 0 the order needs no signature: the caller must be the maker or a signer the maker authorized (1896-1902, isSignerAuthorized 2061-2067), set by the maker's direct call to authorizeSigner (2007-2015). Under EIP-8151 a maker whose account has real code recovers nothing, so its own signed orders fail; the direct and delegated paths remain. The signed path is live at the block: swap() has no pause, global expiry, cap or admin; its guards are the order's own expiry and nonce (the maker sets or cancels them) and the maker's authorization.

Pattern: PQ-19, a signed shortcut beside a direct path for the same act. Not PQ-21, because the direct path exists; not PQ-17, because no key is stored and each order names its own signatory. The amended text covers it: the maker's wallet can vouch in the taker's transaction, or the maker authorizes a delegate signer by a direct call; nothing is locked. The card stays in findings/ without `unfixed` and waits for the sweep to move it to fixed/.

### Checks

- eth_getCode at block 26,438,999: 8,249 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the code's DELEGATECALL is transferToken's call into the registry's transfer handler (2128-2131); no upgrade function; upgradeable left empty
- owner() and admin() at block 26,438,999: no answer; the Swap contract has no owner or admin function, and registry is set only in the constructor (1851-1857)
- Sourcify/Blockscout/Routescan for 0x4572f2554421bd64bef1c22c8a81840e8d496bea: verified, name Swap
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0; value.whose left empty as the contract holds nothing
- signed path's guards read at block 26,438,999: no pause, global expiry or cap in the Swap code; swap() checks only the order's expiry, nonce, minimum nonce, sender and signer authorization, and the signature; cancel, cancelUpTo, authorizeSigner and revokeSigner act only on the caller's own entries
- Found as a live caller of the census family 859af16b183a, whose removed row (AirSwap's PreSwapChecker) is other, view-only code (#4097).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-20: judged from the verified source (#4097); a candidate, as its finder filed it.
- 2026-12-21: confirmed from the verified source and reads at block 26,438,999: the signed path is live, the contract holds $0, and the amended text covers it (the maker's wallet can vouch; authorizeSigner stays open). Moved from triage/ to findings/; waits for the sweep to move it to fixed/.
