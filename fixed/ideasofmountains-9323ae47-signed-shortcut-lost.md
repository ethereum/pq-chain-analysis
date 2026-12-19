---
id: ideasofmountains-9323ae47-signed-shortcut-lost
format: 2
title: Ideas Of Mountains holders lose relayed transfers if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  name: IdeasOfMountains
  code: verified
  code_url: https://etherscan.io/address/0x9323ae473442102f51d9b9852b6c20f9ac7a86d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38849080a3231d099fddb3caf87f04e6443d9aa0'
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
- id: recover
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the recovered ECDSA signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-guard
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature check before running the call
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
- id: relay-sender
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: contracts/ERC721Tradable.sol
  lines:
  - 91
  - 98
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call, else the direct caller
  for:
  - action
  - justification
  - what
- id: mixin
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: a call not from the contract itself is credited to the direct caller
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 115
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: approval-all-direct
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own approvals
  for:
  - evidence-2
- id: transfer-direct
  source: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - what
- id: no-paused
  selector: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  fn: paused()
  absent: true
  says: the contract has no paused flag
  for:
  - what
- id: supply
  call: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  fn: totalSupply()(uint256)
  is: '210'
  says: 210 tokens exist, held by their owners
  for:
  - notes
- id: owner
  call: '0x9323ae473442102f51d9b9852b6c20f9ac7a86d5'
  fn: owner()(address)
  is: '0x38849080a3231d099fddb3caf87f04e6443d9aa0'
  says: the owner at the block is the factory
  for:
  - notes
- id: owner-code
  code: '0x38849080a3231d099fddb3caf87f04e6443d9aa0'
  is: contract
  says: the owner is a contract, not a signing key
  for:
  - notes
- id: factory-cap
  storage: '0x38849080a3231d099fddb3caf87f04e6443d9aa0'
  slot: '0x4'
  is: '0x00000000000000000000000000000000000000000000000000000000000000d2'
  says: the factory's slot 4 holds 210
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9323ae47, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds 0 ETH and value.usd is 0, so whose should be empty (AGENTS.md: it stays
    empty when value.usd is 0); the supply check does not show who holds the 210 tokens (the card was edited after
    this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ideas Of Mountains'' executeMetaTransaction checks only ECDSA, no ERC-1271; a holder whose account
    takes real code loses the relayed path and keeps direct approve, setApprovalForAll and transfer. INFORMATIONAL
    PQ-19; live (no pause or setter). Refuter objected that whose was ''users'' with no check while the address
    holds nothing; agreed and corrected: whose is empty, as value.usd is 0.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() needs ecrecover == user (NativeMetaTransaction.sol:98-99), no pause selector, live path stated; approve/transferFrom accept _msgSender directly (ERC721.sol:115,153)"
  claims: "6543a11d6da6596ce0733895a69cc27a758456993d79d294d05cb23805882e29"
related: []
---

## What happens

Ideas Of Mountains NFT holders approve and transfer by direct calls, or by a relayed call they sign with ECDSA; that call has no pause and is open. A holder whose account takes real code loses the relayed call; direct calls still work, and an EIP-7702 delegation keeps the relayed call working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9323ae473442102f51d9b9852b6c20f9ac7a86d5#code) runs a call as the user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0x9323ae473442102f51d9b9852b6c20f9ac7a86d5#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify() (lines 89-105: signer == ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended. Its only guards are that signature and the per-user nonce; there is no pause. _msgSender (ERC721Tradable.sol, lines 91-98) returns ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself, else msg.sender (ContentMixin.sol, lines 11-22). approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol, lines 111-170) authorise _msgSender, so the same acts are open to the holder's direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify has none (NativeMetaTransaction.sol, lines 98-99).
- Ruled out: anything breaking with nobody migrating: the recovery forwards all gas, and the scan lists no replay for this code.
- Ruled out: minting: mintTo is onlyOwner and the owner is a factory contract (it has code), which calls directly; 210 tokens exist and the factory's slot 4, read as 210, matches its mint cap in the bytecode, so the owner is not a signer of the relay.
- Ruled out: another copy of this code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
