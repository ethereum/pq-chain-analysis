---
id: burnminttokenpool-15833dde-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Shib Owes You on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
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
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["11344663589394136015", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000084a0797b31ac0d3e1d06157663dd4b18cffda18800000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b50000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  fn: "getToken()(address)"
  is: "0xdea2a2a166e2fdc47b934bee68e6032f8f1ca09c"
  says: "the token of the pool is 0xdea2a2a1"
  for: [what, whose, notes]
- id: "name"
  call: "0xdea2a2a166e2fdc47b934bee68e6032f8f1ca09c"
  fn: "name()(string)"
  is: "Shib Owes You"
  says: "that token calls itself Shib Owes You"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xdea2a2a166e2fdc47b934bee68e6032f8f1ca09c"]
  is: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000fcc51e3e46f9186269b7c42dcc0000000000000000000000000dea2a2a166e2fdc47b934bee68e6032f8f1ca09c0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000007ee73869bd50083b636352a7b1bbcd8e3e8d0e7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000000fcc51e3e46f9186269b7c42dcc0"
  says: "on the word of the off-ramp the pool mints 320,424,032,998,399 SOU to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000fcc51e3e46f9186269b7c42dcc0000000000000000000000000dea2a2a166e2fdc47b934bee68e6032f8f1ca09c0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000007ee73869bd50083b636352a7b1bbcd8e3e8d0e7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  fn: "owner()(address)"
  is: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
  says: "the owner of the pool is 0xfb10e2b3"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  fn: "typeAndVersion()(string)"
  is: "BurnMintTokenPool 1.5.1"
  says: "the contract calls itself BurnMintTokenPool 1.5.1"
  for: [name, notes]
- id: "setrouter-stranger"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "membership"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "each recovered signer must be a configured signer"
  for: [what, evidence-1, notes]
- id: "owner-nonce"
  nonce: "0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3"
  min: 1
  says: "the owner has sent transactions, so its public key is on chain"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: EOA owner, mint 320,424,032,998,399 SOU from the 9-of-15 committee off-ramp, router and rate-limit setter calls, owner counts, value $0 and checks re-read; code bytecode."
  claims: "b0baaa59ae580281d67f474948ed176ca3bd9a6bb023768ef84f9bdf387c650b"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Shib Owes You on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. No limit is set, so one message can mint any amount.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver any amount of [SOU](https://etherscan.io/token/0xdea2a2a166e2fdc47b934bee68e6032f8f1ca09c): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 320,424,032,998,399 SOU; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 17,236 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xfb10e2b3f29931f8372680877f1e4b3a139d9fa3
- Sourcify and Etherscan (a Similar Match only) for 0x15833dde8669d8d880f7ef9d6611e2d47e8e66c9: not verified; Etherscan shows only a Similar Match of 0xefd5fefede55b5c41b8fa0d171a79ba5beadd2aa, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
