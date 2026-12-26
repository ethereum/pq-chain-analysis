---
id: lockreleasetokenpool-9763c884-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the MEXS this pool locked"
status: candidate
severity: MEDIUM
justification: "Forged CCIP signatures release the tokens it locked; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9763c884b1ce0439a017bac04659e3350054aea9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9"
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
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["3734403246176062136", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e00000000000000000000000000000000000000000000000033d343f77863cab8"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000cbfaabcb95358817d2fe859f1ca223cf83fae19900000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x3a3d72b500000000000000000000000000000000000000000000000033d343f77863cab8"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd00000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec0000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb00000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000f1e017b4beafc26dd4a4a45488157b3d312bd473000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b00000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  fn: "getToken()(address)"
  is: "0x93ca78ff235649a98319612378405dc5170a95dd"
  says: "the token of the pool is 0x93ca78ff"
  for: [what, whose, notes]
- id: "name"
  call: "0x93ca78ff235649a98319612378405dc5170a95dd"
  fn: "name()(string)"
  is: "Multichain Example AG Shares SHA"
  says: "that token calls itself Multichain Example AG Shares SHA"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x93ca78ff235649a98319612378405dc5170a95dd"]
  is: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x93ca78ff235649a98319612378405dc5170a95dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9763c884b1ce0439a017bac04659e3350054aea9"]
  is: 1
  says: "the pool holds 1 MEXS"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000033d343f77863cab8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000033d343f77863cab8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093ca78ff235649a98319612378405dc5170a95dd0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075e38d5713de9be1c109e449c66cea03ccd073eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "on the word of the off-ramp the pool pays 1 MEXS to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000033d343f77863cab8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093ca78ff235649a98319612378405dc5170a95dd0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075e38d5713de9be1c109e449c66cea03ccd073eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  fn: "owner()(address)"
  is: "0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9"
  says: "the owner of the pool is 0xdcaa5057"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9"
  is: "delegation"
  says: "the owner is an account with delegated code"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0x9763c884b1ce0439a017bac04659e3350054aea9"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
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

This pool holds 1 Multichain Example AG Shares SHA that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages. One message takes them all.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x9763c884b1ce0439a017bac04659e3350054aea9#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- The [pool](https://etherscan.io/address/0x9763c884b1ce0439a017bac04659e3350054aea9) holds 1 MEXS; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9), an account that runs delegated code, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The release was simulated from that off-ramp for 1 MEXS; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9
- Sourcify and Etherscan (a Similar Match only) for 0x9763c884b1ce0439a017bac04659e3350054aea9: not verified; Etherscan shows only a Similar Match of 0xede803b34b30c8de6a128de57b855263cd8c55bc, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
