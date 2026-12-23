---
id: stellaluna-386a5cff-signed-shortcut-lost
format: 2
title: StellaLuna NFT holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path breaks for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  name: StellaLuna
  code: verified
  code_url: https://etherscan.io/address/0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19bb9296a7a093c3a78f6f435e42f75c4e5248ef'
value:
  usd: 920
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer ==
  says: verify requires the named user to equal the address ecrecover returns, with no other way to sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs any function of the contract with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  file: contracts/common/ContextMixin.sol
  lines:
  - 10
  - 22
  has: sender = payable(msg.sender);
  says: the sender is the appended user for relayed calls, else the direct caller
  for:
  - justification
  - what
- id: direct
  source: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: a holder can transfer by calling directly
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e'
  fn: totalSupply()(uint256)
  is: '7'
  says: 7 tokens exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-386a5cff, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StellaLuna (verified): executeMetaTransaction checks the named user only against ecrecover (no
    ERC-1271, no fixed gas); holders can still transfer and approve directly. Not paused, 7 tokens exist; its 0.51
    ETH only operators withdraw. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed calls that check the user named in the call with ecrecover sit beside direct ERC721 calls checked on _msgSender, which is PQ-19, an INFORMATIONAL migration notice with liveness impact; every claim is backed by source or call checks that passed at the block."
  claims: "ae2db505d7c8953bed9d39befc0a10992537bd615c3fadd93bcb80a218ddde48"
related: []
---

## What happens

This NFT contract runs its functions for a user via a relayer when the user signs the call with ECDSA. A user whose account takes real code loses that path; an EIP-7702 delegation keeps it. Direct calls, such as a transfer, still work. It is not paused; 7 tokens exist.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x386a5cff0d1c3a933e7d11f5c7b8b0f420339d7e#code) requires the named user to equal the address ecrecover returns, then calls the function as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds an EIP-712 hash of the user's nonce and call data, and verify (lines 89-105) requires the named userAddress to equal ecrecover's result. It then calls address(this) with the user's address appended; msgSender (ContextMixin.sol) reads that address as the sender when the caller is the contract itself, else msg.sender. ERC721 transferFrom and approve check _msgSender, so a holder calling directly does the same acts without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 89-105).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (lines 98-104).
- Ruled out: copies or proxies: runs.tsv lists no proxy, copy or delegate running this code; the address is used on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
