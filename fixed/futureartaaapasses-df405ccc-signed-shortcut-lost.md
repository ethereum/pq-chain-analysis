---
id: futureartaaapasses-df405ccc-signed-shortcut-lost
format: 2
title: FutureArtAAAPasses holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  name: FutureArtAAAPasses
  code: verified
  code_url: https://etherscan.io/address/0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87#code
  copies: 1
  upgradeable: 'no'
  admin: '0x30f5ff6262fccd797b868eae3a5186980a102f2e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that signed relayed calls stop once their account takes real code; direct approve and transfer
  calls keep working.
evidence_level: source
checks:
- id: nft
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 1719
  - 1724
  has: contract FutureArtAAAPasses is ContextMixin, ERC721Enumerable, ERC721Pausable, NativeMetaTransaction, Ownable
  says: the contract is an ERC-721 collection with meta-transactions, pausing and an owner
  for:
  - what
- id: relay-fn
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 1646
  - 1652
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the user's signature over the call and then raises the user's nonce
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 1696
  - 1704
  has: return signer == ecrecover(
  says: verify() accepts the signature only when ecrecover returns the named user, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 1661
  - 1663
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: the signed call is run against the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 1835
  - 1841
  has: return ContextMixin.msgSender();
  says: _msgSender() is the appended user on a relayed call and the caller otherwise
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  lines:
  - 623
  - 632
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve acts for the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setall
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  line: 650
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own operator approval without a signature
  for:
  - action
  - evidence-2
- id: transfer
  source: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  file: FutureArtAAAPasses.sol
  line: 670
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a pass directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  fn: totalSupply()(uint256)
  is: 555
  says: 555 passes exist at the block, so the collection is in use here
  for:
  - what
- id: paused
  call: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: owner
  call: '0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87'
  fn: owner()(address)
  is: '0x30f5ff6262fccd797b868eae3a5186980a102f2e'
  says: the owner at the block, who can pause transfers and call the owner functions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df405ccc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FutureArtAAAPasses NFT: relayed calls run only when ecrecover returns the named user, and approve,
    setApprovalForAll and transferFrom act for the caller directly; 555 passes, not paused. Re-rated from LOW to
    INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction acts only when ecrecover returns the user (relay-fn, recover); approve, setApprovalForAll and transferFrom act for the caller (approve-fn, setall, transfer)"
  claims: "f11f184bb1be37897289e1a7d7dc5b9a0d810700a9a0e7992288c38fe7913ed4"
related: []
---

## What happens

FutureArtAAAPasses, an NFT collection of 555 passes, lets a holder approve and transfer passes by a direct call or through a relayed call signed with ECDSA; transfers are not paused. A holder whose account takes real code can no longer use the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87#code) acts for the named user only when the ECDSA-recovered signer is that user.
- [approve, setApprovalForAll and transferFrom](https://etherscan.io/address/0xdf405ccccbc07f70d36d46dfcbc7ed61c4178d87#code) act for the caller directly and take no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction(userAddress, functionSignature, r, s, v) (lines 1633-1667) builds a MetaTransaction from the user's current nonce, requires verify() and raises the nonce. verify() (lines 1689-1705) requires a non-zero signer and returns signer == ecrecover(EIP-712 hash, v, r, s); there is no other branch. The contract then calls itself with the user's address appended (line 1662); _msgSender() (line 1841) returns ContextMixin.msgSender(), which takes the last 20 bytes of calldata when msg.sender is the contract itself (line 1509). So the relayed call acts as the user in approve, setApprovalForAll, transferFrom and safeTransferFrom (lines 623-695), and as the owner in the onlyOwner functions (mintToAddresses, setURI, pause, unpause, transferOwnership). Every one of these is also callable directly by the same account with no signature. Transfers pass through ERC721Pausable's require(!paused()) (line 1032) on both paths; pause and unpause are onlyOwner; at the block transfers are not paused and the owner is 0x30f5ff6262fccd797b868eae3a5186980a102f2e. Under EIP-8151 the recovery returns no address for an account with real code, so verify() fails for it; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: verify() (lines 1689-1705) compares the signer only with ecrecover's result, and the source has no isValidSignature.
- Ruled out: another signed function: the source calls ecrecover once, at line 1699, inside verify().
- Ruled out: a fixed gas amount given to the precompile: ecrecover is the Solidity builtin, which forwards the gas the call has.
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same call that uses it, so it is a relayed call, not a recheck.
- Ruled out: a lock: every relayed act is also a direct call by the same account (lines 623-695 for holders; onlyOwner functions for the owner).
- Ruled out: other copies: the dossier lists no other address with this code (family of one address).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
