---
id: hightablevip-2a6ba34b-rotate-signer-before-migrating
format: 2
title: HightableVIP whitelist mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  name: HightableVIP
  code: verified
  code_url: https://etherscan.io/address/0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b#code
  copies: 1
  admin: '0x48cb70861b3a6c012b621539ced6d60c9ed39431'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Set a new whitelist signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  file: HightableVIP.sol
  line: 2362
  has: return ethHashMessage.recover(_signature) == globalInfo.whitelistSigner;
  says: the signature is recovered with ECDSA and compared with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  file: HightableVIP.sol
  lines:
  - 2374
  - 2390
  has: if (!isAuthorized(msg.sender, _allowAmount, _expireTime, _signature)) revert IncorrectSignature();
  says: the paid whitelist mint to the caller reverts unless the signature is the signer's
  for:
  - what
  - whose
- id: rotate
  source: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  file: HightableVIP.sol
  lines:
  - 2246
  - 2247
  has: globalInfo.whitelistSigner = _newWhitelistSigner;
  says: the owner-only setWhitelistSigner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  fn: owner()(address)
  is: '0x48cb70861b3a6c012b621539ced6d60c9ed39431'
  says: the owner who can set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x48cb70861b3a6c012b621539ced6d60c9ed39431'
  is: empty
  says: the owner is a key without code
  for:
  - action
- id: signer
  call: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  fn: globalInfo()(address,address,address,uint64,uint64,bool)
  is:
  - '0x177ce71f45990ea6361c8d0f01de4885fbf7e933'
  - '0x0000000000000000000000000000000000000000'
  - '0x5eda42b871acc951b9b730806f0a746d93879d08'
  - 0
  - 18446744073709551615
  - true
  says: the stored signer is set and the whitelist window runs from 0 to the maximum uint64
  for:
  - evidence-1
  - what
- id: window
  call: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  fn: totalSupply()(uint256)
  is: 1242
  says: 1,242 tokens minted, below the cap
  for:
  - what
- id: cap
  call: '0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b'
  fn: maxCollection()(uint256)
  is: 5566
  says: the cap is 5,566 tokens
  for:
  - what
- id: signercode
  code: '0x177ce71f45990ea6361c8d0f01de4885fbf7e933'
  is: empty
  says: the signer has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a6ba34b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: isAuthorized compares the ECDSA-recovered address with the stored whitelist signer (line 2362), whitelistMint reverts otherwise (2374-2390), the window and cap reads show the mint open, the signer has no code, and the owner, a live key without code, can replace the signer (2246-2247)."
  claims: "1a89075fbec4251b61f63efb226ea3861b13ccb00e69d1ec10dff13808966536"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized recovers the eth-signed message with ECDSA and compares it with globalInfo.whitelistSigner (HightableVIP.sol:2362), and whitelistMint reverts IncorrectSignature otherwise (2374-2390); setWhitelistSigner is onlyOwner (2246-2247) with a codeless owner (nonce 115) who can rotate the key first; the signer is a codeless key (nonce 0, presumed live), the whitelist window is open (0 to max uint64) and 1,242 of 5,566 tokens are minted"
  claims: "1a89075fbec4251b61f63efb226ea3861b13ccb00e69d1ec10dff13808966536"
related: []
---

## What happens

This NFT sells whitelist mints to buyers who show a signature from one stored signer key, checked with ECDSA. The whitelist window is open at this block. If the signer's account takes real code, every whitelist mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b#code) requires the recovered address to equal the stored whitelist signer.
- [setWhitelistSigner](https://etherscan.io/address/0x2a6ba34b90aa8a98c5a13bd1ca234ee125abec3b#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

whitelistMint (lines 2374-2391) checks supply, the whitelist window, the expiry and the per-buyer allowance, then calls isAuthorized (lines 2358-2363), which hashes buyer, allowance and expiry as an eth-signed message, recovers it with OpenZeppelin ECDSA (plain ecrecover, all gas forwarded) and compares it with globalInfo.whitelistSigner. A mismatch reverts IncorrectSignature. setWhitelistSigner (line 2246) is onlyOwner and overwrites the signer. At the block the signer is 0x177ce71f..., an account with no code and nonce 0 (a server key that only signs); the window runs from 0 to the maximum uint64, and 1,242 of 5,566 tokens are minted. The owner is an account with no code and nonce 115.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isAuthorized has only the ECDSA comparison (lines 2358-2363).
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, which forwards all gas (line 1239).
- Ruled out: a closed path: the whitelist window ends at the maximum uint64 and supply is not reached, so the signed path is open.
- Ruled out: a signature another party holds and the contract checks later: a buyer's signature is used once at mint, so the signer migrating only stops new whitelist mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
