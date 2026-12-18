---
id: wenmint-launchpass-fd798602-signed-shortcut-lost
format: 2
title: WenMint LaunchPass holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  name: WenMint_LaunchPass
  code: verified
  code_url: https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code
  copies: 1
  upgradeable: 'no'
  admin: '0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner that relayed calls stop once their account takes real code; direct calls keep
  working.
evidence_level: source
checks:
- id: relay-fn
  selector: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the relayed-call entry
  for:
  - what
- id: entry-verify
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: every relayed call first requires the signature check for the user it names
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: the relay recovers the signer with ECDSA and requires it to equal the user the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-exec
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the relay calls itself with the named function and the user's address appended
  for:
  - notes
- id: who-relay
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: contracts/ERC721Tradable.sol
  lines:
  - 93
  - 100
  has: return ContextMixin.msgSender();
  says: the token's functions read the caller through the overridden sender resolution
  for:
  - what
- id: who-direct
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a direct call acts as the calling account itself; the appended address is read only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: the token's transfer checks the caller; a direct call needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-fn
  source: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 134
  - 138
  has: _operatorApprovals[_msgSender()][operator] = approved
  says: the token's approval for all acts on the caller directly
  for:
  - notes
- id: no-1271
  bytecode: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: totalSupply()(uint256)
  is: 98
  says: '98 passes of the collection exist at the block: the address is in use'
  for:
  - evidence-2
  - what
- id: maxsupply
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: maxSupply()(uint256)
  is: 100
  says: the collection's cap is 100 passes
  for:
  - evidence-2
  - what
- id: sale-closed
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: saleIsActive()(bool)
  is: false
  says: the sale is closed at the block
  for:
  - evidence-2
  - what
- id: domain
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: getDomainSeperator()(bytes32)
  is: '0xfe4a27c5c3a5df1947df51b5fe458f43d3ef3ed80df9ed390754f3002c3c5a82'
  says: the EIP-712 domain separator is set for this contract, binding relayed signatures to it
  for:
  - what
- id: owner-acct
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: owner()(address)
  is: '0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587'
  says: the contract's owner functions belong to this account
  for:
  - action
  - what
- id: owner-live
  nonce: '0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587'
  min: 1
  says: 'the owner account has sent transactions: its key is in use'
  for:
  - notes
- id: relay-nonce
  call: '0xfd798602b3a53f6da2d7e91b4ccb958c61636856'
  fn: getNonce(address)(uint256)
  args:
  - '0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587'
  is: 0
  says: 'the owner''s relayed-call nonce is 0 at the block: the owner has not used the relay'
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps an EIP-7702 delegation indicator recoverable and refuses only real code
  for:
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
- who: r-0xfd798602, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Wenmint launch pass (a 100-pass ERC721): the contract acts a holder or the owner through
    an ECDSA-relayed call whose ecrecover result must equal the user named in the call (no ERC-1271 path), so a
    signer whose account takes real code loses the relayed call while direct calls keep working; an EIP-7702 delegation
    still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. The sale is
    closed at the block with 98 of 100 passes minted, the owner key is live (2,437 transactions) and the card claims
    no minting through the relay (it forwards no value, and mint reads msg.sender); withdraw and mint also read
    msg.sender, so the notice rests on transfers, approvals and the owner''s setting functions. Whether any holder
    ever used the relay is event-log history the card claims neither way. Author and refuter agree; no correction
    was needed.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the relay's verify (NativeMetaTransaction.sol:46-49,97-104) is the only ecrecover, no 1271 selector, transferFrom/approve check the caller; no duplicate."
  claims: "3f34581fdb319fcc824097b0f3e2379eb516b62f4c31d03c38af9134fae03484"
related: []
---

## What happens

WenMint_LaunchPass is an NFT collection with 98 of 100 passes minted and a closed sale. A holder or the owner can act through a relayed ECDSA-signed call or by calling the contract directly. A signer whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) recovers the signer with ecrecover and requires it to equal the user the call names; it never asks the signer's account.
- [transferFrom](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) checks only the caller, so a holder's direct call needs no signature; 98 of the 100 passes exist and the sale is closed.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) takes the user, the function to run and (v, r, s); line 46 requires verify to pass, and verify (lines 89-105) recovers the signer with ecrecover over the EIP-712 digest and requires it to equal the user the call names. On a match it calls itself with the function and the user's address appended (lines 60-63). The token's and owner functions read the caller through ContextMixin (ERC721Tradable.sol, lines 93-100): the appended address for the relay's inner call, the message sender for a direct call (Ownable.sol line 43 checks _msgSender too). So transferFrom, safeTransferFrom, approve, setApprovalForAll and the owner-only functions act as the named user when relayed and as the caller when called directly; mint and withdraw read msg.sender instead, and the relay forwards no value, so the relay does not serve them. Under EIP-8151 ecrecover returns no address for an account with real code, so a signer whose account takes real code fails the equality and every relayed call reverts with 'Signer and signature do not match'; an EIP-7702 delegation still recovers. A direct call needs no signature and keeps working. The relay has no pause or guard between its entry and the recovery, and the nonce is per user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has code: neither isValidSignature selector (final or legacy) is in the runtime code.
- Ruled out: another signature check beside the relay: ecrecover appears once in the verified source, in the relay's verify (line 99).
- Ruled out: an unused implementation or retired copy: the address is not a proxy and 98 passes exist at it (totalSupply), so the collection is in use.
- Ruled out: a live mint through the relay: the sale is closed (saleIsActive is false) and the relayed call forwards no value, so the card does not claim minting works.
- Ruled out: an owner who cannot act: the owner account has sent transactions and its relayed-call nonce is 0 at the block, so the key is in use and the owner has not used the relay.
- Ruled out: a replay or a transaction: the dossier lists none (its scan and use are empty), and the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
