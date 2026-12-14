---
id: farmerapes-1b0870b3-signed-shortcut-lost
format: 2
title: Farmer Apes holders moving to real code lose signed meta-transactions
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a holder whose account takes real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  name: FarmerApes
  code: verified
  code_url: https://etherscan.io/address/0x1b0870b307406e17dd85c2c5e742ab55f008e7e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05cf3a9fb902c2b1168c1ac3f9ffc0ceda5f5f98'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell holders to approve and transfer their apes by direct call before moving their accounts to real code.
evidence_level: source
checks:
- id: verify
  source: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  file: NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: "signer ==\n            ecrecover("
  says: verify requires the ECDSA-recovered address to equal the named user, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  file: NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  file: FarmerApes.sol
  lines:
  - 418
  - 420
  has: return ContextMixin.msgSender();
  says: _msgSender returns the appended user address on a relayed call
  for:
  - what
- id: transfer-direct
  source: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  file: ERC721.sol
  lines:
  - 207
  - 218
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved caller move it, relayed or by direct call
  for:
  - action
  - justification
  - what
  - whose
- id: approve-direct
  source: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  file: ERC721.sol
  lines:
  - 180
  - 189
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records an approval for the caller, relayed or direct
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1b0870b307406e17dd85c2c5e742ab55f008e7e6'
  fn: totalSupply()(uint256)
  is: '535'
  says: 535 Farmer Apes exist at the block, held by their owners
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b0870b3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FarmerApes: executeMetaTransaction recovers the holder with ecrecover only (NativeMetaTransaction
    97-105), no ERC-1271; approve, setApprovalForAll and transfers stay direct. PQ-19 notice, INFORMATIONAL (was
    LOW). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ecrecover == userAddress (NativeMetaTransaction.sol 97-105); direct transfer and approve stay; checks pass"
  claims: "cb5ff97ce4ffc9fcb5b6a2e28e4020acde6e375f4eca11277447c4acc06c0cdf"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction 97-105) is ecrecover only; transferFrom/setApprovalForAll use _msgSender so direct calls remain; 535 supply, no ETH"
  claims: "cb5ff97ce4ffc9fcb5b6a2e28e4020acde6e375f4eca11277447c4acc06c0cdf"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction 97-105) is ecrecover only and the verified source holds no ERC-1271; direct transferFrom and setApprovalForAll act as msg.sender; 535 apes at the block"
  claims: "cb5ff97ce4ffc9fcb5b6a2e28e4020acde6e375f4eca11277447c4acc06c0cdf"
related: []
---

## What happens

Farmer Apes, an NFT collection of 535 tokens, runs a call for a user who signed it with ECDSA and names that user as the caller. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working, and direct approvals and transfers still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1b0870b307406e17dd85c2c5e742ab55f008e7e6#code) requires ecrecover of the signed request to equal the named user, then calls itself on that user's behalf.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds a MetaTransaction from the user's nonce, the named userAddress and the call data, and verify (lines 90-106) requires ecrecover of the EIP-712 hash to equal userAddress. It then calls the contract itself with the user's address appended. ContextMixin.msgSender (ContentMixin.sol, lines 6-21) returns that appended address when the caller is the contract, and FarmerApes overrides _msgSender with it (line 418-420). ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom check _msgSender, so a holder can approve or transfer apes by signature; Ownable's onlyOwner also uses _msgSender, so the owner can relay its own functions. The sale and claim functions use msg.sender and gain nothing from the relay. Under EIP-8151 the recovery returns nothing for an account with real code, so verify fails for it; the same holder still calls approve, setApprovalForAll and transferFrom directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (NativeMetaTransaction.sol, lines 90-106).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; no replay or recovery of this address is listed in the dossier.
- Ruled out: a proxy or copies: no EIP-1967 implementation, no copies and no dependents in the dossier; the address holds no ETH or priced tokens.
- Ruled out: a signature another party holds and acts on later: each request is checked and executed in the same call and its nonce is spent, so nothing is rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
