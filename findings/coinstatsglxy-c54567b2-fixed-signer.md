---
id: coinstatsglxy-c54567b2-fixed-signer
format: 2
title: CoinStats GLXY mint stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  name: CoinStatsGLXY
  code: verified
  code_url: https://etherscan.io/address/0xc54567b294d7ec7807529fbaec71d326543453c5#code
  copies: 1
  admin: '0xc6f9626a35bdb1b5ddc9e16eb266995195b2bdd0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 46
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while the remaining 18 tokens can be minted; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: mint
  source: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  file: contracts/CoinStatsGLXY.sol
  lines:
  - 84
  - 90
  has: verify(messageHash, signature),
  says: mint requires the signature check
  for:
  - evidence-1
  - what
- id: cap
  source: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  file: contracts/CoinStatsGLXY.sol
  line: 11
  has: uint16 private _maxSupply = 10000;
  says: the cap is 10,000
  for:
  - action
  - what
- id: ecdsa
  source: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  file: contracts/SignatureHelper.sol
  line: 18
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sigset
  source: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  file: contracts/SignatureHelper.sol
  lines:
  - 7
  - 9
  has: signer = _signer;
  says: the signer is written in the constructor
  for:
  - justification
  - what
- id: supply
  call: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  fn: totalSupply()(uint16)
  is: '9982'
  says: 9,982 tokens are minted
  for:
  - action
  - what
- id: signer
  code: '0xf04ac9d0764d27b241258f01c2225a9019d0dd69'
  is: empty
  says: the signer account has no code today
  for:
  - action
  - justification
- id: signerv
  call: '0xc54567b294d7ec7807529fbaec71d326543453c5'
  fn: signer()(address)
  is: '0xf04ac9d0764d27b241258f01c2225a9019d0dd69'
  says: the stored signer
  for:
  - justification
- id: "who-sends"
  source: "0xc54567b294d7ec7807529fbaec71d326543453c5"
  file: "contracts/CoinStatsGLXY.sol"
  line: 86
  has: "bytes32 messageHash = _getMessageHash(msg.sender, nonces[msg.sender]++);"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterB66b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoinStats GLXY: the mint needs a fixed signer, so the last 18 tokens can''t be minted if its
    account takes code: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "53be494b51f23c5a5d57f1e1236dbee784ffea1be2ba359b87dd97f708b4ec08"
related: []
---

## What happens

CoinStats GLXY mints a token only with a signature that recovers, by ECDSA, to a signer set once at deployment. 18 of 10,000 tokens are left; if the signer's account takes real code, nobody can mint them. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xc54567b294d7ec7807529fbaec71d326543453c5#code) requires verify(), which compares the ECDSA-recovered address with the stored signer.

## Reviewer notes

### Mechanism

mint (CoinStatsGLXY.sol, lines 84-90) requires totalSupply below 10,000 and verify(messageHash, signature). verify (SignatureHelper.sol, line 18) returns recoverSigner(...) == signer; recoverSigner calls ecrecover (line 41). signer is written only in the SignatureHelper constructor (line 8); the contract has no setter and is not upgradeable. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify only compares the ecrecover result (SignatureHelper.sol, lines 11-19).
- Ruled out: a setter for signer: the only write is in the constructor (SignatureHelper.sol, line 8).
- Ruled out: sold out: totalSupply is 9,982 of 10,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
