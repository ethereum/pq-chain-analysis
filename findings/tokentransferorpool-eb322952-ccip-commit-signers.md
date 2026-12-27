---
id: tokentransferorpool-eb322952-ccip-commit-signers
format: 2
title: "Forged CCIP signatures could mint CashPlus once its token allows it"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint once the token allows it; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  name: "TokenTransferorPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb322952c9ba0e204a1ab341fc18832a9700d54a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc8e1a825dc37962197025be16b20640c6ba70226"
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
- id: "payout"
  source: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  file: "lib/ccip-starter-kit-foundry/lib/chainlink-ccip/chains/evm/contracts/pools/BurnMintTokenPoolAbstract.sol"
  line: 13
  has: "IBurnMintERC20(address(i_token)).mint(receiver, amount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  file: "lib/ccip-starter-kit-foundry/lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  line: 243
  has: "_validateReleaseOrMint(releaseOrMintIn, localAmount);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  file: "lib/ccip-starter-kit-foundry/lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  line: 301
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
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
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  fn: "getToken()(address)"
  is: "0x498d9329555471bf6073a5f2d047f746d522a373"
  says: "the token of the pool is 0x498d9329"
  for: [what, whose, notes]
- id: "name"
  call: "0x498d9329555471bf6073a5f2d047f746d522a373"
  fn: "name()(string)"
  is: "CashPlus"
  says: "that token calls itself CashPlus"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x498d9329555471bf6073a5f2d047f746d522a373"]
  is: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "refused"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000498d9329555471bf6073a5f2d047f746d522a3730000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000eb322952c9ba0e204a1ab341fc18832a9700d54a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  reverts_with: "0xe2517d3f000000000000000000000000eb322952c9ba0e204a1ab341fc18832a9700d54a24e583e35a20f9ecfc1572e7cb66bcc18ad3cd1650ec40dbf6ad2290e553a9fa"
  says: "called by the off-ramp, the mint is refused: the token does not let this pool mint"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000498d9329555471bf6073a5f2d047f746d522a3730000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000eb322952c9ba0e204a1ab341fc18832a9700d54a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  fn: "owner()(address)"
  is: "0xc8e1a825dc37962197025be16b20640c6ba70226"
  says: "the owner of the pool is 0xc8e1a825"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xc8e1a825dc37962197025be16b20640c6ba70226"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  source: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  file: "lib/ccip-starter-kit-foundry/lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  lines: [178, 180]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xeb322952c9ba0e204a1ab341fc18832a9700d54a"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b33b-fa0f-725a-a1b0-d8c5caee876f, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: off-ramp call reverts AccessControlUnauthorizedAccount(pool, POOL_ADMIN_ROLE), the role PlusFund.mint requires; plain-account owner can setRouter."
  claims: "d1deb0aa244591f82c2ec1b79d2079ce2a15f3b3fc82eb3d06c594705c104411"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints CashPlus on Ethereum when a CCIP off-ramp delivers a message, but at the block the token does not let it mint. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints as soon as the token allows it.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xeb322952c9ba0e204a1ab341fc18832a9700d54a#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- A forged message mints nothing at the block: the call was simulated from that off-ramp, and [CASH+](https://etherscan.io/token/0x498d9329555471bf6073a5f2d047f746d522a373) refuses it, because it does not let this pool mint.
- The pool's [owner](https://etherscan.io/address/0xc8e1a825dc37962197025be16b20640c6ba70226), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It would then mint the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp and refused, because the token does not let this pool mint; every other account is refused too.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 15,741 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc8e1a825dc37962197025be16b20640c6ba70226
- Sourcify for 0xeb322952c9ba0e204a1ab341fc18832a9700d54a: verified, name TokenTransferorPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
