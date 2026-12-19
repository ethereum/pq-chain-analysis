---
id: creature-dc6acc7e-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the collection's relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bc0affd13afccb0f3cfcea0d3934f865e1fab56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls to the token keep
  working.
evidence_level: source
checks:
- id: relay-fn
  selector: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the relayed-call entry
  for:
  - what
- id: entry-verify
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: every relayed call first requires the signature check for the user it names
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: the relay recovers the signer with ECDSA and requires it to equal the user the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-exec
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the relay calls itself with the named function and the user's address appended
  for:
  - what
- id: who-relay
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: contracts/ERC721Tradable.sol
  lines:
  - 100
  - 107
  has: return ContextMixin.msgSender();
  says: the token's functions read the caller from the relay's appended address
  for:
  - what
- id: who-direct
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: a direct call acts as the calling account itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: the token's transfer checks the caller; a direct call needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-fn
  source: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 138
  has: _setApprovalForAll(_msgSender(), operator, approved)
  says: the token's approval for all acts on the caller directly
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6'
  fn: totalSupply()(uint256)
  is: 64
  says: 64 tokens of the collection exist at the block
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
- who: r-0xdc6acc7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ERC721 collection (OpenSea creatures sample code) whose executeMetaTransaction relay recovers
    the holder''s ECDSA signature and requires it to equal the user the call names, with the token''s own functions
    open to direct calls. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice: a holder
    loses only the relayed call, and only once its own account takes real code; the direct call keeps working and
    an EIP-7702 delegation still recovers. Fix: tell holders relayed calls stop once their account takes real code.
    Author''s finding and refuter''s independent checks agree (no ERC-1271 selector in the code, no other recovery
    in the source, no guard before the recovery, 64 tokens exist, $0 held); no correction was needed; source and
    chain name no team.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the relay's verify needs ECDSA-recovered signer == named user (NativeMetaTransaction.sol:46-49,97-104) while direct transferFrom/approve need no signature; no guard, no duplicate."
  claims: "76e46271d2fc3c9f919fd9fc8bd009c0f7bbfc0ffc13d149318e3a2a790a32e8"
related: []
---

## What happens

The collection lets a holder act through a relayed call whose ECDSA signature must recover the holder's address, or by calling the token's functions directly. A holder whose account takes real code can no longer use the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6#code) recovers the signer with ECDSA and requires it to equal the user the call names.
- [transferFrom](https://etherscan.io/address/0xdc6acc7e6bf96c0b71c3429b7030b7d6fee3d3a6#code) checks only the caller, so a holder's direct call needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) takes the user, the function to run and (v, r, s); line 46 requires verify to pass, and verify (lines 89-105) recovers the signer with ecrecover over the EIP-712 digest and requires it to equal the user the call names. On a match it calls itself with the function and the user's address appended (lines 60-63). The token's functions read the caller through ContextMixin (ERC721Tradable.sol, lines 100-107): the appended address for the relay's inner call, the message sender for a direct call. So transferFrom, safeTransferFrom, approve, setApprovalForAll, the owner's burnToken and the open mintTo act as the named user when relayed, and as the caller when called directly. Under EIP-8151 ecrecover returns no address for an account with real code, so a holder whose account takes real code fails the equality and every relayed call reverts; an EIP-7702 delegation still recovers. A direct call needs no signature and keeps working. The relay has no pause or guard between its entry and the recovery, and the nonce is per user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account has code: neither isValidSignature selector is in the runtime code.
- Ruled out: another signature check beside the relay: ecrecover appears once in the verified source, in the relay's verify.
- Ruled out: a guard or pause between the relay's entry and its recovery: none in the source, and the nonce is per user.
- Ruled out: an unused contract: 64 tokens exist at the block (totalSupply), so the collection is in use.
- Ruled out: no calls to this address in the 90 days to the block (the scaffold's read); both paths stay open at it.
- Ruled out: a copy of this code elsewhere: the scaffold read no copies and no dependents of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
