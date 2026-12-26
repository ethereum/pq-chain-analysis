---
id: burnminttokenpool-be374316-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Gold Standard on Ethereum"
status: candidate
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbe374316efbb444589f2ae60ef2b83bdb656380f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xa6e17255dbe2b6ddf613b2563068e31238114ca6"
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
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["465200170687744372", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e0000000000000000000000000000000000000000000000000674b9172b4b4974"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007fcd7604e66ad383b82cd899aa2aa6b1cf41448b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b50000000000000000000000000000000000000000000000000674b9172b4b4974"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd00000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d2000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac00000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000f1e017b4beafc26dd4a4a45488157b3d312bd473000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  fn: "getToken()(address)"
  is: "0x6bf9e1d8632ab1749e36acae15efba9637c163b9"
  says: "the token of the pool is 0x6bf9e1d8"
  for: [what, whose, notes]
- id: "name"
  call: "0x6bf9e1d8632ab1749e36acae15efba9637c163b9"
  fn: "name()(string)"
  is: "Gold Standard"
  says: "that token calls itself Gold Standard"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x6bf9e1d8632ab1749e36acae15efba9637c163b9"]
  is: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000000674b9172b4b4974"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000674b9172b4b4974000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000001027e72f1f1281308800000000000000000000000000000006bf9e1d8632ab1749e36acae15efba9637c163b90000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ea85dbd922af0ee741b0ff387ab2aff74b1be4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000000001027e72f1f128130880000000"
  says: "on the word of the off-ramp the pool mints 80,000,000,000 GSTD to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000674b9172b4b4974000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000001027e72f1f1281308800000000000000000000000000000006bf9e1d8632ab1749e36acae15efba9637c163b90000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ea85dbd922af0ee741b0ff387ab2aff74b1be4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  fn: "owner()(address)"
  is: "0xa6e17255dbe2b6ddf613b2563068e31238114ca6"
  says: "the owner of the pool is 0xa6e17255"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xa6e17255dbe2b6ddf613b2563068e31238114ca6"
  is: "delegation"
  says: "the owner is an account with delegated code"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xa6e17255dbe2b6ddf613b2563068e31238114ca6"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0xbe374316efbb444589f2ae60ef2b83bdb656380f"
  fn: "typeAndVersion()(string)"
  is: "BurnMintTokenPool 1.5.1"
  says: "the contract calls itself BurnMintTokenPool 1.5.1"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Gold Standard on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. No limit is set, so one message can mint any amount.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xbe374316efbb444589f2ae60ef2b83bdb656380f#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver any amount of [GSTD](https://etherscan.io/token/0x6bf9e1d8632ab1749e36acae15efba9637c163b9): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xa6e17255dbe2b6ddf613b2563068e31238114ca6), an account that runs delegated code, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 80,000,000,000 GSTD; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 16,465 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xa6e17255dbe2b6ddf613b2563068e31238114ca6
- Sourcify and Etherscan (a Similar Match only) for 0xbe374316efbb444589f2ae60ef2b83bdb656380f: not verified; Etherscan shows only a Similar Match of 0x645bf2fd779d204313f35b90f3b65f65e2c9ed2b, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
