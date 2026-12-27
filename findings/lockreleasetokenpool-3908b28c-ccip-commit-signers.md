---
id: lockreleasetokenpool-3908b28c-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the SOU LivingTheDream this pool locked"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3908b28c59c731bde09be0ca11b312491f9c8646#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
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
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["3993510008929295315", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e000000000000000000000000000000000000000000000000376bcc31d1329bd3"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e4590e340c51303074874ddb80883b31e72f7de700000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b5000000000000000000000000000000000000000000000000376bcc31d1329bd3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe83"
  says: "for that chain it holds 14 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  fn: "getToken()(address)"
  is: "0x1f8206d2feb37c6d2d4b5dc4a2dbf064c0181118"
  says: "the token of the pool is 0x1f8206d2"
  for: [what, whose, notes]
- id: "name"
  call: "0x1f8206d2feb37c6d2d4b5dc4a2dbf064c0181118"
  fn: "name()(string)"
  is: "SOU LivingTheDream"
  says: "that token calls itself SOU LivingTheDream"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x1f8206d2feb37c6d2d4b5dc4a2dbf064c0181118"]
  is: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x1f8206d2feb37c6d2d4b5dc4a2dbf064c0181118"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3908b28c59c731bde09be0ca11b312491f9c8646"]
  is: 398853000000000000000000
  says: "the pool holds 398,853 WLTD"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000376bcc31d1329bd3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000376bcc31d1329bd3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000005475dd4cee3cdcf400000000000000000000000000001f8206d2feb37c6d2d4b5dc4a2dbf064c01811180000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a29f706af38f3b65083b87536d4e0240fba078f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x000000000000000000000000000000000000000000005475dd4cee3cdcf40000"
  says: "on the word of the off-ramp the pool pays 398,853 WLTD to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000376bcc31d1329bd3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000005475dd4cee3cdcf400000000000000000000000000001f8206d2feb37c6d2d4b5dc4a2dbf064c01811180000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a29f706af38f3b65083b87536d4e0240fba078f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  fn: "owner()(address)"
  is: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
  says: "the owner of the pool is 0x0c6f72f3"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for: [name, notes]
- id: "setrouter-stranger"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000376bcc31d1329bd3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x3908b28c59c731bde09be0ca11b312491f9c8646"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000376bcc31d1329bd3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "owner-nonce"
  nonce: "0x0c6f72f394e968ee80c94727c381dada5fdcfce6"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: plain-account owner, release 398,853 WLTD from the 9-of-15 committee off-ramp, router and rate-limit setter calls, value $0 and checks re-read; code bytecode."
  claims: "8074b8326315132aa94ea63754c3085e9242fd6930b0169ec80f51b8dea2c428"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool holds 398,853 SOU LivingTheDream that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages. One message takes them all.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x3908b28c59c731bde09be0ca11b312491f9c8646#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 14 signers.
- The [pool](https://etherscan.io/address/0x3908b28c59c731bde09be0ca11b312491f9c8646) holds 398,853 WLTD; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0x0c6f72f394e968ee80c94727c381dada5fdcfce6), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 398,853 WLTD; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x0c6f72f394e968ee80c94727c381dada5fdcfce6
- Sourcify and Etherscan (a Similar Match only) for 0x3908b28c59c731bde09be0ca11b312491f9c8646: not verified; Etherscan shows only a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
