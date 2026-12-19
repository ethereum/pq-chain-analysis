---
id: dreamgardensnft-bcc10390-signed-shortcut-lost
format: 2
title: Dream Gardens NFT holders lose relayed transfers if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  name: DreamGardensNFT
  code: verified
  code_url: https://etherscan.io/address/0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a58acf22dfcf85170e8004fb67b48d71bfaf99c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed signed
  calls stop.
evidence_level: source
checks:
- id: entry
  selector: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay entry point is in the runtime code
  for:
  - what
- id: recover
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify() requires a non-zero user equal to the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: contracts/ERC721Tradable.sol
  line: 91
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call
  for:
  - justification
  - what
- id: direct-sender
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: outside a relayed call, the sender is the direct caller
  for:
  - action
  - evidence-2
  - what
- id: transfer-direct
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - notes
- id: supply
  call: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  fn: totalSupply()(uint256)
  is: '128'
  says: all 128 tokens are minted
  for:
  - notes
- id: owner
  call: '0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4'
  fn: owner()(address)
  is: '0x6A58acF22dfCF85170e8004Fb67B48D71bfAf99c'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x6a58acf22dfcf85170e8004fb67b48d71bfaf99c'
  is: 117
  says: the owner is a live account that sends transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcc10390, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dream Gardens NFT''s relayed call checks the signer with ECDSA only, no ERC-1271; a holder whose
    account takes real code loses it and keeps direct approve and transfer. INFORMATIONAL PQ-19; live (only nonce
    and non-zero signer guard the relay; minting is closed at 128 of 128 and never uses the relay). Refuter agreed;
    no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == user (NativeMetaTransaction.sol:96-99), no 1271; approve/transferFrom take _msgSender directly (ERC721.sol:117,156); relay unguarded, live"
  claims: "071cd58cf9567314022d4d1677e248c0e02b6b12987c352c80a00ca2e8f67e28"
related: []
---

## What happens

Dream Gardens NFT runs a call a holder signed with ECDSA, relayed by anyone, as that holder; the relay has no pause or switch and is open at the block. A holder whose account takes real code loses it; an EIP-7702 delegation keeps it, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4#code) runs a call as the user only if ecrecover returns that user, with no ERC-1271 path.
- [transferFrom and approve](https://etherscan.io/address/0xbcc103900a50f469dbcffad8a15e71ee5d9e1ce4#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify() (lines 89-105: signer non-zero and equal to ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended. _msgSender (ERC721Tradable.sol, line 91) returns ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself, else msg.sender (ContentMixin.sol, line 22). approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol, lines 117, 137, 156, 181) and onlyOwner authorise _msgSender, so the same acts are open by direct call. The relay has no guard beyond the nonce and the signature: no flag, window or setter. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify has none, and neither 1626ba7e, its shifted form 0b135d3f, nor 20c13b0b is in the runtime code.
- Ruled out: minting by relay: mintGarden and mintGardenAllowlist check msg.sender, not _msgSender, and all 128 of 128 tokens are minted at the block (totalSupply 128), so minting is closed and does not involve the relay.
- Ruled out: anything breaking with nobody migrating: the recovery is Solidity's ecrecover with all gas forwarded, and the dossier lists no replay and no recoveries in the trace window.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is executed in the call that checks it, with a nonce.
- Ruled out: the owner's functions: owner() is an account without code (nonce 117) that calls onlyOwner functions directly or by relay; it is one more user of the same shortcut. The card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
