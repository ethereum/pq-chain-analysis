---
id: rarifundproxy-35ddefa2-rotate-signer-before-migrating
format: 2
title: Fund proxy refuses relayed deposits if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the trusted relay signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  name: RariFundProxy
  code: verified
  code_url: https://etherscan.io/address/0x35ddefa2a30474e64314aaa7370abe14c042c6e8#code
  copies: 1
  admin: '0x5ea4a9a7592683bf0bc187d6da706c6c4770976f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted relay signer with setGsnTrustedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  file: RariFundProxy.sol
  line: 8269
  has: if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) != _gsnTrustedSigner) return _rejectRelayedCall(0);
  says: a relayed call is rejected unless the ECDSA signature recovers the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  file: RariFundProxy.sol
  lines:
  - 8025
  - 8026
  has: function setGsnTrustedSigner(address newAddress) external onlyOwner {
  says: the owner can replace the trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  file: RariFundProxy.sol
  lines:
  - 8237
  - 8241
  has: rariFundManager.depositTo(_msgSender(), currencyCode, amount);
  says: deposit credits _msgSender, with no signature check
  for:
  - what
- id: msgsender
  source: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  file: RariFundProxy.sol
  lines:
  - 1064
  - 1066
  has: return msg.sender;
  says: a direct call (not from the relay hub) acts as its own sender
  for:
  - what
- id: owner
  call: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  fn: owner()(address)
  is: '0x5ea4a9a7592683bf0bc187d6da706c6c4770976f'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x5ea4a9a7592683bf0bc187d6da706c6c4770976f'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: signer
  storage: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  slot: '0x6d'
  is: '0x0000000000000000000000006beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  says: the trusted signer is set at the block
  for:
  - action
  - what
- id: signercode
  code: '0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  is: empty
  says: the trusted signer's account has no code at the block
  for:
  - notes
- id: hub
  call: '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the relay hub the proxy trusts
  for:
  - what
- id: hubbal
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35ddefa2a30474e64314aaa7370abe14c042c6e8'
  is: '0'
  says: the proxy has no gas deposit at the relay hub
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-35ddefa2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: RariFundProxy GSN relay checks a stored trusted signer; owner Safe can setGsnTrustedSigner;
    direct deposit needs no signature. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9544ce09852b6d10907ecf8fc7c3d13a6e1c2af106b98764c54c9935924c59c9"
related: []
---

## What happens

This fund proxy accepts a relayed call only when its stored trusted signer signs it with ECDSA. If that signer's account takes real code, relayed calls are refused; an EIP-7702 delegation keeps working, and deposit stays open by a direct call. It holds no gas deposit at its relay hub at the block.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x35ddefa2a30474e64314aaa7370abe14c042c6e8#code) rejects a relayed call unless its ECDSA signature recovers the stored trusted signer.
- [setGsnTrustedSigner](https://etherscan.io/address/0x35ddefa2a30474e64314aaa7370abe14c042c6e8#code) lets the owner, a Safe with a threshold of 2, replace that signer.

## Reviewer notes

### Mechanism

The relay hub stored in the proxy (slot 0x66, 0xd216...f494) calls acceptRelayedCall (lines 8247-8272), which hashes the relay request with the hub and proxy addresses, recovers approvalData with the library's ECDSA recover (lines 1235-1270; returns the zero address on failure) and rejects the call unless the result equals _gsnTrustedSigner (line 8269), then rejects a zero signer (line 8270). _gsnTrustedSigner sits in slot 0x6d (109) and holds 0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5, an account with no code and nonce 0 at the block. setGsnTrustedSigner (lines 8025-8028) is onlyOwner; owner() is a Safe 1.1.1 with threshold 2 of 7 owners. Under EIP-8151 a signer with real code makes recover return zero, so every relayed call is rejected; _msgSender (lines 1064-1070) returns msg.sender for direct calls, so deposit (lines 8237-8242) still works without a relay. The proxy has no gas deposit at the hub (balanceOf 0), so relays cannot be paid until someone deposits for it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: acceptRelayedCall has none (lines 8247-8272).
- Ruled out: an unset or migrated key: slot 0x6d holds a non-zero signer whose account has no code at the block.
- Ruled out: a path closed for good: the owner Safe can set a new signer and the hub accepts a deposit for the proxy, so the relayed path can be reopened.
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery has no fixed gas amount in this contract; the dossier lists no replays for it.
- Ruled out: funds held: the proxy holds no ETH and 1,210 wei of mUSD (dust); the owner can sweep tokens with forwardLostFunds (lines 8294-8300).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
