---
id: lockreleasetokenpoolupgradeable-03e34273-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the tBTC v2 this pool locked"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  name: "LockReleaseTokenPoolUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6#code
  proxy_of: "0x7ff02bb686658f2d55f28fdf45286f9499beb9a5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7affa05f726d293eb1193807a91617318292008e"
value:
  usd: 32943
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
  source: "0x7ff02bb686658f2d55f28fdf45286f9499beb9a5"
  file: "contracts/LockReleaseTokenPoolUpgradeable.sol"
  line: 102
  has: "getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);"
  says: "a delivered message pays the tokens out to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0x7ff02bb686658f2d55f28fdf45286f9499beb9a5"
  file: "contracts/LockReleaseTokenPoolUpgradeable.sol"
  line: 93
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0x7ff02bb686658f2d55f28fdf45286f9499beb9a5"
  file: "contracts/TokenPoolUpgradeable.sol"
  line: 286
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["3849287863852499584", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e000000000000000000000000000000000000000000000000356b6aeaf3268280"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000091d1fb5a397947b7418ae78d3fbf789eb6556dca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b5000000000000000000000000000000000000000000000000356b6aeaf3268280"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000100000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d0000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000f1e017b4beafc26dd4a4a45488157b3d312bd47300000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for that chain it holds 16 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  fn: "getToken()(address)"
  is: "0x18084fba666a33d37592fa2633fd49a74dd93a88"
  says: "the token of the pool is 0x18084fba"
  for: [what, whose, notes]
- id: "name"
  call: "0x18084fba666a33d37592fa2633fd49a74dd93a88"
  fn: "name()(string)"
  is: "tBTC v2"
  says: "that token calls itself tBTC v2"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x18084fba666a33d37592fa2633fd49a74dd93a88"]
  is: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x18084fba666a33d37592fa2633fd49a74dd93a88"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"]
  is: 683650960988498523
  says: "the pool holds 0.68 tBTC"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000356b6aeaf3268280"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000356b6aeaf3268280000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000097cd0ed4812ea5b00000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a880000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000036ee23c94523a05981baaeeaea4ba97cdde21f6a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x000000000000000000000000000000000000000000000000097cd0ed4812ea5b"
  says: "on the word of the off-ramp the pool pays 0.68 tBTC to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000356b6aeaf3268280000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000097cd0ed4812ea5b00000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a880000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000036ee23c94523a05981baaeeaea4ba97cdde21f6a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  fn: "owner()(address)"
  is: "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"
  says: "the owner of the pool is 0x9f6e831c"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the owner is a Safe that acts on 6 signatures"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0x7ff02bb686658f2d55f28fdf45286f9499beb9a5"
  file: "contracts/TokenPoolUpgradeable.sol"
  line: 217
  has: "function setRouter(address newRouter) public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "setrouter"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000356b6aeaf3268280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000356b6aeaf3268280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "safe-owners"
  call: "0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f"
  fn: "getOwners()(address[])"
  is: ["0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0x49848f38d31e2b150190e44a4fe056a239ea1aad", "0x09ba3869189e78814659a611e7efe36bed25ce94", "0x3c7832b15407d1bd8ae03c41d2a849006a0cd905", "0x452db6ab19af268ae6dc981fb7cd6077c124923f", "0x76c6cef8ae443fa7404dd60dabc18b9158e37a75", "0x9c20993e98aa5a6bad8ad0fc42c2f4cc3008096f", "0xecec507477b969fc05053fb044619b723d458e8e", "0x1778f7ec9ee1d6cc72fa4e94189cfef0dad48b4a"]
  says: "the owner Safe has 9 owners and acts on 6 signatures"
  for: [evidence-3, notes]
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
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 6-of-9 Safe owner, release 0.68 tBTC from the 9-of-15 committee off-ramp, router and rate-limit setter calls, owner counts, value $32,943 and checks re-read; code verified."
  claims: "cb0320895b72edc47f36dbd8f3af01f6e4616d28bf87b2b63ddbef2be37e197e"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool holds 0.68 tBTC v2 that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages. One message takes them all.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x7ff02bb686658f2d55f28fdf45286f9499beb9a5#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 16 signers.
- The [pool](https://etherscan.io/address/0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6) holds 0.68 tBTC; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f), a Safe that acts on 6 of 9 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 0.68 tBTC; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 2,429 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7ff02bb686658f2d55f28fdf45286f9499beb9a5
- EIP-1967 admin slot at block 26,700,000: 0x7affa05f726d293eb1193807a91617318292008e
- Sourcify for 0x03e342731c08fddc34cfb43e91cb3a7e424ee0f6: verified, name TransparentUpgradeableProxy
- Sourcify for 0x7ff02bb686658f2d55f28fdf45286f9499beb9a5: verified, name LockReleaseTokenPoolUpgradeable
- value at block 26,700,000: 0.00 ETH + 1 priced token = $32,943
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
