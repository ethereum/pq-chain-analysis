---
id: gen1rootupgradeable-d7f06ca4-signed-shortcut-lost
format: 2
title: Bloodshed Bears Gen1 holders whose accounts take real code lose relayed calls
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
  address: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  name: Gen1RootUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x59127c5a6af0623c3e8f208b1e6996e8306303e2#code
  proxy_of: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000059127c5a6af0623c3e8f208b1e6996e8306303e2'
  says: the proxy's EIP-1967 implementation slot names Gen1RootUpgradeable
  for:
  - what
- id: name
  call: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  fn: name()(string)
  is: Bloodshed Bears Gen1
  says: the collection's name is Bloodshed Bears Gen1
  for:
  - what
- id: supply
  call: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  fn: totalSupply()(uint256)
  is: 174
  says: 174 tokens exist at this address
  for:
  - what
- id: paused
  call: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  fn: paused()(bool)
  is: false
  says: the collection is not paused
  for:
  - what
- id: domain
  call: '0xd7f06ca459f5ed2e0fd0083499aa3069591c0483'
  fn: getDomainSeperator()(bytes32)
  is: '0x1c97f4b1edf96f8a9a9a78c377818d063dffe501274979a47a9ec2e5fdbae375'
  says: the EIP-712 domain separator is set at this address, so signed calls can verify
  for:
  - what
- id: exec-fn
  selector: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code the proxy runs has executeMetaTransaction
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 44
  - 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 94
  - 102
  has: ecrecover(
  says: verify requires a nonzero user and compares it with the ECDSA signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-relay
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/NativeMetaTransactionUpgradeable.sol
  lines:
  - 59
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the user's address appended
  for:
  - what
- id: msgsender
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/ContextMixinUpgradeable.sol
  lines:
  - 4
  - 23
  has: sender = msg.sender;
  says: msgSender reads an appended address only on a self-call, else returns the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gen1-msgsender
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/root/Gen1RootUpgradeable.sol
  lines:
  - 104
  - 106
  has: return ContextMixinUpgradeable.msgSender();
  says: the contract's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/ERC721Upgradeable.sol
  lines:
  - 195
  - 204
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the direct caller act as owner or operator without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  file: contracts/collections-upgradeable/shared/ERC721Upgradeable.sol
  lines:
  - 235
  - 240
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the direct caller move a token it owns or is approved for
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x59127c5a6af0623c3e8f208b1e6996e8306303e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- who: r-d7f06ca4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Bloodshed Bears Gen1 proxy running Gen1RootUpgradeable 0x59127c5a: executeMetaTransaction
    ECDSA-only, approve and transferFrom open; 174 tokens. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gen1rootupgradeable-d7f06ca4-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "2f6dc271a4be6bc091a5dcf29f015be2113e80822b902961a1e260bee7fb956a"
related: []
---

## What happens

Bloodshed Bears Gen1 is an NFT collection with 174 tokens, not paused. A relayer can act for a holder through executeMetaTransaction, which checks only the holder's ECDSA signature. A holder whose account takes real code loses that path; direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x59127c5a6af0623c3e8f208b1e6996e8306303e2#code) requires the ECDSA signer to equal the user named in the call.
- [approve and transferFrom](https://etherscan.io/address/0x59127c5a6af0623c3e8f208b1e6996e8306303e2#code) act for the direct caller with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to Gen1RootUpgradeable (EIP-1967 slot). executeMetaTransaction (NativeMetaTransactionUpgradeable.sol, lines 31-65) builds an EIP-712 hash over the user's nonce, address and function data, requires verify() (lines 87-103), which requires a nonzero user and compares it with ecrecover's result, then calls the contract itself with the user's address appended. _msgSender (Gen1RootUpgradeable.sol, lines 104-106) reads that appended address only on a self-call (ContextMixinUpgradeable.sol, lines 4-23), else msg.sender. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails and the call reverts. approve, setApprovalForAll, transferFrom, safeTransferFrom and burn all act for _msgSender, so a holder calling directly keeps every action. The contract is not paused at the block; pause would stop transfers on both paths alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code.
- Ruled out: a function where the signature is the only way to act: every function reachable by a relayed call is also callable directly, with _msgSender equal to msg.sender.
- Ruled out: the implementation address itself: another row removed it as not in use; this proxy is where the collection lives (name, supply and domain separator read here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
