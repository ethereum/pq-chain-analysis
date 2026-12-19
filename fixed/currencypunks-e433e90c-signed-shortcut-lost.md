---
id: currencypunks-e433e90c-signed-shortcut-lost
format: 2
title: CurrencyPunks relayed calls stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Relayed signed calls stop for a holder that moves to real code; direct calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  name: CurrencyPunks
  code: verified
  code_url: https://etherscan.io/address/0xe433e90c5b898819544346e73a501d9e8013dbd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x951d038ebe709fa89440b6569982c34add1c1211'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 59
impact: liveness
action: Tell holders to act by direct calls, not relayed signed calls, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 105
  has: signer == ecrecover(toTypedMessageHash(digest), sigV, sigR, sigS);
  says: the relayed call is accepted only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 68
  - 69
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call is run on the contract itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 7
  - 18
  has: sender = payable(msg.sender);
  says: a caller other than the contract itself acts as msg.sender, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a token directly
  for:
  - action
  - what
- id: approve-all
  source: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own approval directly
  for:
  - action
- id: supply
  call: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens exist, the collection's cap
  for:
  - what
- id: direct-tx
  tx: '0x1d6e53dc0c2ccc732998bbaa615523f227f0717c4599db527ef38664101e4d06'
  to: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  ok: true
  says: a holder called the contract directly and the call succeeded at block 26,397,196
  for:
  - evidence-2
  - what
- id: direct-log
  logs: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 26397196
  to: 26397196
  topics:
  - '0x000000000000000000000000325fa8ec20640f0fa1a9275a52f8838faef0e99c'
  count: 1
  says: holder 0x325fa8ec20640f0fa1a9275a52f8838faef0e99c set an approval for all at block 26,397,196
  for:
  - evidence-2
  - what
- id: no-meta
  logs: '0xe433e90c5b898819544346e73a501d9e8013dbd8'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26395197
  to: 26397196
  count: 0
  says: no relayed call ran in the 2,000 blocks ending at the latest direct call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e433e90c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: CurrencyPunks executeMetaTransaction is ECDSA-only, direct calls
    open; candidate. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5719ee9ac000113f51d72bbac9d4a9c9832da027dbed5f7e79b5e95ff8156787"
related: []
---

## What happens

This fully minted NFT collection runs a holder's call that anyone relays with the holder's ECDSA signature. A holder whose account takes real code loses it but keeps direct calls; an EIP-7702 delegation still works. The relayed path is dormant (unused near the last direct call), open to any holder.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xe433e90c5b898819544346e73a501d9e8013dbd8#code) recovers the signer with ECDSA and runs the call as that holder.
- [A holder's direct approval](https://etherscan.io/tx/0x1d6e53dc0c2ccc732998bbaa615523f227f0717c4599db527ef38664101e4d06) shows the same acts work without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-74) takes a user address, a call and (v, r, s); verifySignature (line 105) requires ecrecover of the EIP-712 digest to equal that user, raises the nonce, then calls the contract itself with the user's address appended (lines 68-69). _msgSender (ERC721Tradable.sol line 107, ContentMixin.sol lines 7-18) reads the appended address only when the caller is the contract, else msg.sender. So every act reachable through the relay (transfers, approvals, mint, and the owner's claimHirst, mintToFund and ownership functions) is a public function the holder can call directly. Under EIP-8151 a holder whose account has real code recovers nothing and its relayed calls revert; direct calls are unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifySignature (NativeMetaTransaction.sol lines 96-106) has none.
- Ruled out: a rated issue: the recovery is a plain ecrecover with no fixed gas, and the signature is checked in the same call that uses it, so nobody else holds it to rely on later.
- Ruled out: recent relayed use: MetaTransactionExecuted logs read in 2,000-block windows from block 25,790,000 to 26,438,999 returned none; only the window ending at the latest direct call is a check.
- Ruled out: minting as a lost act: totalSupply is 10,000, the cap, so mint() reverts for everyone; transfers and approvals remain.

### Questions

- Confirm with a wider logs check that the contract emitted no MetaTransactionExecuted (topic 0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b) from block 25,790,000 to 26,438,999, so the dormancy covers the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
