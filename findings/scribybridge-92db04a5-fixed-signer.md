---
id: scribybridge-92db04a5-fixed-signer
format: 2
title: Bridge deposits lock for good once one fixed cosigner's account takes real code
status: confirmed
severity: CRITICAL
justification: "Refunds need a cosigner fixed in the code; users can't make it vouch, and nobody can replace it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  name: "ScribyBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Keep the cosigner's account free of code; deploy a bridge whose cosigner can be replaced before it holds users' coins."
evidence_level: source
checks:
- id: cosigner
  call: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  fn: cosignerSigner()(address)
  is: "0xe1c7290517a3eb301d703eb1e6a01d829ee20134"
  says: "the cosigner this bridge trusts"
  for: [what, evidence-2, notes]
- id: fixed
  source: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  file: contracts/ScribyBridge.sol
  line: 170
  has: "address public immutable cosignerSigner;"
  says: "the cosigner is part of the deployed code, so no function replaces it"
  for: [what, evidence-2, justification, action, notes]
- id: refund
  source: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  file: contracts/ScribyBridge.sol
  lines: [468, 478]
  has: "_requireCosigner(_refundDigest(id, token, requester, amount), cosignerSig);"
  says: "a refund of a user's tokens needs the cosigner's signature"
  for: [what, evidence-1, justification, notes]
- id: sent
  source: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  file: contracts/ScribyBridge.sol
  lines: [446, 452]
  has: "_requireCosigner(_paidDigest(id, btcTxid), cosignerSig);"
  says: "so does marking a transfer as sent, the only other end of a request"
  for: [what, notes]
- id: check
  source: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  file: contracts/ScribyBridge.sol
  lines: [947, 950]
  has: "signer != cosignerSigner) revert BadCosignerSignature();"
  says: "the signature is recovered with ECDSA and must be the cosigner's; no account with code is asked"
  for: [what, evidence-1, notes]
- id: release
  source: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  file: contracts/ScribyBridge.sol
  lines: [494, 503]
  has: "onlyAttester nonReentrant"
  says: "the attester's release pays only from tokens already marked as sent, not from a waiting request"
  for: [notes]
- id: cosigner-code
  code: "0xe1c7290517a3eb301d703eb1e6a01d829ee20134"
  is: empty
  says: "the cosigner is a plain account today"
  for: [notes]
- id: requests
  call: "0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218"
  fn: requestCount()(uint256)
  is: 0
  says: "no user has made a request yet"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund/markSent require immutable cosigner ECDSA; release only attester+verifier from outstanding; no admin path pays pending; no requests yet."
  claims: "a518cc32a4a2a737e235c2ebe03e8d1c4b1c755de16bc8a1a3d4b0b45f3d8bcc"
related: []
---

## What happens

ScribyBridge holds users' tokens while they cross to Bitcoin. Only a cosigner fixed in the code can confirm a transfer or approve a refund, and its signature is checked with ECDSA only. If its account takes real code, waiting tokens lock: users can't make it vouch, and no function replaces it.

## Evidence

- In the [source](https://etherscan.io/address/0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218#code), refund returns a user's tokens only with the cosigner's signature, recovered with ECDSA.
- [The cosigner](https://etherscan.io/address/0xe1c7290517a3eb301d703eb1e6a01d829ee20134) is an immutable set at deployment; the admin can change the attester and the release verifier, not this key.

## Reviewer notes

### Mechanism

bridgeToBitcoin takes the user's tokens and stores a Pending request. A request ends in markSent or refund, and both call _requireCosigner (line 947), which compares an OpenZeppelin ECDSA recovery with the immutable cosignerSigner. release is for the way back: the attester sends it with the release verifier's signature, and it pays only out of `outstanding`, which markSent fills. linkRune and markReturned need the cosigner too, so no new coin can be linked either. Anyone may submit the cosigner's signature. Under the amended EIP-8151 it recovers to nothing once the cosigner's account has real code, unless that code vouched in the same transaction; the submitter loses and can't bring that about: third-party.

### Checks

- eth_getCode at block 26,720,000: 14,253 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,720,000: 0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795
- Sourcify for 0x92db04a51cd79f65a7ff71d3e49bb8dc13e1d218: verified, name ScribyBridge
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- The admin and guardian functions, read in the source: fees, caps, pausing, enabling a coin, the attester, the release verifier, the fee sinks. None pays a waiting request.
- The source calls the cosigner a canister's threshold key on another chain; whether that canister can ever give its Ethereum address code is not established.
- No coin is linked and no request exists at the block; an address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.
