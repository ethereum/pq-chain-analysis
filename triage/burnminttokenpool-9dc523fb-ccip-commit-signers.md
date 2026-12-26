---
id: burnminttokenpool-9dc523fb-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Hemi NBTC Safe Vault on Ethereum"
status: candidate
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9dc523fbc822b8827312c87f2c791094c7e9696f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x22f5413c075ccd56d575a54763831c4c27a37bdb"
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
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["1804312132722180201", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e000000000000000000000000000000000000000000000000190a345336d54069"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000008459bb2b1a7555e16754587f7986907a68b3a47e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b5000000000000000000000000000000000000000000000000190a345336d54069"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe83000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac00000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd0000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a7"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  fn: "getToken()(address)"
  is: "0xef2a0a2f87752134491b4476ee1e339924bf9ff1"
  says: "the token of the pool is 0xef2a0a2f"
  for: [what, whose, notes]
- id: "name"
  call: "0xef2a0a2f87752134491b4476ee1e339924bf9ff1"
  fn: "name()(string)"
  is: "Hemi NBTC Safe Vault"
  says: "that token calls itself Hemi NBTC Safe Vault"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xef2a0a2f87752134491b4476ee1e339924bf9ff1"]
  is: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000190a345336d54069"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000190a345336d54069000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000ef2a0a2f87752134491b4476ee1e339924bf9ff10000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000094bacdbbdc3d25a3721dc49ff7f95e6b483b6f4500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x00000000000000000000000000000000000000000000000000005af3107a4000"
  says: "on the word of the off-ramp the pool mints 1,000,000 h-nbtc-sVault to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000190a345336d54069000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000ef2a0a2f87752134491b4476ee1e339924bf9ff10000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000094bacdbbdc3d25a3721dc49ff7f95e6b483b6f4500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  fn: "owner()(address)"
  is: "0x22f5413c075ccd56d575a54763831c4c27a37bdb"
  says: "the owner of the pool is 0x22f5413c"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0x22f5413c075ccd56d575a54763831c4c27a37bdb"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x22f5413c075ccd56d575a54763831c4c27a37bdb"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0x9dc523fbc822b8827312c87f2c791094c7e9696f"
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

This pool mints Hemi NBTC Safe Vault on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. No limit is set, so one message can mint any amount.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x9dc523fbc822b8827312c87f2c791094c7e9696f#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver any amount of [h-nbtc-sVault](https://etherscan.io/token/0xef2a0a2f87752134491b4476ee1e339924bf9ff1): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x22f5413c075ccd56d575a54763831c4c27a37bdb), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 1,000,000 h-nbtc-sVault; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 16,465 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x22f5413c075ccd56d575a54763831c4c27a37bdb
- Sourcify and Etherscan (a Similar Match only) for 0x9dc523fbc822b8827312c87f2c791094c7e9696f: not verified; Etherscan shows only a Similar Match of 0x645bf2fd779d204313f35b90f3b65f65e2c9ed2b, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
