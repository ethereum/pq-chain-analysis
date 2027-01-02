---
id: lockreleasetokenpoolandproxy-a7689c57-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the mwBETH this pool locked"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  name: "LockReleaseTokenPoolAndProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa7689c57aa6d09d28244d3932f34176d853a660f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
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
  source: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPoolAndProxy.sol"
  line: 70
  has: "_releaseOrMintLegacy(releaseOrMintIn);"
  says: "a delivered message is passed on to the older pool, with the receiver and amount it names"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPoolAndProxy.sol"
  line: 64
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 181
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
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
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  fn: "getToken()(address)"
  is: "0xe46a5e19b19711332e33f33c2db3ea143e86bc10"
  says: "the token of the pool is 0xe46a5e19"
  for: [what, whose, notes]
- id: "symbol"
  call: "0xe46a5e19b19711332e33f33c2db3ea143e86bc10"
  fn: "symbol()(string)"
  is: "mwBETH"
  says: "its symbol is mwBETH"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xe46a5e19b19711332e33f33c2db3ea143e86bc10"]
  is: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "older"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  fn: "getPreviousPool()(address)"
  is: "0x6ff6bf3bf8af2e419ddc7bf038afa5eb92b6cd7e"
  says: "the pool passes releases to the older pool 0x6ff6bf3b"
  for: [what, evidence-2, whose, justification, notes]
- id: "held"
  call: "0xe46a5e19b19711332e33f33c2db3ea143e86bc10"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ff6bf3bf8af2e419ddc7bf038afa5eb92b6cd7e"]
  is: 547444435406208524
  says: "that older pool holds 0.55 mwBETH"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000798e9d042a6be0c000000000000000000000000e46a5e19b19711332e33f33c2db3ea143e86bc100000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f975eafe68839f326012f8aec8759455b5e0050a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000000000000000000798e9d042a6be0c"
  says: "on the word of the off-ramp the pool pays 0.55 mwBETH to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000798e9d042a6be0c000000000000000000000000e46a5e19b19711332e33f33c2db3ea143e86bc100000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f975eafe68839f326012f8aec8759455b5e0050a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  fn: "owner()(address)"
  is: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  says: "the owner of the pool is 0xf433c2a2"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on 3 signatures"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 133
  has: "function setRouter(address newRouter) public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "setrouter"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0xa7689c57aa6d09d28244d3932f34176d853a660f"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "safe-owners"
  call: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  fn: "getOwners()(address[])"
  is: ["0x1fea50c1fcead0b583f02f55044f229543d3533a", "0xdbab20bfb67497df4f506d6f57fe5a91a7be70dc", "0x49c7602d0366cb07377a036601228e0b9150a9b2", "0x4c626bf3e7a01867658dac228ba0750f24fd8b39", "0xdc7c4497848a47ad631633dfdceafc6a075ee09b", "0x5ee1f0cc33f0a9b4eb7e153a497243b09a578ce7", "0xc26afb02a918940760b0da79cc10ede68962500f"]
  says: "the owner Safe has 7 owners and acts on 3 signatures"
  for: [evidence-3, notes]
- id: "membership"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "each recovered signer must be a configured signer"
  for: [what, evidence-1, notes]
- id: "older-pays"
  source: "0x6ff6bf3bf8af2e419ddc7bf038afa5eb92b6cd7e"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 87
  has: "getToken().safeTransfer(receiver, amount);"
  says: "the older pool sends its tokens to the receiver"
  for: [what, evidence-2, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-7 Safe owner, release 0.55 mwBETH from the 9-of-15 committee off-ramp, router and rate-limit setter calls, value $0 and checks re-read; code verified."
  claims: "ee7211dbcdb0427c0cb36bc36f6a8de61fafa5030c9d806d5da106c0fdb91f6a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 70 now reads `_releaseOrMintLegacy(releaseOrMintIn);`; getPreviousPool() is 0x6ff6bf3b; it holds 0.55 mwBETH; its line 87 safeTransfers to the receiver; the end-to-end `pays` check pays it."
  claims: "1685210fc89db593954c5c748fbecd1c1d56ea1a05ebde51d5aa1b46ce39b86e"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

The older pool behind this one holds 0.55 mwBETH that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message here. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages. One message takes them all.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xa7689c57aa6d09d28244d3932f34176d853a660f#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- The [older pool](https://etherscan.io/address/0x6ff6bf3bf8af2e419ddc7bf038afa5eb92b6cd7e) behind this pool holds 0.55 mwBETH; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866), a Safe that acts on 3 of 7 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then passes the message to the older pool 0x6ff6bf3b, which holds the tokens and pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 0.55 mwBETH; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 18,370 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866
- Sourcify for 0xa7689c57aa6d09d28244d3932f34176d853a660f: verified, name LockReleaseTokenPoolAndProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
- 2027-01-02: the source line cited is the one that runs, through the older pool (#7465).
