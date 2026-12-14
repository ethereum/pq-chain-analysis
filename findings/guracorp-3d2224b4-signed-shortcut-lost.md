---
id: guracorp-3d2224b4-signed-shortcut-lost
format: 2
title: Guracorp NFT holders lose relayed signed calls when accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a holder with real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d2224b431c359b2876858436d3a94db777adec7'
  name: Guracorp
  code: verified
  code_url: https://etherscan.io/address/0x3d2224b431c359b2876858436d3a94db777adec7#code
  copies: 4
  family: 6a6da5eeb85716bcb3e0c065a9c3c029
  upgradeable: 'no'
  admin: '0x7f76ed6da61ce62d5cb5f2ac978f7b2b5160cc11'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to transfer and approve by direct call; their relayed signatures
  stop working.
evidence_level: source
checks:
- id: relay
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  lines:
  - 1506
  - 1507
  has: address(this).call(
  says: executeMetaTransaction calls the contract itself with the user's address appended to the function data
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  lines:
  - 1543
  - 1544
  has: ecrecover(
  says: verify accepts the relayed call only if ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay-sel
  selector: '0x3d2224b431c359b2876858436d3a94db777adec7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call function
  for:
  - what
- id: direct
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  line: 1365
  has: sender = payable(msg.sender);
  says: outside a relayed call the acting holder is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  line: 656
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved caller move a token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused-gate
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  line: 1658
  has: require(paused == false, "Mint isn't running");
  says: the pause flag is checked in mint()
  for:
  - what
- id: paused
  call: '0x3d2224b431c359b2876858436d3a94db777adec7'
  fn: paused()(bool)
  is: false
  says: the pause flag is off
  for:
  - what
- id: sold-out
  call: '0x3d2224b431c359b2876858436d3a94db777adec7'
  fn: currentTokenId()(uint256)
  is: 100
  says: currentTokenId is 100
  for:
  - what
- id: supply
  call: '0x3d2224b431c359b2876858436d3a94db777adec7'
  fn: totalSupply()(uint256)
  is: 100
  says: 100 tokens exist
  for:
  - what
- id: max
  call: '0x3d2224b431c359b2876858436d3a94db777adec7'
  fn: MAX_SUPPLY()(uint256)
  is: 100
  says: MAX_SUPPLY is 100
  for:
  - what
- id: max-gate
  source: '0x3d2224b431c359b2876858436d3a94db777adec7'
  file: contracts/Guracorp.sol
  line: 1661
  has: require(newTokenId <= MAX_SUPPLY, "Sold out");
  says: mint() refuses a token id above MAX_SUPPLY
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d2224b4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: NFT meta-transaction relay is ECDSA-only (no ERC-1271), direct transfer
    and approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c8363b2119cdb06b4183215d08cc644551b55be892fc8e45408e477e81b03d92"
related: []
---

## What happens

Guracorp, a 100-token NFT collection, runs any of its functions for a holder whose ECDSA signature a relayer submits. Nothing pauses this path; the pause flag gates only the sold-out mint. A holder whose account takes real code loses it; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3d2224b431c359b2876858436d3a94db777adec7#code) acts for userAddress only if ecrecover returns it.
- [transferFrom and approvals](https://etherscan.io/address/0x3d2224b431c359b2876858436d3a94db777adec7#code) take the direct caller as the holder.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1478-1512) builds a MetaTransaction from the stored nonce of userAddress, requires verify() to return true, bumps the nonce and calls address(this) with the function data and userAddress appended. verify (lines 1534-1551) rejects a zero signer and compares userAddress with ecrecover of the EIP-712 hash; there is no ERC-1271 branch. ContextMixin.msgSender (lines 1349-1368) returns the appended address only when msg.sender is the contract itself, otherwise msg.sender, so transferFrom, safeTransferFrom, approve and setApprovalForAll work by direct call. The pause flag (false at the block) is read only in mint(), and currentTokenId equals MAX_SUPPLY (100), so public minting is sold out; executeMetaTransaction has no guard beyond signature and nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: verify (lines 1534-1551) compares only with ecrecover.
- Ruled out: a closed path: executeMetaTransaction checks no pause or other flag; paused (false) gates only mint().
- Ruled out: a rated finding: the recovery is a plain Solidity ecrecover with all gas forwarded, and the signature releases nothing another party relies on; no replay is listed for this code.
- Ruled out: a proxy or other code: the code hash read at the block equals the dossier's c183c05c..., upgradeable no.
- Ruled out: copies: the dossier lists 4 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
