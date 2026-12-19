---
id: creature-b840ec0d-signed-shortcut-lost
format: 2
title: CyberHunter NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder keeps every direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20e30b5a64960a08dfb64beb8ab65d860cd71da7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed calls stop for accounts that take real code, and that direct calls keep working.
evidence_level: source
checks:
- id: public
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 39
  has: ) public payable returns (bytes memory) {
  says: 'executeMetaTransaction is public: any relayer may send it'
  for:
  - what
- id: verify
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify recovers the signer with ecrecover and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - what
- id: relay
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signed call data and the user appended
  for:
  - evidence-1
  - what
- id: nonce
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: a per-user nonce stops replays; it is the only counter on the path
  for:
  - notes
- id: mixin-relay
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: when the contract calls itself, the sender is read from the appended user
  for:
  - what
- id: mixin-direct
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/ERC721Tradable.sol
  line: 105
  has: return ContextMixin.msgSender();
  says: _msgSender, used by transfers, approvals and owner checks, is ContextMixin.msgSender
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks _msgSender, so the holder can transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 115
  has: require(_msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve checks _msgSender, so the holder can approve by a direct call
  for:
  - action
  - evidence-2
  - what
- id: name-src
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/Creature.sol
  line: 15
  has: ERC721Tradable("CyberHunter", "CBH",6666, _proxyRegistryAddress)
  says: the constructor names the collection CyberHunter (CBH)
  for:
  - what
- id: init
  source: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  file: contracts/ERC721Tradable.sol
  line: 41
  has: _initializeEIP712(_name);
  says: the constructor sets the EIP-712 domain; there is no external initializer
  for:
  - notes
- id: domain
  call: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x5f0a6bc99d2106ea887c721a38d67009d31a466bd68ed0c61a768d217a0230e8'
  says: the domain separator is set for name CyberHunter, version 1, this address and chain 1, so signed calls can
    verify here
  for:
  - what
- id: supply
  call: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  fn: totalSupply()(uint256)
  args: []
  is: 3000
  says: '3,000 tokens exist at this address: the collection is in use here'
  for:
  - what
- id: owner
  call: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  fn: owner()(address)
  args: []
  is: '0x20e30b5a64960a08dfb64beb8ab65d860cd71da7'
  says: the owner is set (not renounced)
  for:
  - notes
- id: sel-meta
  selector: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has executeMetaTransaction
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b840ec0d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): CyberHunter NFT holders whose accounts
    take real code lose relayed calls. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == userAddress (NativeMetaTransaction.sol:96-104); _msgSender is msg.sender on direct calls (ContentMixin.sol:22), so transfers and approvals stay open"
  claims: "17474a99b794428307fcb826beca9e39870da687138807b4aff502f4c7a57f9a"
related: []
---

## What happens

The CyberHunter NFT contract lets anyone relay a holder's call that the holder signed with ECDSA; the relayed call then acts as that holder. A holder whose account takes real code loses relayed calls; direct calls still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa#code) checks the holder's signature with ecrecover only, then runs the requested call as that holder.
- [The sender](https://etherscan.io/address/0xb840ec0db3b9ab7b920710d6fc21a9d206f994aa#code) is the caller itself on a direct call, so transfers and approvals stay open to the holder directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) is public. It builds the message from the user's current nonce, the user and the call data, requires verify (89-105): user not zero and user == ecrecover of the EIP-712 hash. It bumps the nonce, then calls this contract with the call data and the user appended, and requires success. _msgSender (ERC721Tradable.sol 99-106) reads the appended user when the caller is the contract itself and is msg.sender otherwise (ContentMixin.sol 11-22). Transfers, approvals, mintTo and the owner functions all read _msgSender, so each relayed act has a direct twin. Guards on the signed path: the signer argument, the per-user nonce and the domain separator, which the constructor set and which reads as expected at the block. No pause, window or role guards executeMetaTransaction: the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: verify uses ecrecover only, the source has no isValidSignature and the code lacks its selector.
- Ruled out: a key someone else holds: the recovered address is compared with the user named in the call, not a stored signer.
- Ruled out: an act reachable only by signature: every relayed function reads _msgSender, which is msg.sender on a direct call.
- Ruled out: an implementation used by proxies: the constructor set the EIP-712 domain at this address; there is no external initializer.
- Ruled out: a fixed gas amount: ecrecover is called as a plain Solidity builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
