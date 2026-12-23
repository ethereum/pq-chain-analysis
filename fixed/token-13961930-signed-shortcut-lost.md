---
id: token-13961930-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1396193092d3351c5fefe7fa828b6e83cff8f010'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0#code
  proxy_of: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6022dd6687836f697753cf1e8fefab427afecc67'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate with a direct delegate call, not delegateBySig, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 167
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 170
  has: if (recoveredAddress == address(0) || recoveredAddress != _from) revert INVALID_SIGNATURE();
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 153
  has: if (block.timestamp > _deadline) revert EXPIRED_SIGNATURE();
  says: the only time guard is the signature's own deadline
  for:
  - what
- id: nonce
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 162
  has: nonces[_from]++
  says: the holder's nonce is used and incremented per signature
  for:
  - what
- id: direct
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 133
  has: function delegate(address _to) external {
  says: delegate is open to any caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-body
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 134
  has: _delegate(msg.sender, _to);
  says: delegate does the same act for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/token/Token.sol
  line: 534
  has: if (msg.sender != owner()) revert ONLY_OWNER();
  says: only the owner can upgrade the token
  for:
  - notes
- id: impl
  storage: '0x1396193092d3351c5fefe7fa828b6e83cff8f010'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  says: the proxy's EIP-1967 implementation slot points to the Token code
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1396193092d3351c5fefe7fa828b6e83cff8f010'
  fn: owner()(address)
  args: []
  is: '0x6022dd6687836f697753cf1e8fefab427afecc67'
  says: the token has an owner at the block, who can upgrade it with a registered implementation
  for:
  - notes
- id: supply
  call: '0x1396193092d3351c5fefe7fa828b6e83cff8f010'
  fn: totalSupply()(uint256)
  args: []
  is: 644
  says: 644 tokens exist whose votes can be delegated
  for:
  - what
- id: sel
  selector: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  fn: delegateBySig(address,address,uint256,uint8,bytes32,bytes32)
  says: the code the proxy runs has delegateBySig
  for:
  - notes
- id: no-1271
  bytecode: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  has: 1626ba7e
  absent: true
  says: the code the proxy runs holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  has: 0b135d3f
  absent: true
  says: nor the selector in its shifted form
  for:
  - what
- id: votes
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  line: 15
  has: abstract contract ERC721Votes is IERC721Votes, EIP712, ERC721 {
  says: the token is an ERC-721 with voting weight
  for:
  - what
- id: entry
  source: '0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 144
  - 151
  has: function delegateBySig(
  says: delegateBySig is external with no check on the sender, so anyone can submit the signature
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
- who: r-13961930, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Governance NFT Token proxy (644 tokens): delegateBySig ECDSA-only beside delegate, live, nothing
    pauses it. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig requires ecrecover == holder, delegate direct; impl slot and 644 supply read; no pause in source"
  claims: "c9adf81d96350bff512ff51f55afb10215eebd5318a3a6386d0947b26d804950"
related: []
---

## What happens

This governance NFT (644 tokens) lets a holder delegate votes by an ECDSA signature anyone submits; nothing pauses it. The signer must be the holder; ERC-1271 is not asked. A holder whose account takes real code loses this path; delegate by direct call and EIP-7702 delegations keep working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x0e7bbc0123f5a9d6526c44d58273a8889d6f35b0#code) requires the ecrecover signer to equal the holder; delegate does the same by a direct call.
- The [proxy](https://etherscan.io/address/0x1396193092d3351c5fefe7fa828b6e83cff8f010#code) runs that code: its implementation slot points to it.

## Reviewer notes

### Mechanism

delegateBySig (src/lib/token/ERC721Votes.sol, lines 144-174) checks the signature's own deadline (line 153), builds the EIP-712 digest with the holder's nonce, which it increments (line 162), recovers the signer with ecrecover (line 167) and requires it to equal _from (line 170), then calls _delegate(_from, _to). delegate (lines 133-135) calls _delegate(msg.sender, _to), the same act by a direct call. The path has no pause or switch: the deadline and the nonce are per signature. The proxy's EIP-1967 slot points to this code; at the block the token has an owner and 644 tokens, so it is in use and the signed path is live. Upgrades need the owner and an implementation the manager registered (Token.sol, lines 532-538).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17/PQ-16: the recovered address is compared with the holder named in the call, and delegate (line 133) lets the holder do the same act directly, so it is a signed shortcut.
- Ruled out: An ERC-1271 path for holders with real code: delegateBySig has none (lines 144-174), and the runtime code holds no isValidSignature selector.
- Ruled out: A switch on the signed path: none in delegateBySig; Token.sol does not override delegate or delegateBySig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
