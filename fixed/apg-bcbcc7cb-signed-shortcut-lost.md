---
id: apg-bcbcc7cb-signed-shortcut-lost
format: 2
title: Angry Penguins Grotto holders lose signed relay if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops for such a holder; the same actions stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcbcc7cbf50344ed4445512b30897d6bad76f166'
  name: APG
  code: verified
  code_url: https://etherscan.io/address/0xbcbcc7cbf50344ed4445512b30897d6bad76f166#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e1d54ecebffcf57867db510e7fc55a610f952af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 43
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0xbcbcc7cbf50344ed4445512b30897d6bad76f166'
  file: C/Users/Sasha/Desktop/AP_Source/contracts/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay trusts only an address recovered by ecrecover and compares it with the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xbcbcc7cbf50344ed4445512b30897d6bad76f166'
  file: C/Users/Sasha/Desktop/AP_Source/contracts/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature passes, the contract calls itself with the user appended as sender
  for:
  - what
- id: direct-approve
  source: '0xbcbcc7cbf50344ed4445512b30897d6bad76f166'
  file: erc721a/contracts/ERC721A.sol
  line: 227
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender(), which is the caller when called directly
  for:
  - justification
  - what
- id: direct-claim
  source: '0xbcbcc7cbf50344ed4445512b30897d6bad76f166'
  file: C/Users/Sasha/Desktop/AP_Source/contracts/APG.sol
  line: 65
  has: function claimFree() external mintHasStarted {
  says: claimFree is an external function open to any caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcbcc7cb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:99) requires ecrecover==user, no ERC-1271; direct approve/setApprovalForAll/claimFree acts for the caller (ERC721A.sol:227, APG.sol:65)."
  claims: "bac9fa30c9187afd23fabd6a992a67dc5fdd6c0680c16e6689bc7fefa528e121"
related: []
---

## What happens

This NFT contract lets a holder act through a relayer with an ECDSA signature, or by calling directly. A holder whose account takes real code stops being recognised on the signed path only. Direct calls keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbcbcc7cbf50344ed4445512b30897d6bad76f166#code) accepts the call only if ecrecover returns the named user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol) verifies one ECDSA signature by ecrecover against the named user, then calls this contract with the user appended, and _msgSender() takes that user. Relayed functions (claimFree, approve, setApprovalForAll, transfers) are also callable directly by the user. No ERC-1271 path exists, so a holder whose account takes real code cannot sign for a relayer; the direct call remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner-only or ERC-1271 path in the signed function: verify has none (lines 89-105).
- Ruled out: buyThree and buyNine through the relay: the relay call forwards no ETH, so the price check fails; they are direct-only anyway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
