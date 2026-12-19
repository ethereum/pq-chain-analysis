---
id: genesisfreemint-508f72f2-rotate-signer-before-migrating
format: 2
title: 'GenesisFreeMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  name: GenesisFreeMint
  code: verified
  code_url: https://etherscan.io/address/0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0bb780938bd36850c3f3194c0d268ede5c0baad2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  file: contracts/nft/GenesisFreeMint.sol
  line: 49
  has: ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encodePacked(address(th
  says: draw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  file: contracts/core/Verifier.sol
  line: 19
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc'
  fn: verifier()(address)
  is: '0x78ecc873a81908aea4630394eed64dcb94139384'
  says: The signer it keeps in storage is 0x78ecc873a81908aea4630394eed64dcb94139384 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x78ecc873a81908aea4630394eed64dcb94139384'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: draw (GenesisFreeMint.sol:49) accepts only an ecrecover result equal to verifier, an account without code; owner-only setVerifier can replace it; no ERC-1271 selector; sale window still open."
  claims: "99f0d763da2032eb7be0ee75d9fde7e77dfce9708e141b39bfd7005edcebc13e"
related: []
---

## What happens

GenesisFreeMint accepts a call to draw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifier changes the signer.

## Evidence

- [draw](https://etherscan.io/address/0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0x508f72f2cae1a1b2bf25b05b5ddf4be869b6a6dc#code) changes the signer; only the owner can call it.
- The signer at the block is [0x78ec…9384](https://etherscan.io/address/0x78ecc873a81908aea4630394eed64dcb94139384), an account without code.

## Reviewer notes

### Mechanism

draw (contracts/nft/GenesisFreeMint.sol, line 47) recovers a signer on line 49 and tests it on line 49 against the signer it keeps in storage (verifier() returns 0x78ecc873a81908aea4630394eed64dcb94139384). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/core/Verifier.sol, line 19) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
