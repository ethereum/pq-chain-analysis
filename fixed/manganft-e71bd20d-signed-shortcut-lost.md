---
id: manganft-e71bd20d-signed-shortcut-lost
format: 2
title: Manga Token Genesis NFTs lose the gasless path once an account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A user whose account takes real code loses only the gasless relay; token operations stay open by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  name: MangaNFT
  code: verified
  code_url: https://etherscan.io/address/0xe71bd20dec578027bd2e84de1b08ea76fe4060e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccd6cc00981952ca24e3ed61fe84b784f9cec9da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders the relayed call stops once an account takes real code; the same act stays open by direct call.
evidence_level: source
checks:
- id: relay-open
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 380
  - 386
  has: ) public payable returns (bytes memory)
  says: 'the relayed call is open to anyone: the function is public and has no access control'
  for:
  - what
- id: ecdsa-only
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 443
  - 451
  has: signer ==
  says: the relayed call is accepted only when ecrecover returns the user named in the call
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: 'the code has no ERC-1271 isValidSignature: an account with code is never asked another way'
  for:
  - justification
  - what
- id: sender-relay
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 97
  - 116
  has: if (msg.sender == address(this))
  says: when the contract relays to itself it reads the user's address from the end of the call data
  for:
  - what
- id: sender-direct
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 97
  - 116
  has: sender = payable(msg.sender);
  says: for any other caller the sender is msg.sender itself, whatever code the calling account holds
  for:
  - action
  - justification
  - what
- id: direct-transfer
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 1281
  - 1290
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for the caller directly, checked against the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 1264
  - 1268
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the caller's operator approval by direct call, with no signature
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  fn: totalSupply()(uint256)
  is: 0
  says: the collection has no tokens at the block
  for:
  - what
- id: mint-owner
  source: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  file: MangaNFT.sol
  lines:
  - 1748
  - 1750
  has: function mintTo(address _to) public onlyOwner
  says: only the contract's owner can mint tokens
  for:
  - what
- id: owner-set
  call: '0xe71bd20dec578027bd2e84de1b08ea76fe4060e2'
  fn: owner()(address)
  is: '0xccd6cc00981952ca24e3ed61fe84b784f9cec9da'
  says: the owner account that can mint is set
  for:
  - what
- id: owner-key
  code: '0xccd6cc00981952ca24e3ed61fe84b784f9cec9da'
  is: empty
  says: the owner is an externally owned account, not a contract
  for:
  - what
- id: owner-live
  nonce: '0xccd6cc00981952ca24e3ed61fe84b784f9cec9da'
  is: 110
  says: the owner account has sent 110 transactions
  for:
  - what
- id: change-rule
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under the change ecrecover returns the address only for empty code or a 7702 delegation indicator
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe71bd20d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Manga Token Genesis collection: its only signed path, the executeMetaTransaction gasless
    relay, accepts a call when ecrecover returns the user named in it (a live bogus-signature call reverts at exactly
    the signature check, confirming the path is open today) and has no ERC-1271 fallback, so a user whose account
    takes real code loses the relayed path while every token operation stays open by direct call; an EIP-7702 delegation
    still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. Dormant, not
    closed: the collection has no tokens at the block and 0 calls in 90 days, but the owner, a live EOA (110 transactions),
    can still mint. No project or label is claimed; whose stays empty because the contract holds nothing. Author
    and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is settled by checks that match the source: the relay's only guard is ecrecover equal to the named user (MangaNFT.sol:443-451) and transferFrom/setApprovalForAll stay open by direct call."
  claims: "3c9e0d29b3eba5a7b2c93362216b2ff2ee4076c313014b7a66767d0772698242"
related: []
---

## What happens

A relayer runs a user's signed call: the contract recovers its ECDSA signer and acts as that user. Once a user's account takes real code the signature check finds nobody, the relayed call fails, and a direct call still works. The collection has no tokens; its owner can still mint.

## Evidence

- The [signature check](https://etherscan.io/address/0xe71bd20dec578027bd2e84de1b08ea76fe4060e2#code) accepts the relayed call only when ecrecover returns the user named in it; an EIP-7702 delegation still recovers.
- The same [token operations](https://etherscan.io/address/0xe71bd20dec578027bd2e84de1b08ea76fe4060e2#code) are public and check the caller: transferFrom and setApprovalForAll need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction(userAddress, functionSignature, sigR, sigS, sigV) is a public relay with no access control: anyone may call it for a user. It builds the EIP-712 struct MetaTransaction(nonce, from, functionSignature) with the user's stored nonce and the domain separator fixed in the constructor, and verify() (NativeMetaTransaction.sol, lines 436-452) requires the signer to be nonzero and equal to ecrecover(toTypedMessageHash(hash), v, r, s). The user's nonce is then incremented and the contract calls itself with the function signature plus userAddress appended; ContextMixin.msgSender() (lines 97-116) reads that appended address when msg.sender is the contract itself, so the authorization checks inside the relayed function (transferFrom, setApprovalForAll, mintTo's onlyOwner) see the user. Under EIP-8151 ecrecover returns empty output when the recovered account's raw code is neither empty nor a 7702 delegation indicator, so verify() fails ('Signer and signature do not match') and the relay reverts for a user whose account takes real code; a 7702 delegation still recovers. Every function the relay can run is also directly callable, where _msgSender() (lines 1804-1810) is plain msg.sender, so an account with code keeps every operation. The relay has no guard beside the signature and the per-user nonce: no pause, no phase, no cap. The contract is not upgradeable and holds nothing; mintTo (line 1748) is the only mint path and totalSupply() is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an account with code: the file's only recovery is the ecrecover at line 446, and the deployed code has no isValidSignature selector.
- Ruled out: A missing or gated direct path: transferFrom, safeTransferFrom, approve and setApprovalForAll are public and check _msgSender(), which is plain msg.sender for a direct call; the file has no tx.origin or code-size gate.
- Ruled out: A break with nobody migrating: the recovery is a plain ecrecover call with no fixed gas in the code, so nothing fails until a user's account takes real code; the study's tables hold no transaction or replay for this address to measure a sender gas limit on.
- Ruled out: A not-in-use removal: this address is the only copy of the code, it is initialized (owner and name set, not a proxy), and the study files addresses that hold nothing and that nothing called; the owner key is live and can mint, so the notice stands for future users.
- Ruled out: A signature another party holds and the contract checks later: the relay checks the signature in the same call that runs it, so this is not a rated recheck finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
