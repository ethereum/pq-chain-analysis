---
id: ape-5a817e0d-signed-shortcut-lost
format: 2
title: Radioactive Ape holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder that moves to real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  name: Ape
  code: verified
  code_url: https://etherscan.io/address/0x5a817e0db5712ababd75c6037bf5c83d87c79d19#code
  copies: 1
  upgradeable: 'no'
  admin: '0x050f30bd067ac136b471ed7cb7e7be05ca11d779'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Tell holders to transfer and approve by direct call, not relayed signatures, once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify accepts the signature only when ecrecover returns the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is treated as coming from the appended user
  for:
  - what
- id: direct
  source: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts a direct call from the owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no1271
  bytecode: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271oz
  bytecode: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
- id: supply
  call: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  fn: totalSupply()(uint256)
  args: []
  is: '3333'
  says: 3,333 tokens exist, each held by its own holder
  for:
  - whose
- id: no-proxy
  storage: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: public-closed
  call: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  fn: salePublicIsActive()(bool)
  args: []
  is: 'false'
  says: the public sale is closed at the block
  for:
  - notes
- id: wl-closed
  call: '0x5a817e0db5712ababd75c6037bf5c83d87c79d19'
  fn: saleWhitelistIsActive()(bool)
  args: []
  is: 'false'
  says: the whitelist sale is closed at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a817e0d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Radioactive Ape (verified Ape): executeMetaTransaction relays only when ecrecover returns the
    named user (NativeMetaTransaction.sol 46-49, 97-104), with no ERC-1271 selector in either form; transferFrom,
    approve and setApprovalForAll stay direct. Sales closed, 3,333 tokens, not a proxy, owner a Safe. Migration
    notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.sol:98-99 requires ecrecover==user, :61-62 relays as user; ERC721.sol:158 takes direct calls; no 1626ba7e/0b135d3f; sales closed as stated"
  claims: "c249102d41f496e3e8e37862363fcf7984ce3147fba20ac21e91c70b000847ff"
related: []
---

## What happens

This NFT contract runs a holder's transfer or approval for a relayer when ECDSA recovers that holder from the signed call. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5a817e0db5712ababd75c6037bf5c83d87c79d19#code) requires that ECDSA recovers the named user, then calls the contract on that user's behalf.
- [transferFrom](https://etherscan.io/address/0x5a817e0db5712ababd75c6037bf5c83d87c79d19#code) accepts a direct call from the token's owner or an approved operator, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash of (nonce, from, functionSignature), requires in verify (lines 89-105) that ecrecover returns the named userAddress, then calls address(this) with the function data and userAddress appended (lines 61-63). ContextMixin.msgSender (lines 11-22) reads that appended address as the sender when the caller is the contract itself, and ERC721Tradable overrides _msgSender with it, so ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll, and the owner's onlyOwner functions, run for the signer. Each of these functions also takes a direct call from the account itself. The mint functions read msg.sender directly, not _msgSender. At the block both sales are closed (salePublicIsActive and saleWhitelistIsActive false) and 3,333 tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code has neither 0x1626ba7e nor the shifted 0x0b135d3f, and verify compares only the ecrecover result.
- Ruled out: a proxy or a copy: the EIP-1967 implementation slot is empty, and the dossier lists no copies.
- Ruled out: a failure with nobody migrating: ecrecover is called with all gas available (no fixed gas amount), and the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
