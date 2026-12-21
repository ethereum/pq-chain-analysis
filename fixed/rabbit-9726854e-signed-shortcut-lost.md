---
id: rabbit-9726854e-signed-shortcut-lost
format: 2
title: Rabbit NFT holders lose relayed signed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves to real code; that holder still approves and transfers by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9726854e220ee58960f917e649769046891031aa'
  name: Rabbit
  code: verified
  code_url: https://etherscan.io/address/0x9726854e220ee58960f917e649769046891031aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f243830fdfe3d74bb3d069dee9c23c3757a9265'
value:
  usd: 60
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve and transfer by direct calls, not by signed meta-transactions.
evidence_level: source
checks:
- id: name
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: contracts/Rabbit.sol
  line: 32
  has: ERC721Tradable("RagingRabbits", "RR", _proxyRegistryAddress)
  says: the verified source names the collection RagingRabbits
  for:
  - what
- id: supply
  call: '0x9726854e220ee58960f917e649769046891031aa'
  fn: totalSupply()(uint256)
  is: 52
  says: 52 tokens have been minted
  for:
  - what
- id: relay
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 62
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature to match the named user, then calls the contract with that
    user appended
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: signer == ecrecover(
  says: the signature is checked only by ecrecover against the named user
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the sender is the appended user only on a relayed call, else the direct caller
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: token/ERC721/ERC721.sol
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved caller transfer directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: token/ERC721/ERC721.sol
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll sets approvals for the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x9726854e220ee58960f917e649769046891031aa'
  file: contracts/Rabbit.sol
  line: 133
  has: 'payable(owner()).call{value: address(this).balance}('''')'
  says: withdraw() sends the whole ETH balance to the owner
  for:
  - whose
- id: owner
  call: '0x9726854e220ee58960f917e649769046891031aa'
  fn: owner()(address)
  is: '0x6f243830fdfe3d74bb3d069dee9c23c3757a9265'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x6f243830fdfe3d74bb3d069dee9c23c3757a9265'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97268549, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rabbit NFT: the relayed path executeMetaTransaction checks only that ecrecover returns the named
    user, no ERC-1271; transferFrom and setApprovalForAll stay direct. A holder whose account takes real code loses
    only the relayed path. A migration notice: INFORMATIONAL PQ-19 (was LOW). 52 minted; the 0.033 ETH held is mint
    money for the owner (operator). No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed relay settled: verify() needs ecrecover == userAddress (NativeMetaTransaction.sol:96-99), no ERC-1271; transferFrom/setApprovalForAll stay open to direct callers via _msgSender (ERC721.sol:137,156)"
  claims: "a53bdef71c77cc5220d5030950ed68813c1477d0ebe86d34df1954cf1e5ceb36"
related: []
---

## What happens

Raging Rabbits is an NFT collection with 52 tokens minted; anyone can relay a holder's call that the holder signed with ECDSA, and the contract runs it as that holder. A holder whose account takes real code loses that signed path and keeps direct calls; an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9726854e220ee58960f917e649769046891031aa#code) runs a call only when ecrecover returns the user it names.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x9726854e220ee58960f917e649769046891031aa#code) also act for the direct caller, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction) builds an EIP-712 hash of the user's nonce, address and call data, and verify() requires ecrecover of (v, r, s) to equal the userAddress named in the call. It then calls the contract itself with that address appended; ContextMixin.msgSender, used by _msgSender, reads the appended address when the caller is the contract itself. ERC721 approve, setApprovalForAll and transferFrom check _msgSender, which is the transaction sender on a direct call. Under EIP-8151 ecrecover returns nothing for a signer with real code, so its meta-transactions fail; its direct calls do not. At the block the domain separator is set, the meta-transaction path has no pause, 52 tokens exist, and the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify() compares only ecrecover's result with the named user.
- Ruled out: a break with nobody migrating: the recovery is called by the compiler with all remaining gas, there is no fixed gas amount, and the dossier lists no replays.
- Ruled out: funds at stake for holders: the 0.033 ETH held is mint proceeds that withdraw() sends to the owner; no user balance is kept.
- Ruled out: the owner: an account without code at the block; it can use onlyOwner functions through the same signed path, and loses only that shortcut if it moves to real code, since direct calls stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
