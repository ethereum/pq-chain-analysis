---
id: pork1984-14a2dff3-signed-shortcut-lost
format: 2
title: Pork1984 holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder whose account takes real code; direct approvals and transfers
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  name: Pork1984
  code: verified
  code_url: https://etherscan.io/address/0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdca119ab841e632f8bc9aa003dccdeba9c6d2907'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Tell holders to approve and transfer directly once their accounts take real code; relayed calls then fail
  for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS )
  says: the user named in the call must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: after the signature check the contract calls itself with the named user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: relay-sender
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: if (msg.sender == address(this))
  says: when the caller is the contract itself, the caller is read from the end of the call data
  for:
  - what
- id: direct-sender
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: a direct call is its own sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: a transfer is authorised by the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: an approval is recorded for the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: self-guard
  source: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 135
  has: 'require(operator != _msgSender(), "ERC721: approve to caller");'
  says: setApprovalForAll refuses the caller itself as the operator
  for:
  - evidence-3
- id: relay-ok
  call: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  data: '0x0c53c51c00000000000000000000000031ade122f43deec3b7f60085b4c2304292c6e2ec00000000000000000000000000000000000000000000000000000000000000a03803ce5676d4633445cab9a85b9b49925b272506e0529de2f9a037ead8cfee536ed6c881a614a8eb50206ecf003b85ac23f612c5b83311abb0838674972f89f2000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a relayed approval carrying an account's signature runs at the block and succeeds
  for:
  - evidence-3
  - what
- id: relay-self
  call: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  data: '0x0c53c51c00000000000000000000000031ade122f43deec3b7f60085b4c2304292c6e2ec00000000000000000000000000000000000000000000000000000000000000a026874a75d6f845ae1ad8272ca07103cff90b01c76262226b03ed3be20c47d7fe1b3ecc4648ea90913202653b7d7a02ede5caf17d37f4e6019a4bd25af896c210000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000031ade122f43deec3b7f60085b4c2304292c6e2ec000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Function call not successful
  says: 'the same relay naming that account as its own operator reverts: the inner call ran as that account'
  for:
  - evidence-3
- id: impl-slot
  storage: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14a2dff3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pork1984 (verified, an NFT collection): executeMetaTransaction recovers with ecrecover over the EIP-712
    digest that binds this address and chain id, requires the recovered address to equal the user named in the call,
    increments that nonce, then calls the contract with the user''s address appended so _msgSender returns it; approve,
    setApprovalForAll, transferFrom and safeTransferFrom authorise on _msgSender, so a holder can approve or transfer
    through a relay or by calling directly. Kept PQ-19, INFORMATIONAL: a holder whose account takes real code loses
    only the relayed path, nothing is locked, and neither ERC-1271 selector is present. Fix: tell holders to call
    approve and transfer directly once their account has code. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for executeMetaTransaction, verify and the msgSender override, a relayed approval accepted for its signer and a relay naming another account refused, direct approve and transferFrom from the holder, the EIP-712 digest binding this address and chain id, the nonce increment, both ERC-1271 selectors absent, and the empty ETH balance. PQ-19 INFORMATIONAL follows: only the relayed path is lost, by the holder's own migration, and the direct call stays open."
  claims: "f8d60fb05ea0f151bae794babc711d52b53d5f74150b128b9c5825d574c4e1e9"
related: []
---

## What happens

Pork1984 is an NFT collection. A holder can approve or transfer a token through a relayed call carrying the holder's ECDSA signature. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working, and the direct call stays open, so nothing is locked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba#code) requires the user named in it to equal the address ecrecover returns, then calls the contract with that user appended; no other scheme is tried.
- [approve and transferFrom](https://etherscan.io/address/0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba#code) act for the caller itself with no signature, so a direct call does the same act.
- A relayed approval signed by an account succeeds at block 26,438,999; the same relay naming that account as its own operator reverts, so the inner call runs as that account ([contract](https://etherscan.io/address/0x14a2dff3b2fb4dffa35b2006e84bf1cbb0ac4bba)).

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's current nonce, the named user and the given functionSignature, requires verify() to pass, increments that nonce, then calls this contract with functionSignature followed by the user's address. verify() (lines 96-104) requires the named user to equal ecrecover of the typed hash; nothing else is tried. ContextMixin.msgSender() (lines 6-25) returns the address appended to the call data when the caller is the contract itself, and msg.sender otherwise; Pork1984 overrides _msgSender() with it (lines 263-270), and ERC721's approve, setApprovalForAll, transferFrom, safeTransferFrom and burn authorise on _msgSender(). So a relayer can run an approval or a transfer as the holder, and the holder can call the same functions itself. The mint functions use msg.sender (lines 134 and 149) and the inner call carries no ETH, so buying and claiming cannot be relayed. The contract is not a proxy, has no upgrade function, and the relay has no pause or owner guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with real code: verify() compares only ecrecover's answer (NativeMetaTransaction.sol 96-104), and the code holds neither isValidSignature selector.
- Ruled out: a lock: approve, setApprovalForAll and transferFrom authorise on _msgSender(), which is msg.sender for a direct call (ContentMixin.sol 21-23), so every relayed act is open to the holder directly.
- Ruled out: a fixed gas amount on the way to the recovery: the recovery is a plain ecrecover call with no gas argument (NativeMetaTransaction.sol 99-104), so all gas is forwarded.
- Ruled out: relayed buying or claiming: both mint to msg.sender (Pork1984.sol 134, 149) and the inner call carries no ETH, so a relayed buy would fail on msg.value and a relayed claim would mint to the contract.
- Ruled out: a paused or owner-gated relay: executeMetaTransaction has no modifier; pauseSale only gates buyPork1984 (Pork1984.sol 143, 180-182).
- Ruled out: recent use of the relay: no MetaTransactionExecuted event from this address in blocks 26,431,672 to 26,433,671, the last 2,000 blocks of its 90-day activity; the relay is open and works, but I found no recent relayed call.
- Ruled out: a proxy or an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
