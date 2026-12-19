---
id: ethblocks-01234567-signed-shortcut-lost
format: 2
title: EthBlocks holders lose the gasless relay once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops, and only for a holder whose account takes real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  name: EthBlocks
  code: verified
  code_url: https://etherscan.io/address/0x01234567bac6ff94d7e4f0ee23119cf848f93245#code
  copies: 1
  admin: '0xbfa50979dcc96d526cf2f776c1da894dc74b2dcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; a direct approve or transfer keeps
  working.
evidence_level: source
checks:
- id: erc721
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/EthBlocks.sol
  line: 13
  has: contract EthBlocks is ERC721Tradable
  says: EthBlocks is an ERC721 token contract
  for:
  - what
- id: supply
  call: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: totalSupply()(uint256)
  is: 1376
  says: the collection has 1,376 tokens at the block
  for:
  - what
- id: meta-fn
  selector: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has executeMetaTransaction
  for:
  - evidence-1
  - what
- id: meta-body
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay requires a signature that verifies for the named user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer == ecrecover(
  says: the recovered address is compared with the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on this contract with the user address appended
  for:
  - evidence-2
  - what
- id: msgsender
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: if (msg.sender == address(this))
  says: the appended address becomes the caller only when the contract calls itself
  for:
  - action
  - evidence-2
  - what
- id: sender-override
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/ERC721Tradable.sol
  lines:
  - 71
  - 73
  has: return ContextMixin.msgSender();
  says: ERC721 takes its caller from that mixin
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 111
  - 121
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve checks the caller against the token owner, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-body
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 152
  - 161
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: meta-all
  source: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: nonces[userAddress] = nonces[userAddress].add(1)
  says: the whole relay body, whose own state change is the nonce
  for:
  - notes
- id: no-1271
  selector: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 verifier
  for:
  - notes
- id: no-1271-legacy
  selector: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 verifier
  for:
  - notes
- id: own-code
  code: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  is: contract
  bytes: 23592
  says: the address runs its own 23,592 bytes of code
  for:
  - notes
- id: impl-slot
  storage: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot is set
  for:
  - notes
- id: admin-slot
  storage: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: no EIP-1967 admin slot is set
  for:
  - notes
- id: minter-fn
  call: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: minter()(address)
  is: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  says: the mint path belongs to a separate minter contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01234567, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthBlocks relays executeMetaTransaction calls whose ECDSA signature must recover to the user
    the call names; a holder whose account takes real code loses that gasless path, while approve and transferFrom
    act for the caller directly. PQ-19 migration notice: nothing is locked and no gas is fixed in the code; the
    severity moves from the study''s LOW to INFORMATIONAL under the category rule. The action tells holders a direct
    call stays open. No corrections: the draft held through the refuter, which signed and executed a relayed meta-transaction
    at the block and confirmed the direct path.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers the signer with ecrecover against the user the call names, approve and transferFrom act for the caller, and no ERC-1271 selector is in the code"
  claims: "d6d5acc7060adc073e58804d151baae085f94220f5f6b785e726416256b1efb7"
related: []
---

## What happens

EthBlocks is an NFT collection; a holder can act through a relayed call signed with ECDSA, and the recovered signer must be the user the relay names. A holder whose account takes real code loses that signed path; an EIP-7702 delegation still works, and a direct approve or transfer stays open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x01234567bac6ff94d7e4f0ee23119cf848f93245#code) recovers the signer with ecrecover and requires it to be the user address in the call.
- [The relayed call](https://etherscan.io/address/0x01234567bac6ff94d7e4f0ee23119cf848f93245#code) runs on this contract with the user address appended, and the contract reads that address back as the caller.
- [approve](https://etherscan.io/address/0x01234567bac6ff94d7e4f0ee23119cf848f93245#code) and transferFrom act for the caller without a signature, so a direct call stays open.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) builds a MetaTransaction with nonce = nonces[userAddress] and from = userAddress, and requires verify() (line 89): the named signer must be non-zero and equal ecrecover of the EIP-712 typed hash (lines 96-104). It increments the nonce and calls address(this) with the user's calldata plus the user address appended (lines 61-63). ERC721Tradable._msgSender (line 71) returns ContextMixin.msgSender(), which reads the appended address when msg.sender is the contract itself and returns msg.sender otherwise (ContentMixin.sol, lines 11-23). So approve, setApprovalForAll and transferFrom run as the user. Under EIP-8151 the recovery returns no address for an account with real code, so verify fails and the relay stops; a direct call from that account sets msg.sender itself, so the same acts stay open. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: verify compares ecrecover's answer with the named user directly (lines 89-105) and calls no signature check on the account, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a function only the relay reaches: approve, setApprovalForAll, transferFrom and safeTransferFrom are public and act for the caller, so a direct call needs no signature.
- Ruled out: a fixed amount of gas on the recovery: the recovery is Solidity's ecrecover builtin (line 99), which takes no gas argument and forwards the gas it has.
- Ruled out: a closed or dormant path: executeMetaTransaction has no pause, allowlist, expiry or cap; its own state change is the per-user nonce (lines 33-67).
- Ruled out: a proxy or a retired address: the address runs its own 23,592 bytes of verified code, the EIP-1967 implementation and admin slots are zero, and the dossier lists one copy.
- Ruled out: the mint path: mint and updateToken are restricted to the separate minter contract at 0x07e9801e48d74be5bc8577f2becd8b6e9bf49192, whose own signer check is that address's code, not this card's path.
- Ruled out: a sender gas-limit card: the study's tables record no replay of a transaction against this contract, so the card cites none.
- Ruled out: the state at the block: totalSupply() is 1,376, and 4 transactions called the address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
