---
id: contract-daf0925a-rotate-signer-before-migrating
format: 2
title: NFT mint trusts an owner key that must move before it takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner's signatures stop counting once its account takes real code; it can pass ownership on first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  code: bytecode
  code_url: https://etherscan.io/address/0xdaf0925aca005ab00c2f9d286dedb6c507f8117b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8b29730016e69ec89bd4672f55004555cd96ca6'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pass ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: mintcmp
  bytecode: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  has: 60006108df6108958661127e565b85858080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f820116905080830192505050505050506112b4565b90506108e9610b7f565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461095657
  says: in the mint, the signature is hashed with the signed-message prefix, recovered, and compared with the stored
    owner
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  has: 5b600060018888888860405160008152602001604052604051611f4f94939291906132dd565b6020604051602081039080840390855afa15
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: ownerread
  bytecode: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  has: 5b6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1690509056
  says: the owner is read from storage slot 7
  for:
  - evidence-1
- id: onlyowner
  bytecode: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  has: 5b61136261104a565b73ffffffffffffffffffffffffffffffffffffffff16611380610b7f565b73ffffffffffffffffffffffffffffffffffffffff16146113df57
  says: ownership changes need the caller to equal the stored owner
  for:
  - action
  - justification
- id: setowner
  bytecode: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  has: 5b6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905081600760006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the setter writes the new owner into slot 7
  for:
  - action
  - justification
- id: transfer
  selector: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  fn: transferOwnership(address)
  says: the contract has transferOwnership
  for:
  - action
- id: owner
  call: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  fn: owner()(address)
  is: '0xb8b29730016e69ec89bd4672f55004555cd96ca6'
  says: the owner is this account
  for:
  - action
  - what
- id: ownereoa
  code: '0xb8b29730016e69ec89bd4672f55004555cd96ca6'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xb8b29730016e69ec89bd4672f55004555cd96ca6'
  is: 2
  says: the owner's account has sent transactions
  for:
  - action
- id: tx
  tx: '0xfca63a57791430819d68f034c448ac0d534db79ae98ea717cc8efc03178656af'
  to: '0xdaf0925aca005ab00c2f9d286dedb6c507f8117b'
  ok: true
  says: a call to the contract succeeded in March 2025
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-daf0925a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the contract has had no call since April 2025 (0 in 90 days); the card should state it
    is dormant while an owner could restart it (rule: dormant notices state the dormancy)'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT mint (13,144 bytes, no proxy, owner is a plain account with 2 transactions sent, holds
    about 0.0004 ETH from mint fees): the mint 0x2b3b90c4 recovers the signer with OpenZeppelin ECDSA (ecrecover,
    all gas forwarded) and requires it to equal the stored owner; only transferOwnership (owner-only) replaces it;
    no ERC-1271 selector: INFORMATIONAL PQ-17 notice, candidate (unverified code). Refuter disagreed on one point:
    the card does not say the contract is dormant. It shows Activity 0 transactions in 90 days in its header and
    cites a March 2025 call as its last evidence; that is all the state a check can back (the 90-day count is the
    study''s data), so no sentence added. whose left empty (the author could not show whose the mint fees are).'
related: []
---

## What happens

This NFT contract mints a token when the caller pays 0.0001 ETH and brings a signature from its owner key. If the owner's account takes real code, its signatures stop counting and signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [The mint](https://etherscan.io/address/0xdaf0925aca005ab00c2f9d286dedb6c507f8117b#code) recovers the signer with ECDSA and requires it to equal the stored owner.
- [A call to the contract](https://etherscan.io/tx/0xfca63a57791430819d68f034c448ac0d534db79ae98ea717cc8efc03178656af) succeeded in March 2025.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. Selector 0x2b3b90c4 (payable, requires 0.0001 ETH, a fresh message hash and a fresh URI) takes (address to, string uri, bytes32 hash, bytes signature). It checks the signature with the Ethereum-signed-message prefix and OpenZeppelin ECDSA (staticcall to precompile 1 forwarding all gas, no fixed amount), then requires recovered == owner(), read from slot 7. No ERC-1271 branch. transferOwnership(address) (0xf2fde38b) requires msg.sender == owner and a non-zero new owner, then writes slot 7. The owner 0xb8b2...6cA6 is a plain account with no code at the block, nonce 2. The dossier lists no call in the 90 days to the block and four recoveries of this owner between blocks 22,050,050 and 22,095,418 (leads, not re-run). Contract holds 0.0004 ETH; I found no withdrawal selector but did not check every path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas (PQ-14): the precompile call forwards all remaining gas (precompile check), so nothing fails under the change by itself.
- Ruled out: ERC-1271: the mint compares the recovered address with the owner and makes no call to it; no isValidSignature selector is in the code.
- Ruled out: Unused code / proxy: this address is the code in use; no proxy slots, no copies in the dossier.
- Ruled out: Owner already real code: the owner has no code (ownereoa).
- Ruled out: Whose money: the 0.0004 ETH held is from mint fees; I cannot show whose it is, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
