---
id: lockreleasetokenpool-6d173128-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the AltLayer Token this pool locked"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d17312801f201aaa9673be2c6afa99c61a40575#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x12a6bfb2f81267b847743c87767b3a45b897b1c0"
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
  source: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/LockReleaseTokenPool.sol"
  line: 64
  has: "i_lockBox.withdraw(address(i_token), remoteChainSelector, amount, receiver);"
  says: "a delivered message pays the tokens out to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 361
  has: "_validateReleaseOrMint(releaseOrMintIn, localAmount, requestedFinalityConfig);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 480
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  data: "0x7437ff9f"
  is: "0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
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
- id: "membership"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "each recovered signer must be in the stored signer set"
  for: [what, evidence-1, notes]
- id: "quorum"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  data: "0x3a3d72b50000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  fn: "getToken()(address)"
  is: "0x8457ca5040ad67fdebbcc8edce889a335bc0fbfb"
  says: "the token of the pool is 0x8457ca50"
  for: [what, whose, notes]
- id: "name"
  call: "0x8457ca5040ad67fdebbcc8edce889a335bc0fbfb"
  fn: "name()(string)"
  is: "AltLayer Token"
  says: "that token calls itself AltLayer Token"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x8457ca5040ad67fdebbcc8edce889a335bc0fbfb"]
  is: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "box"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  fn: "getLockBox()(address)"
  is: "0x31fcc8844bfd03b8378e2c0f2352afe3c18afbdb"
  says: "the pool keeps its tokens in the lock box 0x31fcc884"
  for: [what, evidence-2, whose, justification, notes]
- id: "held"
  call: "0x8457ca5040ad67fdebbcc8edce889a335bc0fbfb"
  fn: "balanceOf(address)(uint256)"
  args: ["0x31fcc8844bfd03b8378e2c0f2352afe3c18afbdb"]
  is: 4501982584786825960305201076
  says: "that box holds 4,501,982,585 ALT"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  data: "0x2422ac450000000000000000000000000000000000000000000000009d70576d8e253bcf0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000295be96e64066972000000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000295be96e6406697200000000000000000000000000000000000000000000000000001b1ae4d6e2ef5000000000000000000000000000000000000000000000002d7eb3f96e070d97000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000002d7eb3f96e070d9700000000000000000000000000000000000000000000000000001dd0c885f9a0d80000"
  says: "its limit for that chain lets out 55,000,000 ALT now and refills 47,520,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000002d7eb3f96e070d970000000000000000000000000000008457ca5040ad67fdebbcc8edce889a335bc0fbfb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000031fcc8844bfd03b8378e2c0f2352afe3c18afbdb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000000000002d7eb3f96e070d97000000"
  says: "on the word of the off-ramp the pool pays 55,000,000 ALT to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000002d7eb3f96e070d970000000000000000000000000000008457ca5040ad67fdebbcc8edce889a335bc0fbfb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000031fcc8844bfd03b8378e2c0f2352afe3c18afbdb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  fn: "owner()(address)"
  is: "0x12a6bfb2f81267b847743c87767b3a45b897b1c0"
  says: "the owner of the pool is 0x12a6bfb2"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0x12a6bfb2f81267b847743c87767b3a45b897b1c0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that acts on 2 signatures"
  for: [evidence-3, notes]
- id: "safe-owners"
  call: "0x12a6bfb2f81267b847743c87767b3a45b897b1c0"
  fn: "getOwners()(address[])"
  is: ["0x834f78e947aafbcb970087bd2acdd2476bc3f216", "0x065a171b5812a31bddb1c011273cadeda36fa81c", "0x5f17ea23387fbac3e939302d8beee48f02c28df7"]
  says: "the owner Safe has three owners and acts on two signatures"
  for: [evidence-3, notes]
- id: "setrouter"
  source: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  lines: [235, 239]
  has: ") public virtual onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "setratelimit-src"
  source: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  lines: [872, 875]
  has: "_onlyOwnerOrRateLimitAdmin();"
  says: "the owner or the rate limit admin changes the limits"
  for: [notes]
- id: "limitadmin"
  call: "0x6d17312801f201aaa9673be2c6afa99c61a40575"
  fn: "getDynamicConfig()(address,address,address)"
  is: ["0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000"]
  says: "the rate limit admin is none; only the owner sets the limits"
  for: [notes]
- id: "pool-balance"
  call: "0x8457ca5040ad67fdebbcc8edce889a335bc0fbfb"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6d17312801f201aaa9673be2c6afa99c61a40575"]
  is: 0
  says: "the pool itself holds no ALT; its lock box holds all of it"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: lock box 4,501,982,584.79 ALT, 55M ALT release from the 9-of-15 verifier, Safe and limits re-read."
  claims: "70a2ff59013fdc95740621a05c154d9a5ca5feb9ecf92d5cfdd6393db8fa2084"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool's lock box holds 4,501,982,585 AltLayer Token that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents one. The limit lets out 55,000,000 at once and 47,520,000 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x6d17312801f201aaa9673be2c6afa99c61a40575#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- The [lock box](https://etherscan.io/address/0x31fcc8844bfd03b8378e2c0f2352afe3c18afbdb) holds 4,501,982,585 ALT; one message sends its receiver up to 55,000,000.
- The pool's [owner](https://etherscan.io/address/0x12a6bfb2f81267b847743c87767b3a45b897b1c0), a Safe that acts on 2 of 3 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 55,000,000 ALT; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 21,217 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x12a6bfb2f81267b847743c87767b3a45b897b1c0
- Sourcify for 0x6d17312801f201aaa9673be2c6afa99c61a40575: verified, name LockReleaseTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0; the pool holds no ALT itself and its lock box holds 4,501,982,584.79 ALT, which is unpriced
- Inbound limits by source chain (now, a day): 55,000,000, 47,520,000.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
- 2026-12-25: read in full by hand: who can change the router and the limits was traced on chain, and the text corrected.
