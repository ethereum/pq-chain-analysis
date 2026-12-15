---
id: jersey-07b6a2b8-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose relayed signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Holders who move their accounts to real code lose the relayed path but still approve and transfer
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  name: Jersey
  code: verified
  code_url: https://etherscan.io/address/0x07b6a2b87f1836d6498e6840e2e3ac20567086bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed signed calls stop once their account takes real code; direct calls and EIP-7702
  delegations still work.
evidence_level: source
checks:
- id: recover
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/eip712/NativeMetaTransaction.sol
  line: 137
  has: ecrecover(
  says: verify recovers the signer of the meta-transaction with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-is-user
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/eip712/NativeMetaTransaction.sol
  line: 48
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the recovered address must equal the userAddress named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/eip712/NativeMetaTransaction.sol
  line: 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed calldata and the user's address appended
  for:
  - evidence-2
  - what
- id: override
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/neymar/nft/Jersey.sol
  line: 173
  has: return ContextMixin.msgSender();
  says: the token's sender for approvals, transfers and burns is ContextMixin's
  for:
  - evidence-2
  - what
- id: mixin
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/eip712/ContextMixin.sol
  line: 12
  has: if (msg.sender == address(this)) {
  says: when the contract calls itself, the sender is the appended user address
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: erc721a/contracts/ERC721A.sol
  line: 428
  has: if (_msgSenderERC721A() != owner)
  says: approve is public and checks the caller (direct or relayed) against the token owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: erc721a/contracts/ERC721A.sol
  line: 552
  has: if (!_isSenderApprovedOrOwner(approvedAddress, from, _msgSenderERC721A()))
  says: transferFrom is public and checks the caller (direct or relayed) as owner or approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausecheck
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/neymar/nft/ERC721APausable.sol
  line: 31
  has: 'require(!paused(), "ERC721APausable: token transfer while paused");'
  says: transfers, mints and burns stop while the contract is paused
  for:
  - what
- id: pauser
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/neymar/nft/Jersey.sol
  line: 89
  has: hasRole(PAUSER_ROLE, _msgSenderERC721A()),
  says: unpause needs PAUSER_ROLE
  for:
  - notes
- id: paused
  call: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so signed transfers and burns can run
  for:
  - what
- id: no1271
  bytecode: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector, so a signer with real code is never asked
  for:
  - what
- id: roles
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: contracts/neymar/nft/Jersey.sol
  line: 37
  has: _setupRole(PAUSER_ROLE, _msgSenderERC721A());
  says: the deployer received PAUSER_ROLE in the constructor
  for:
  - notes
- id: rolecheck
  source: '0x07b6a2b87f1836d6498e6840e2e3ac20567086bb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 97
  has: _checkRole(role, _msgSender());
  says: role checks use msg.sender, not the relayed user
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-07b6a2b8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Jersey NFT: relayed meta-transactions recover the named user with ecrecover only; approve, transfers
    and burn stay open by direct call; not paused at the block. PQ-19 migration notice, INFORMATIONAL (was LOW),
    impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ecrecover == userAddress (127-143); relayed acts are public functions; paused() false; no ERC-1271 selector"
  claims: "540060f06948cff72c70d554873552063c8cab6e5c861b98c0965d36826c048d"
related: []
---

## What happens

This NFT collection lets a relayer act for a holder who signs with ECDSA: approve, transfer or burn, and transfers are not paused. A holder whose account takes real code loses that relayed path and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x07b6a2b87f1836d6498e6840e2e3ac20567086bb#code) recovers the signer with ecrecover and requires it to equal the user named in the call.
- The [relayed call](https://etherscan.io/address/0x07b6a2b87f1836d6498e6840e2e3ac20567086bb#code) runs as that user in approve and transferFrom, which the user can also call directly.

## Reviewer notes

### Mechanism

executeMetaTransaction and executeMetaTransactionWithExternalNonce (NativeMetaTransaction.sol 34-105) build a typed hash over the user's nonce, address and calldata, recover it with ecrecover in verify (127-143) and require it to equal userAddress, then bump the nonce and call the contract itself with the calldata plus userAddress appended. _msgSenderERC721A is overridden (Jersey.sol 166-174) to ContextMixin.msgSender, which reads the appended address when the contract calls itself, so approve, setApprovalForAll, transferFrom, safeTransferFrom, burn, pause and unpause run as the signer. Transfers and burns check !paused() in _beforeTokenTransfers; approvals do not. onlyRole and onlyOwner use msg.sender, so relayed mints and setters run as the contract itself. Holders of PAUSER_ROLE pause and unpause; the deployer received that role in the constructor. paused() is false at the block, so signed transfers and burns are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the source has no isValidSignature, and the runtime code lacks the selector 1626ba7e.
- Ruled out: a stored or fixed signer (rotation notice): the recovered address is compared with userAddress from the call, NativeMetaTransaction.sol line 48.
- Ruled out: a lost-only-exit notice: every relayed act is a public function the holder can call directly (ERC721A.sol 425-429, 461-463, 540-553).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
