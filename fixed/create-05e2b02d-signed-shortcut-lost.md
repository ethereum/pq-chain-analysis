---
id: create-05e2b02d-signed-shortcut-lost
format: 2
title: CREATE NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for a holder with real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  name: CREATE
  code: verified
  code_url: https://etherscan.io/address/0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2db4d218b16b3bb7aee33eb8e4c23f5aa7ad4993'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct call, not by relayed request, once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: verify recovers the request's signer with ECDSA and compares it with the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the signature check the contract calls itself with the request and the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  file: contracts/ERC721TradableCHAIN.sol
  line: 97
  has: return ContextMixin.msgSender();
  says: the token functions take the appended user as the sender of a relayed call
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  file: contracts/ERC721TradableCHAIN.sol
  line: 67
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved account move the token, whether it calls directly or by relay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll takes the caller's own direct call
  for:
  - action
  - justification
- id: relay-fn
  selector: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay function is in the deployed code
  for:
  - notes
- id: supply
  call: '0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf'
  fn: totalSupply()(uint256)
  args: []
  is: '4'
  says: 4 tokens exist at the block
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
- who: r-05e2b02d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CREATE (NFT collection): executeMetaTransaction accepts only an ECDSA signature from the named user,
    with no ERC-1271 path, beside direct transfers and approvals: PQ-19, INFORMATIONAL. 4 tokens exist at the block;
    the relay has no pause. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == userAddress (NativeMetaTransaction.sol:99), and transferFrom/approve/setApprovalForAll take _msgSender directly; the node re-read 4 tokens and 0 ETH"
  claims: "7431815be6f2f64b1b8c2da7da11cd119b58003fa149607c713deff443f42356"
related: []
---

## What happens

CREATE is an NFT collection with 4 tokens. Holders transfer and approve tokens by direct call, or through a relayer with an ECDSA-signed request. A holder whose account takes real code loses the relayed path; direct calls keep working, and an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf#code) accepts a request only if ECDSA recovers the user it names, then runs it as that user.
- [transferFrom](https://etherscan.io/address/0x05e2b02d39ff2b765b8c3f1bfa3bd54a736922bf#code) also accepts the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction) builds a MetaTransaction from the user's stored nonce, the named userAddress and the call data, and verify requires userAddress == ecrecover(EIP-712 digest, v, r, s). It then bumps the nonce and calls the contract itself with userAddress appended. _msgSender is overridden to ContextMixin.msgSender, which reads the appended address when the caller is the contract itself, so transferFrom, safeTransferFrom, approve and setApprovalForAll act for the signer. The same functions take a direct call from the holder. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so the relayed request fails and the direct call stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify compares only with ecrecover (NativeMetaTransaction lines 89-105).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas, and the relay forwards all gas to the inner call (line 61); nothing breaks with nobody migrating.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; the owner's withdraw moves only ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
