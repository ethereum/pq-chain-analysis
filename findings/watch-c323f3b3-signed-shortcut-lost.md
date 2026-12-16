---
id: watch-c323f3b3-signed-shortcut-lost
format: 2
title: Gen Watch holders lose the gasless relay if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The relay needs ecrecover to return the holder's address; real account code stops that, and direct
  calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  name: Watch
  code: verified
  code_url: https://etherscan.io/address/0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2f197df24f15d989caae47c4d950d1947ec4eace'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move or approve your Watch tokens by calling the collection directly from your account; the relay stops
  once it takes real code.
evidence_level: source
checks:
- id: code
  code: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  is: contract
  bytes: 9610
  says: the address runs this 9,610-byte contract at the block
  for:
  - notes
- id: relay
  selector: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry point
  for:
  - evidence-1
  - what
- id: relay-verify
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay runs only when the named user's signature verifies
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 105
  has: signer == ecrecover(
  says: verification recovers the signature with ecrecover and requires the result to equal the user the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inner-call
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the relay runs the signed call from the contract to itself with the user's address appended
  for:
  - what
- id: sender-override
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: ERC721Tradable.sol
  lines:
  - 99
  - 106
  has: return ContextMixin.msgSender();
  says: the token's sender checks resolve through this override
  for:
  - notes
- id: direct
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: a call from any account other than the contract itself is checked as its own sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-sender
  source: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  file: ERC721.sol
  lines:
  - 151
  - 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the resolved sender against the token's owner or approval
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - notes
- id: name
  call: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: name()(string)
  is: Gen Watch
  says: the token names itself Gen Watch at the block
  for:
  - notes
- id: supply
  call: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: totalSupply()(uint256)
  is: 235
  says: 235 tokens are minted at the block
  for:
  - evidence-3
  - whose
- id: self-balance
  call: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  is: 0
  says: the collection holds none of its own tokens
  for:
  - evidence-3
  - whose
- id: owner
  call: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: owner()(address)
  is: '0x2f197df24f15d989caae47c4d950d1947ec4eace'
  says: the collection's owner at the block
  for:
  - evidence-3
- id: owner-balance
  call: '0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f197df24f15d989caae47c4d950d1947ec4eace'
  is: 51
  says: the owner account holds 51 of the minted tokens
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c323f3b3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gen Watch NFT collection (235 minted, /bin/bash held): holders relay transfer, approve and burn through
    executeMetaTransaction, which recovers the holder''s ECDSA signature with ecrecover and requires it to match
    the user named in the call; direct calls check msg.sender. Kept as a PQ-19 migration notice, INFORMATIONAL:
    a holder whose account takes real code loses only the gasless relay, direct calls keep working and an EIP-7702
    delegation still recovers; the relay holds no funds and no signature is checked after the fact. Fix: holders
    act by direct call before their account takes real code. No corrections: author and refuter agreed; the refuter
    re-ran every check including a live relayed eth_call at the block, and both ERC-1271 selectors are absent from
    the code.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim check-backed: verify recovers with ecrecover and compares to the named user, direct calls gate on msg.sender, both ERC-1271 selectors absent, relay live at the block"
  claims: "662c7ae912fe781b18b0a708e9d2343350cf61b251905c50869946d1c988c1d3"
related: []
---

## What happens

A holder can relay a transfer, approval or burn with the holder's ECDSA signature. The contract recovers it with ecrecover and requires it to match the named user. Real account code stops the match, so the relay fails; direct calls still work, and an EIP-7702 delegation still recovers.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27#code) recovers the signer with ecrecover and requires it to match the user named in the call.
- [transferFrom](https://etherscan.io/address/0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27#code) checks the direct caller, so a holder can still act from its own account.
- [The collection](https://etherscan.io/address/0xc323f3b39ab0779fc6300cad7d7e3f47c1b86c27#readContract) has 235 minted tokens at the block; it holds none of them and its owner holds 51.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) takes the user's address, the encoded function call and (v, r, s), rebuilds the MetaTransaction hash with the user's next nonce under the contract's EIP-712 domain, and reverts with 'Signer and signature do not match' unless verification passes. Verification (lines 89-105) requires the user address to be non-zero and to equal ecrecover of the typed hash. On a match the contract bumps the user's nonce, emits MetaTransactionExecuted and calls itself with the signed calldata and the user's address appended (lines 51-63). The token resolves the acting sender through ContextMixin (ERC721Tradable.sol, lines 99-106): inside that self-call it reads the appended address, and for any other caller it is msg.sender (ContentMixin.sol, lines 11-24). So transferFrom, approve, setApprovalForAll and burn accept either the relayed user or the direct caller. EIP-8151 makes ecrecover return nothing for an account holding real code, while an EIP-7702 delegation still recovers, so the relay fails for a holder whose account takes real code and the direct calls are untouched. The contract is not upgradeable and its code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: verification has none, and the runtime code holds neither isValidSignature selector.
- Ruled out: a second recovery on any path: the verified source contains exactly one ecrecover call, in the meta-transaction verification, and no other signature check.
- Ruled out: a failure for everyone from the higher recovery price alone: the precompile call gets all remaining gas, so no fixed gas amount breaks the relay.
- Ruled out: a signature the contract re-checks after acting (a voucher, a channel proof): the relay acts inside the same call and stores nothing to check later.
- Ruled out: the collection being retired: 235 tokens are minted at the block, none held by the collection itself and 51 by its owner, so other accounts hold 184; the row's 90-day window shows no transactions, and whether any holder has ever used the relay is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
