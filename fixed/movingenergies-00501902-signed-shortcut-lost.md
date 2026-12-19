---
id: movingenergies-00501902-signed-shortcut-lost
format: 2
title: Relayed signed calls stop working for NFT holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path is lost when an account takes real code; the direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  name: MovingEnergies
  code: verified
  code_url: https://etherscan.io/address/0x00501902a2a5e249ec3133744bd5cb3d05eec032#code
  copies: 1
  upgradeable: 'no'
  admin: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send transfers, approvals and owner calls directly from the account, not as relayed signed calls, once it
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 99
  - 100
  has: ecrecover(
  says: verify compares the named signer with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 47
  - 50
  has: Signer and signature do not match
  says: executeMetaTransaction reverts unless the signature recovers to the named user
  for:
  - evidence-1
- id: relay
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract with the signer's address appended
  for:
  - what
- id: mixin
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: contracts/lib/ttt/TTTERC721Base.sol
  lines:
  - 121
  - 122
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is ContextMixin.msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: contracts/lib/opensea/ContextMixin.sol
  lines:
  - 7
  - 18
  has: sender = payable(msg.sender);
  says: a call not from the contract itself acts as the real caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers authorise _msgSender, so the holder can transfer by a direct call
  for:
  - action
  - what
- id: supply
  call: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token exists
  for:
  - what
- id: holder
  call: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
  says: token 1 belongs to the owner
  for:
  - what
- id: owner
  call: '0x00501902a2a5e249ec3133744bd5cb3d05eec032'
  fn: owner()(address)
  is: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
  says: the contract's owner
  for:
  - what
- id: ownercode
  code: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
  is: empty
  says: the owner's account has no code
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
- who: r-00501902, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MovingEnergies lets a relayer submit a call the user signed with ECDSA (executeMetaTransaction);
    every act it allows is open by direct call, authorised by msg.sender, and there is no ERC-1271 path. An account
    that takes real code loses only the relayed shortcut: a migration notice, PQ-19 INFORMATIONAL (was LOW). One
    token exists, held by the owner, a live account; it holds 0 ETH. Settled normally on the lead''s ruling; the
    refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks only ecrecover == userAddress (NativeMetaTransaction.sol:47-50,99-100); ContextMixin falls back to msg.sender, so direct calls stay open"
  claims: "a943fb4e47e3bae1efc9ae9223545b82a06a47e6346caadb28704520b61a0443"
related: []
---

## What happens

This NFT contract lets anyone relay a call that a user signs with ECDSA; it then runs as that user. A user whose account takes real code loses this path but can still call every function directly; an EIP-7702 delegation keeps working. Its one token belongs to the owner, an account with no code.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x00501902a2a5e249ec3133744bd5cb3d05eec032#code) requires the address ecrecover returns to equal the user named in the call.
- [msgSender](https://etherscan.io/address/0x00501902a2a5e249ec3133744bd5cb3d05eec032#code) takes the caller itself for any call that does not come from the contract, so direct calls stay open.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds the typed hash of (nonce, userAddress, functionSignature), and verify (lines 90-106) requires userAddress == ecrecover(hash, v, r, s). On a match it bumps the nonce and calls the contract itself with userAddress appended (lines 62-64). _msgSender (TTTERC721Base.sol, line 121-122) uses ContextMixin.msgSender, which reads the appended address only when msg.sender is the contract and otherwise returns msg.sender (ContextMixin.sol, lines 7-18). ERC721 transfers, approvals and burn, and Ownable's onlyOwner, all use _msgSender, so every act reachable by a relayed call is also reachable by a direct call from the same account. At the block totalSupply is 1 and token 1 belongs to the owner 0xada17e16…9859, which has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify compares only the ecrecover result (lines 96-105); none exists, so the relayed path is lost for them.
- Ruled out: funds locked: the contract holds no ETH or priced tokens, and direct calls reach every function the relay reaches.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (Solidity ecrecover forwards all gas) and no signature another party holds is re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
