---
id: land-30d5977e-signed-shortcut-lost
format: 2
title: Land NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for an account with real code; direct calls still work and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  name: Land
  code: verified
  code_url: https://etherscan.io/address/0x30d5977e4c9b159c2d44461868bdc7353c2e425b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c9dc2110240391d4bee41203bdfbd19c279b429'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed signed calls stop once their accounts take real code; direct calls keep working.
evidence_level: source
checks:
- id: exec
  source: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  file: NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction runs only if the named user signed the call
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires the user to equal the ECDSA-recovered address, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  file: ContentMixin.sol
  lines:
  - 21
  - 22
  has: sender = payable(msg.sender);
  says: outside a relayed self-call the acting account is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  file: ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x30d5977e4c9b159c2d44461868bdc7353c2e425b'
  file: ERC721.sol
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the token owner or its operator approve by direct call
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30d5977e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Land NFT: relayed calls run only when ecrecover returns the named user, read back as the sender,
    and direct transfers and approvals stay open. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls run only when ecrecover returns the user (exec, ecdsa); direct transfer and approve stay open (direct, transfer, approve)"
  claims: "7131a91de024649a5595b44e64db0fc396e7e202a6b15096e20d2d59adf25f2c"
related: []
---

## What happens

Land is an NFT contract that runs a relayed call for a holder when that holder signed it with ECDSA. A holder whose account takes real code loses that path; an EIP-7702 delegation keeps it. Transfers and approvals by direct call still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x30d5977e4c9b159c2d44461868bdc7353c2e425b#code) recovers the signer with ecrecover and requires the user named in the call.
- [transferFrom and approve](https://etherscan.io/address/0x30d5977e4c9b159c2d44461868bdc7353c2e425b#code) check the direct caller when no relay is involved.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, address and calldata, and verify (lines 89-105) requires a non-zero signer equal to ecrecover of the EIP-712 hash. It then calls the contract itself with the user's address appended; msgSender (ContentMixin.sol, lines 6-25) reads that address on a self-call and msg.sender otherwise. ERC721Tradable overrides _msgSender with it, so transferFrom, safeTransferFrom, approve, setApprovalForAll and the owner-only setters all take either a relayed signature or a direct call from the same account. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for it; a direct call is unaffected. No pause, window or cap guards the relayed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (NativeMetaTransaction.sol, lines 89-105).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas forwarded, and the scan found no constant gas for the precompile.
- Ruled out: a signature rechecked later: the signature is checked in the same call that uses it.
- Ruled out: an upgrade path: the tool reads no proxy and upgradeable no; the code has no upgrade function in its source.
- Ruled out: mintToken and burnLastToken: they check msg.sender against the logic contract directly and take no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
