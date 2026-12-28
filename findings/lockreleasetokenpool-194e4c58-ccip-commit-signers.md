---
id: lockreleasetokenpool-194e4c58-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the Sahara AI this pool locked"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4#code
  proxy_of:
  copies: 2
  family: '0xfd86d4db6b02c39a8cbe59822ebb74ff84b29ecc9151b078386a61156004d12a'
  upgradeable: "no"
  admin: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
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
  source: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/LockReleaseTokenPool.sol"
  line: 39
  has: "i_token.safeTransfer(receiver, amount);"
  says: "a delivered message pays the tokens out to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 243
  has: "_validateReleaseOrMint(releaseOrMintIn, localAmount);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 301
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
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
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  fn: "getToken()(address)"
  is: "0xfdffb411c4a70aa7c95d5c981a6fb4da867e1111"
  says: "the token of the pool is 0xfdffb411"
  for: [what, whose, notes]
- id: "name"
  call: "0xfdffb411c4a70aa7c95d5c981a6fb4da867e1111"
  fn: "name()(string)"
  is: "Sahara AI"
  says: "that token calls itself Sahara AI"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xfdffb411c4a70aa7c95d5c981a6fb4da867e1111"]
  is: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0xfdffb411c4a70aa7c95d5c981a6fb4da867e1111"
  fn: "balanceOf(address)(uint256)"
  args: ["0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"]
  is: 82121644014637797505961274
  says: "the pool holds 82,121,644 SAHARA"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x000000000000000000000000000000000000000000f8277896582678ac000000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000f8277896582678ac0000000000000000000000000000000000000000000000000000bdbc41e0348b300000"
  says: "its limit for that chain lets out 300,000,000 SAHARA now and refills 302,400,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000043edef3e106394b3d30d3a000000000000000000000000fdffb411c4a70aa7c95d5c981a6fb4da867e11110000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000194e4c58ded42b35ed984c8e8f85e854bd1e62b400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x00000000000000000000000000000000000000000043edef3e106394b3d30d3a"
  says: "on the word of the off-ramp the pool pays 82,121,644 SAHARA to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000043edef3e106394b3d30d3a000000000000000000000000fdffb411c4a70aa7c95d5c981a6fb4da867e11110000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000194e4c58ded42b35ed984c8e8f85e854bd1e62b400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  fn: "owner()(address)"
  is: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
  says: "the owner of the pool is 0x6601ee91"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the owner is a Safe that acts on 5 signatures"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  file: "node_modules/@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  lines: [178, 180]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  fn: "getRateLimitAdmin()(address)"
  is: "0xd3b8d71d8dd31288c7e60b1af082846601020f22"
  says: "the account that may change the limits besides the owner"
  for: [notes]
- id: "limitkind"
  call: "0xd3b8d71d8dd31288c7e60b1af082846601020f22"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the limit admin is a Safe that acts on 5 signatures"
  for: [notes]
- id: "setrouter"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-admin"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd3b8d71d8dd31288c7e60b1af082846601020f22"
  is: "0x"
  says: "called by the rate limit admin, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4"
  data: "0xcf7401f30000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "safe-owners"
  call: "0x6601ee913f8b431f300120dc0ffdee670ba4e109"
  fn: "getOwners()(address[])"
  is: ["0x88c7d4f2ee32ef43ae56d5619be3f62f31f534d2", "0x7f28fcfa7c3582836b9253d3220aeabd54f9bb03", "0xe1c5509bb2e061d03b588df96af58ca7c74ab0d1", "0x7e441377fbc7e6252ac8ca0c6e29861a13b25992", "0x124a2539ee7e0574736be7ca4d4f9acacf93d54f", "0x34b62f62d535a73745eb224303df188b1698801c"]
  says: "the owner Safe has 6 owners and acts on 5 signatures"
  for: [evidence-3, notes]
- id: "limit-owners"
  call: "0xd3b8d71d8dd31288c7e60b1af082846601020f22"
  fn: "getOwners()(address[])"
  is: ["0xd215e68517f211d826264e47e3302074cb19380a", "0xd0d10fd4ffc8dfd81b81fe9d6fd93b396574c645", "0x311137c386df05ceb4a0432a5e81a76cd8972aa6", "0x49d671032bc9e034566a6d15e414feadd1f26767", "0x6801015f07b67cc82017ba1c40657f52b989419f", "0xa95b4f3e296ddf5010dd3b8be23e9915bcafcaea"]
  says: "the limit admin Safe has 6 owners and acts on 5 signatures"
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
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5-of-6 Safe owner, rate-limit admin 0xd3b8d71d Safe, release 82,121,644 SAHARA from the 9-of-15 committee off-ramp, router and rate-limit setter calls, owner counts, value $0 and checks re-read; code verified."
  claims: "a00dd1ffc7c2e6ce4c64c98ba70f841e91ed4593db3287f6c4f244f43c228d6d"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool holds 82,121,644 Sahara AI that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages. One message takes them all.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- The [pool](https://etherscan.io/address/0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4) holds 82,121,644 SAHARA; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0x6601ee913f8b431f300120dc0ffdee670ba4e109), a Safe that acts on 5 of 6 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 82,121,644 SAHARA; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 15,423 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6601ee913f8b431f300120dc0ffdee670ba4e109
- Sourcify for 0x194e4c58ded42b35ed984c8e8f85e854bd1e62b4: verified, name LockReleaseTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 300,000,000, 302,400,000.
- Who sets the limits: the owner, and 0xd3b8d71d (a Safe that acts on 5 of 6 signatures).

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
