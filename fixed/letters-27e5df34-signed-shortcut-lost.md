---
id: letters-27e5df34-signed-shortcut-lost
format: 2
title: Letters holders whose accounts take real code lose relayed meta-transactions
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed call stops when a holder's account takes real code; direct approve and transfer
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  name: Letters
  code: verified
  code_url: https://etherscan.io/address/0x27e5df34d7fcc72ae993e38c16becc952dcf5d10#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3dc79ac137aa88fb53020bab62897ddd99aae2ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve and transfer directly; the relayed path accepts only
  ECDSA.
evidence_level: source
checks:
- id: erc721
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: Letters.sol
  line: 11
  has: contract Letters is ERC721Tradable
  says: Letters is an ERC-721 collection
  for:
  - what
- id: relay-fn
  selector: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the relayed meta-transaction entry point
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a valid signature from the named user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: signer == ecrecover(
  says: verify recovers the signer with ecrecover and compares it with the user address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call appends the user address to the calldata
  for:
  - what
- id: msgself
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: ContentMixin.sol
  lines:
  - 11
  - 20
  has: if (msg.sender == address(this))
  says: a self-call reads the sender from the last 20 bytes of calldata
  for:
  - what
- id: msgdirect
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call returns the caller as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgoverride
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: ERC721Tradable.sol
  lines:
  - 91
  - 98
  has: return ContextMixin.msgSender();
  says: ERC-721 actions use ContextMixin's msgSender for the caller
  for:
  - action
  - evidence-2
  - what
- id: approve-fn
  selector: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: approve(address,uint256)
  says: the code has a public approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-auth
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: ERC721.sol
  lines:
  - 115
  - 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve authorises the sender as the token owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: transferFrom(address,address,uint256)
  says: the code has a public transferFrom function
  for:
  - action
  - evidence-2
  - what
- id: transfer-auth
  source: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  file: ERC721.sol
  lines:
  - 151
  - 155
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the sender against the token owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0F02919c164D282f25930940935160fB577b4c0F'
  is: 0x
  says: a direct approve call from the owner of token 1 succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-call
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  data: '0x23b872dd0000000000000000000000000f02919c164d282f25930940935160fb577b4c0f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0F02919c164D282f25930940935160fB577b4c0F'
  is: 0x
  says: a direct transferFrom call from the owner of token 1 succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: total-supply
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: totalSupply()(uint256)
  is: 6
  says: six tokens are minted
  for:
  - evidence-3
- id: owner1
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x0F02919c164D282f25930940935160fB577b4c0F'
  says: token 1 is owned by 0x0F02...4c0F
  for:
  - evidence-3
- id: owner2
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0xF0F225E01cf084d3C246Ad595Ab60d0D4F5b4c78'
  says: token 2 is owned by 0xF0F2...4c78
  for:
  - evidence-3
- id: owner3
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  is: '0xF0F225E01cf084d3C246Ad595Ab60d0D4F5b4c78'
  says: token 3 is owned by 0xF0F2...4c78
  for:
  - evidence-3
- id: owner4
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0xF0F225E01cf084d3C246Ad595Ab60d0D4F5b4c78'
  says: token 4 is owned by 0xF0F2...4c78
  for:
  - evidence-3
- id: owner5
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  is: '0xF0F225E01cf084d3C246Ad595Ab60d0D4F5b4c78'
  says: token 5 is owned by 0xF0F2...4c78
  for:
  - evidence-3
- id: owner6
  call: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: ownerOf(uint256)(address)
  args:
  - 6
  is: '0xF4959E582AdC2D90a1B71D7E283d885225bcEBdb'
  says: token 6 is owned by 0xF495...EBdb
  for:
  - evidence-3
- id: owner1-code
  code: '0x0f02919c164d282f25930940935160fb577b4c0f'
  is: empty
  says: the owner of token 1 has no code
  for:
  - evidence-3
- id: owner2-code
  code: '0xf0f225e01cf084d3c246ad595ab60d0d4f5b4c78'
  is: empty
  says: the owner of tokens 2-5 has no code
  for:
  - evidence-3
- id: owner3-code
  code: '0xf4959e582adc2d90a1b71d7e283d885225bcebdb'
  is: empty
  says: the owner of token 6 has no code
  for:
  - evidence-3
- id: no-1271
  selector: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - notes
- id: no-1271-legacy
  selector: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature function
  for:
  - notes
- id: not-proxy
  storage: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: code
  code: '0x27e5df34d7fcc72ae993e38c16becc952dcf5d10'
  is: contract
  bytes: 8830
  says: the address holds the collection contract code itself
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
- who: r-27e5df34, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Letters ERC-721 at 0x27e5df34d7fcc72ae993e38c16becc952dcf5d10: executeMetaTransaction recovers
    the signer with ecrecover and requires it to equal the named user address, then self-calls with the user address
    appended so _msgSender acts for that user; approve and transferFrom are public and act for _msgSender directly.
    A holder whose account takes real code loses the relayed path, while an EIP-7702 delegation keeps working and
    direct approve/transferFrom still work. LOW -> INFORMATIONAL PQ-19, liveness. At the block 6 tokens are minted
    and owned by 3 code-less accounts; the contract is not a proxy, holds no ETH or priced tokens, has no ERC-1271
    selector and forwards all gas to ecrecover. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: executeMetaTransaction recovers the signer with ecrecover and requires equality with the named user, direct approve and transferFrom act for _msgSender, six tokens are owned by code-less accounts, and no ERC-1271 selector exists."
  claims: "ae1fee94337279ffcb4e9e8d94a0fca32770dc3df2c438c5d60d5abe1c9b3db9"
related: []
---

## What happens

Letters is an ERC-721 collection where a holder can approve or transfer a token through a relayed call signed with ECDSA. Once the holder's account takes real code the relayed call fails; an EIP-7702 delegation still works, and calling approve or transfer directly still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x27e5df34d7fcc72ae993e38c16becc952dcf5d10#code) recovers the signer with `ecrecover` and requires it to equal the user address named in the call.
- The [source](https://etherscan.io/address/0x27e5df34d7fcc72ae993e38c16becc952dcf5d10#code) has public `approve` and `transferFrom` acting for `_msgSender()`, which returns the caller on a direct call.
- Six tokens are minted and three accounts with no code own them at the [contract](https://etherscan.io/address/0x27e5df34d7fcc72ae993e38c16becc952dcf5d10).

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) builds the EIP-712 digest from nonces[userAddress], userAddress and keccak256(functionSignature) (lines 69-83) and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 46-49). verify requires signer != 0 and signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS) (lines 89-105). On success it bumps the nonce and calls address(this) with functionSignature and userAddress appended (lines 60-63). ERC721Tradable overrides _msgSender() to ContextMixin.msgSender() (ERC721Tradable.sol lines 91-98), which returns msg.sender on a direct call and, when msg.sender == address(this), the last 20 bytes of msg.data (ContentMixin.sol lines 11-23). approve (ERC721.sol lines 111-120), setApprovalForAll (134-139), transferFrom (151-156) and safeTransferFrom (161-171) all act for _msgSender() and are public. Under EIP-8151 ecrecover returns no address once userAddress has real code, so verify fails and the relayed path stops; an EIP-7702 delegation still recovers, and direct calls are unchanged. No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for accounts with real code: neither isValidSignature selector is in the bytecode and verify only calls ecrecover.
- Ruled out: an unused implementation: the address is not a proxy (EIP-1967 implementation slot is zero) and holds the collection code itself; six tokens are minted and owned by three accounts with no code at the block.
- Ruled out: a signature checked later after another party relied on it: executeMetaTransaction verifies and uses the signature in the same call.
- Ruled out: something failing on activation day with nobody migrating: verify calls the Solidity ecrecover builtin directly with no gas cap, so code-less signers still recover.
- Ruled out: a second signed path: the only ecrecover call in the verified source is verify in NativeMetaTransaction; the OpenSea proxy whitelist in isApprovedForAll reads the registry mapping and recovers no signature here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
