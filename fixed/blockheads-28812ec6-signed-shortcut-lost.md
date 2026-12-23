---
id: blockheads-28812ec6-signed-shortcut-lost
format: 2
title: Blockheads holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path, by moving its account to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  name: Blockheads
  code: verified
  code_url: https://etherscan.io/address/0x28812ec6e46c3e5093de25e954a026ff99a57d53#code
  copies: 1
  admin: '0x521817f39b9dfd290b7286b57f1dd2b0e2fb0304'
value:
  usd: 1263
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve and transfer Blockheads by direct call, not through executeMetaTransaction, once the account takes
  real code.
evidence_level: source
checks:
- id: verify
  source: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the signer is recovered with ecrecover and compared with the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended
  for:
  - what
- id: msgsender
  source: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this))
  says: when the contract calls itself, the user is read from the end of the call data
  for:
  - evidence-2
  - what
- id: direct
  source: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the caller, whether relayed or called directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xfer-direct
  source: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the caller, whether relayed or called directly
  for:
  - action
- id: no-1271
  bytecode: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28812ec6e46c3e5093de25e954a026ff99a57d53'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28812ec6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Blockheads holders whose accounts take real code lose relayed transfers. Blockheads lets a holder
    approve or transfer through a relayed ECDSA-signed meta transaction, or by a direct call. A holder whose account
    takes real code can no longer relay; an EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.sol:97-104 requires ecrecover == userAddress, no isValidSignature selector; direct calls (ERC721.sol:138,158) remain; PQ-19 fits."
  claims: "57665e93f4f34d836204203f9e3fe6f1e802097122917e41b3e02419107f136c"
related: []
---

## What happens

Blockheads lets a holder approve or transfer through a relayed ECDSA-signed meta transaction, or by a direct call. A holder whose account takes real code can no longer relay; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x28812ec6e46c3e5093de25e954a026ff99a57d53#code) requires the ECDSA-recovered address to equal the holder; it never asks the holder's account.
- [setApprovalForAll](https://etherscan.io/address/0x28812ec6e46c3e5093de25e954a026ff99a57d53#code) acts for the caller, so a holder's own call needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed message for userAddress, calls verify, which compares ecrecover of the signature with userAddress (lines 97-104), then calls the contract itself with the function data plus userAddress appended (lines 61-63). _msgSender (ERC721Tradable.sol line 61, ContentMixin lines 11-13) takes the user from the end of the data when the caller is the contract itself. The OpenZeppelin ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom use _msgSender (ERC721.sol lines 116, 138, 158, 183), so they run for the signer. The same functions are public and run for the caller when called directly. Under EIP-8151 ecrecover returns nothing for a holder with real code, so only the relayed path fails. No ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and verify has no such branch.
- Ruled out: a lock: the same approve and transfer functions stay open by a direct call, and nothing here holds a holder's tokens in escrow.
- Ruled out: setName, swapParts and swapProfessions through the relay: they test msg.sender, which is the contract itself in a relayed call, so they are not relayed functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
