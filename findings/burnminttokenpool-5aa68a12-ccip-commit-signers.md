---
id: burnminttokenpool-5aa68a12-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Vault Tokens on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low."
evidence_level: executed
checks:
- id: "router"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["9813823125703490621", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e0000000000000000000000000000000000000000000000008831b4231011fc3d"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000002d5d6b0e3160a54c3cb84c64b7d320789fb747db00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the only verifier this chain needs is the resolver 0x2caafd3b"
  for: [what, evidence-1, notes]
- id: "resolver"
  call: "0x2caafd3b4cf606220580c885bd2b448fb93dc03b"
  data: "0xc3a7ded600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004e9a05a2000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007bce1a3297604cafa601f05799b6ed98e8c01b7f"
  says: "the resolver names the committee verifier 0x7bce1a32"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 88
  has: "address signer = ecrecover("
  says: "that verifier recovers each signature with ecrecover"
  for: [what, evidence-1, notes, justification]
- id: "quorum"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  data: "0x3a3d72b50000000000000000000000000000000000000000000000008831b4231011fc3d"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe8300000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000f1e017b4beafc26dd4a4a45488157b3d312bd473000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  fn: "getToken()(address)"
  is: "0x5226a3eeddc03f7c8e6ad7f271adc46768c637c0"
  says: "the token of the pool is 0x5226a3ee"
  for: [what, whose, notes]
- id: "name"
  call: "0x5226a3eeddc03f7c8e6ad7f271adc46768c637c0"
  fn: "name()(string)"
  is: "Vault Tokens"
  says: "that token calls itself Vault Tokens"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x5226a3eeddc03f7c8e6ad7f271adc46768c637c0"]
  is: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000008831b4231011fc3d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000008831b4231011fc3d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000005226a3eeddc03f7c8e6ad7f271adc46768c637c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003bf67879fe2025008507b994c4c8ee22241058e500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x00000000000000000000000000000000000000000000d3c21bcecceda1000000"
  says: "on the word of the off-ramp the pool mints 1,000,000 vTokens to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000008831b4231011fc3d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000005226a3eeddc03f7c8e6ad7f271adc46768c637c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003bf67879fe2025008507b994c4c8ee22241058e500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  fn: "owner()(address)"
  is: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
  says: "the owner of the pool is 0xba5a8891"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  fn: "typeAndVersion()(string)"
  is: "BurnMintTokenPool 1.5.1"
  says: "the contract calls itself BurnMintTokenPool 1.5.1"
  for: [name, notes]
- id: "setrouter-stranger"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0xcf7401f30000000000000000000000000000000000000000000000008831b4231011fc3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1"
  data: "0xcf7401f30000000000000000000000000000000000000000000000008831b4231011fc3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "owner-nonce"
  nonce: "0xba5a88919e50d193ae434559fcc5d3785be44f3d"
  min: 1
  says: "the owner has sent transactions, so its public key is on chain"
  for: [notes]
- id: "membership"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "each recovered signer must be a configured signer"
  for: [what, evidence-1, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b168-87ba-712c-b04e-d22cf99a786f, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: plain-account owner, mint 1,000,000 vTokens from the 9-of-15 committee off-ramp, router and rate-limit setter calls, value $0 and checks re-read; code bytecode."
  claims: "9137624fa16a02b79d91612c283a920713339f70a093aa4c0101f7f3e73a8ea6"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Vault Tokens on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. No limit is set, so one message can mint any amount.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver any amount of [vTokens](https://etherscan.io/token/0x5226a3eeddc03f7c8e6ad7f271adc46768c637c0): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xba5a88919e50d193ae434559fcc5d3785be44f3d), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 1,000,000 vTokens; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 16,465 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xba5a88919e50d193ae434559fcc5d3785be44f3d
- Sourcify and Etherscan (a Similar Match only) for 0x5aa68a1273be4c5e2de7ee569ec24eb3550ff0a1: not verified; Etherscan shows only a Similar Match of 0x645bf2fd779d204313f35b90f3b65f65e2c9ed2b, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
