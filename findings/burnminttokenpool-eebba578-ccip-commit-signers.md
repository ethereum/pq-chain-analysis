---
id: burnminttokenpool-eebba578-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Test Token Mainnet on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its creator can take it over and change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeebba578621261d92fafa6ee755ef80635703c4b#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x17d8a409fe2cef2d3808bcb61f14abeffc28876e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Accept the ownership of the pool now, then point it at a router whose off-ramps check post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: "payout"
  source: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  file: "BurnMintTokenPool.sol"
  line: 1941
  has: "IBurnMintERC20(address(i_token)).mint("
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  file: "BurnMintTokenPool.sol"
  line: 1932
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  file: "BurnMintTokenPool.sol"
  line: 1354
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4051577828743386545", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e000000000000000000000000000000000000000000000000383a1891ae1915b1"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007b8c563e2b29c2d194bc8d18092684420aa47bbe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b5000000000000000000000000000000000000000000000000383a1891ae1915b1"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000f1e017b4beafc26dd4a4a45488157b3d312bd473000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  fn: "getToken()(address)"
  is: "0x795d777694eac26e2e4a079674ec2fdaeb799ccb"
  says: "the token of the pool is 0x795d7776"
  for: [what, whose, notes]
- id: "name"
  call: "0x795d777694eac26e2e4a079674ec2fdaeb799ccb"
  fn: "name()(string)"
  is: "Test Token Mainnet"
  says: "that token calls itself Test Token Mainnet"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x795d777694eac26e2e4a079674ec2fdaeb799ccb"]
  is: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000383a1891ae1915b1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000383a1891ae1915b1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000115eb5ea432c798731e800000000000000000000000000795d777694eac26e2e4a079674ec2fdaeb799ccb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000fcc044207d7446c0867cf077d8ad43e1d73f432000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x000000000000000000000000000000000000000000115eb5ea432c798731e800"
  says: "on the word of the off-ramp the pool mints 20,998,997 TEST to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000383a1891ae1915b1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000115eb5ea432c798731e800000000000000000000000000795d777694eac26e2e4a079674ec2fdaeb799ccb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000fcc044207d7446c0867cf077d8ad43e1d73f432000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  fn: "owner()(address)"
  is: "0x17d8a409fe2cef2d3808bcb61f14abeffc28876e"
  says: "the owner of the pool is 0x17d8a409"
  for: [evidence-3, action, justification, notes]
- id: "contract"
  code: "0x17d8a409fe2cef2d3808bcb61f14abeffc28876e"
  is: "contract"
  says: "the owner is a contract"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  file: "BurnMintTokenPool.sol"
  line: 1285
  has: "function setRouter(address newRouter) public onlyOwner {"
  says: "only the owner can change the router of the pool"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "accept"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0x79ba5097"
  from: "0x5a8f9a66001a32280c85bf640a24052cdb51ea9c"
  is: "0x"
  says: "0x5a8f9a66 can accept the ownership of the pool"
  for: [evidence-3, action, justification, notes]
- id: "creator"
  code: "0x5a8f9a66001a32280c85bf640a24052cdb51ea9c"
  is: "empty"
  says: "the creator is a plain account"
  for: [evidence-3, action, justification, notes]
- id: "maxsupply"
  call: "0x795d777694eac26e2e4a079674ec2fdaeb799ccb"
  fn: "maxSupply()(uint256)"
  is: 21000000000000000000000000
  says: "the maximum supply of the token is 21,000,000"
  for: [what, notes]
- id: "setrouter"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x5a8f9a66001a32280c85bf640a24052cdb51ea9c"
  is: "0x"
  override:
    "0xeebba578621261d92fafa6ee755ef80635703c4b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000005a8f9a66001a32280c85bf640a24052cdb51ea9c"
  says: "called by the creator after accepting ownership, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  override:
    "0xeebba578621261d92fafa6ee755ef80635703c4b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000005a8f9a66001a32280c85bf640a24052cdb51ea9c"
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000383a1891ae1915b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5a8f9a66001a32280c85bf640a24052cdb51ea9c"
  is: "0x"
  override:
    "0xeebba578621261d92fafa6ee755ef80635703c4b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000005a8f9a66001a32280c85bf640a24052cdb51ea9c"
  says: "called by the creator after accepting ownership, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0xeebba578621261d92fafa6ee755ef80635703c4b"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000383a1891ae1915b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  override:
    "0xeebba578621261d92fafa6ee755ef80635703c4b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000005a8f9a66001a32280c85bf640a24052cdb51ea9c"
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "factory-transfer"
  source: "0x17d8a409fe2cef2d3808bcb61f14abeffc28876e"
  file: "src/v0.8/ccip/tokenAdminRegistry/TokenPoolFactory/TokenPoolFactory.sol"
  line: 244
  has: "IOwnable(poolAddress).transferOwnership(address(msg.sender)); // 2 step ownership transfer"
  says: "the factory hands the pool's ownership to its creator, to accept"
  for: [evidence-3, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: factory-owned owner, mint 20,998,997 TEST from the 9-of-15 committee off-ramp, router and rate-limit setter calls, value $0 and checks re-read; code verified."
  claims: "34b38eac2dcaafbaf8104513e44a10782b21498ad6a106a113af7e88bfcca0e6"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Test Token Mainnet on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 20,998,997; that fills the token's maximum supply.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xeebba578621261d92fafa6ee755ef80635703c4b#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver up to 20,998,997 [TEST](https://etherscan.io/token/0x795d777694eac26e2e4a079674ec2fdaeb799ccb): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x17d8a409fe2cef2d3808bcb61f14abeffc28876e) is still Chainlink's pool factory. [Its creator](https://etherscan.io/address/0x5a8f9a66001a32280c85bf640a24052cdb51ea9c), a plain account, can accept the ownership and then change the router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 20,998,997 TEST; from another account the same call reverts.

Rated MEDIUM: the pool's creator never accepted its ownership from Chainlink's pool factory, but can still accept it and then point the pool at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 16,465 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x17d8a409fe2cef2d3808bcb61f14abeffc28876e
- Sourcify for 0xeebba578621261d92fafa6ee755ef80635703c4b: verified, name BurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner. The factory cannot change them, so nobody can until the creator accepts.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
