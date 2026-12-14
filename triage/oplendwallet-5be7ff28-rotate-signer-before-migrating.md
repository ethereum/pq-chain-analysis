---
id: oplendwallet-5be7ff28-rotate-signer-before-migrating
format: 2
title: Lending wallet withdrawals stop if its backend signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Withdrawals need the backend key's ECDSA signature; the owner can re-key it before the key holder migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  name: "OpLendWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5be7ff28ae03fd76e0765b758205a3fa20347424#code
  proxy_of: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the backend signer with setBackendSigner to a key whose account stays a plain key before that account migrates.
evidence_level: source
checks:
- id: impl
  storage: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000dbec47dac7b71a00eb0bec53a5164af62b1fa546"
  says: the proxy runs the OpLendWallet code at 0xdbec47da
  for: [what, proxy_of]
- id: recover
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 113
  has: require(verifySignature(opId, destination, amount, rNonce, rSignature), "Invalid signature");
  says: a redemption of the wallet's opLend needs a valid backend signature over the operation
  for: [what, evidence-1]
- id: rekey
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  lines: [44, 47]
  has: backendSigner = signer
  says: the owner alone replaces the backend signer
  for: [action, justification]
- id: owner
  call: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  fn: owner()(address)
  is: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  says: the proxy is initialized and its owner is set at the block
  for: [what, evidence-2, admin]
- id: signer
  storage: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  slot: "0x0"
  is: "0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd"
  says: the backend signer stored at the block is 0x499603a7
  for: [what, evidence-2]
- id: signer-key
  code: "0x499603a70dc410c50a435d0cd40c656bef4685fd"
  is: empty
  says: the backend signer is a plain key with no code at the block
  for: [what, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3 (Claude)"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This proxy runs the OpLendWallet code: it holds opLend per operation and releases it only against a signature of the stored backend signer, a plain key at the block. If that key's account takes real code, no redemption verifies until the owner re-keys it.

## Evidence

- The [verified code](https://etherscan.io/address/0xdbec47dac7b71a00eb0bec53a5164af62b1fa546#code) requires a valid backend signature for every redemption; only the owner's setBackendSigner re-keys it.
- At block 26,590,000 the [proxy](https://etherscan.io/address/0x5be7ff28ae03fd76e0765b758205a3fa20347424) is initialized: its owner is set and its backend signer is 0x499603a7, an account with no code.

## Reviewer notes

### Mechanism

OpLendWallet (OZ Initializable + UUPS) is the per-user wallet of the opLend lending operation. redeem and whitelistAndRedeem call _redeem, which requires verifySignature (an eth-signed message recovered by ECDSA and compared with backendSigner, the internal variable at storage slot 0). setBackendSigner (onlyOwner) re-keys; the owner can also adminRedeem and upgrade by UUPS, but those are the owner's own acts, not the signed path users take. The finding first sat on the implementation 0xdbec47da, which is never used on its own; this proxy has run that code since block 26,528,830.

### Checks

- eth_getCode at block 26,590,000: 141 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc11f4c91a201461a22eee735e7ef6f07cdececbf
- the verified source of 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546 can upgrade: _authorizeUpgrade in OpLendWallet does not always revert
- Sourcify/Blockscout/Routescan for 0x5be7ff28ae03fd76e0765b758205a3fa20347424: verified, name ParkERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546: verified, name OpLendWallet
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

- backend signer 0x499603a7: no code and nonce 0 at the block (presumed live)
- owner 0xc11f4c91: a 345-byte contract, nonce 1

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: carries the finding of the implementation's entry oplendwallet-dbec47da (removed in #1680), after the second reading on #1682 found this proxy running it.

### Questions

- Whose opLend the wallet holds, and when redemptions were last used here.
