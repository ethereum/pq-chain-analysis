---
id: privateswap-bfcfa1d4-fixed-signer
format: 2
title: PrivateSwap's World ID bindings stop if its fixed issuer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the binding their orders need and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbfcfa1d41a7117088d993a145abcd2c6d332d433"
  name: "PrivateSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfcfa1d41a7117088d993a145abcd2c6d332d433#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the issuer's account free of real code (an EIP-7702 delegation works), or deploy with a new issuer first.
evidence_level: source
checks:
- id: recover
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 145
  has: if (err != ECDSA.RecoverError.NoError || signer != issuer) revert BadSignature();
  says: a binding needs an ECDSA signature that recovers to the issuer
  for: [evidence-1, what, justification]
- id: tryrecover
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 144
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: the binding signature is recovered with ECDSA only
  for: [evidence-1, what]
- id: immut
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 65
  has: address public immutable issuer;
  says: the issuer is immutable
  for: [justification, action, what]
- id: seal
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 182
  has: _live(msg.sender);
  says: sealing an order needs a live binding
  for: [what]
- id: run
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 208
  has: _live(wallet);
  says: running an order needs a live binding
  for: [what]
- id: expiry
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: src/helpers/PrivateSwap.sol
  line: 72
  has: uint256 public constant MAX_BINDING = 365 days;
  says: a binding lasts at most a year
  for: [what]
- id: issuer
  call: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  fn: issuer()(address)
  is: '0x39a5774e0d3f4c9c0b941bb0c1bdb0e11adafd4a'
  says: the issuer at the block
  for: [action]
- id: issuer-eoa
  code: '0x39a5774e0d3f4c9c0b941bb0c1bdb0e11adafd4a'
  is: empty
  says: the issuer has no code at the block
  for: [action, what]
- id: who-sends
  source: '0xbfcfa1d41a7117088d993a145abcd2c6d332d433'
  file: 'src/helpers/PrivateSwap.sol'
  line: 143
  has: '_hashTypedDataV4(keccak256(abi.encode(BINDING_TYPEHASH, msg.sender, tag, issuedAt, expiresAt)));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bind (PrivateSwap.sol:145) requires ECDSA.tryRecover to give the immutable issuer; seal and run need a live binding of at most 365 days"
  claims: "e874244afd7aa424287b87c91e066b24083407be1edcaf7bc474942ea12bf035"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the binding their orders need; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2fca3e960601f58f259c4b720c0de448854d0705291eb5207d53b722d8cfd0e6"
related: []
---

## What happens

PrivateSwap lets a wallet seal and run private orders only while it holds a World ID binding, and each binding needs an ECDSA signature by an issuer fixed at deployment. If the issuer takes real code, no new binding passes and swaps here stop as bindings expire. Users can't make the key vouch.

## Evidence

- [bind](https://etherscan.io/address/0xbfcfa1d41a7117088d993a145abcd2c6d332d433#code) recovers the binding signature with ECDSA and requires the immutable issuer.

## Reviewer notes

### Mechanism

bind (137-154) hashes the caller, tag and times as EIP-712 data and requires ECDSA.tryRecover (144) to give the issuer (145), which is immutable (65) and set in the constructor (128). seal (181-) and run (200-) both call _live (162-167), which needs an unexpired binding; a binding lasts at most MAX_BINDING, 365 days (72). The guardian can only block tags; nothing replaces the issuer. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Ruled out: an ERC-1271 path for an issuer with code: bind calls ECDSA.tryRecover only.
- Ruled out: a setter for the issuer: issuer is immutable.
- Not read here: the Mandate hook (0x0e35514b…) and the pool's other ways to swap; this card covers only this contract's path.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
