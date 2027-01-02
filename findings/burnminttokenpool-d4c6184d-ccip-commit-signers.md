---
id: burnminttokenpool-d4c6184d-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint ANIMA on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its admin can move the mint right to a safe bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the mint right to a new bridge that checks post-quantum signatures, point the other chains at it, then revoke this pool's."
evidence_level: executed
checks:
- id: "payout"
  source: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 46
  has: "IBurnMintERC20(address(i_token)).mint(releaseOrMintIn.receiver, localAmount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 39
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 228
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool the off-ramps call trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["6916147374840168594", "0x9a3ed7007809cfd666999e439076b4ce4120528d"]
  is: true
  says: "the router lists off-ramp 0x9a3ed700 for Ronin, a source chain of this pool"
  for: [what, evidence-1, notes]
- id: "commit"
  source: "0x9a3ed7007809cfd666999e439076b4ce4120528d"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 310
  has: "uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);"
  says: "that off-ramp executes only messages under a root its commit store holds"
  for: [what, evidence-1, notes]
- id: "store"
  call: "0x9a3ed7007809cfd666999e439076b4ce4120528d"
  data: "0x06285c69"
  is: "0x000000000000000000000000e41677500b425999cb4133950ca3ab79ea7470a600000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000005ffb1764e399409200000000000000000000000002b60267bceeafdc45005e0fa0dd783efebc9f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  says: "its commit store is 0xe4167750"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0xe41677500b425999cb4133950ca3ab79ea7470a6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "the commit store accepts roots on ECDSA signatures of its signers"
  for: [what, evidence-1, notes]
- id: "quorum"
  source: "0xe41677500b425999cb4133950ca3ab79ea7470a6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 230
  has: "if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();"
  says: "a commit report needs F+1 signatures"
  for: [what, evidence-1, notes]
- id: "store-f"
  storage: "0xe41677500b425999cb4133950ca3ab79ea7470a6"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, notes]
- id: "store-live"
  call: "0xe41677500b425999cb4133950ca3ab79ea7470a6"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the store accepts reports"
  for: [notes]
- id: "token"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  fn: "getToken()(address)"
  is: "0x153a381d1207862ca003f68600462faa66a828a7"
  says: "the token of the pool is 0x153a381d"
  for: [what, evidence-1, notes]
- id: "name"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  fn: "name()(string)"
  is: "Anima"
  says: "that token calls itself Anima"
  for: [what, evidence-1, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x153a381d1207862ca003f68600462faa66a828a7"]
  is: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092"
  is: "0x00000000000000000000000000000000000000000000006b56051582a9740000000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000006b56051582a974000000000000000000000000000000000000000000000000000000516a95658d6600"
  says: "its inbound limit for that chain: 1,980 ANIMA now"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000006b56051582a9740000000000000000000000000000153a381d1207862ca003f68600462faa66a828a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d27f88501e62d0bdc70b20d6ed06d8e0ff8c381200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9a3ed7007809cfd666999e439076b4ce4120528d"
  is: "0x00000000000000000000000000000000000000000000006b56051582a9740000"
  says: "on the word of the off-ramp, 1,980 ANIMA are minted for an account it names"
  for: [what, evidence-2, justification, whose, notes]
- id: "over"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000006b63e5cc3650d80000000000000000000000000000153a381d1207862ca003f68600462faa66a828a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d27f88501e62d0bdc70b20d6ed06d8e0ff8c381200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9a3ed7007809cfd666999e439076b4ce4120528d"
  reverts_with: "0x1a76572a00000000000000000000000000000000000000000000006b56051582a974000000000000000000000000000000000000000000000000006b63e5cc3650d80000000000000000000000000000153a381d1207862ca003f68600462faa66a828a7"
  says: "one token more is refused by the limit"
  for: [what, evidence-2, notes]
- id: "stranger"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000006b56051582a9740000000000000000000000000000153a381d1207862ca003f68600462faa66a828a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d27f88501e62d0bdc70b20d6ed06d8e0ff8c381200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000001"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "supply"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  fn: "totalSupply()(uint256)"
  is: 3207986509181100000000
  says: "3,208 ANIMA exist"
  for: [what, notes]
- id: "owner"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [evidence-3, action, justification, notes]
- id: "delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "it acts after three hours"
  for: [notes]
- id: "setrouter"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "called by the timelock, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "admin"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  fn: "owner()(address)"
  is: "0x0d637543a8bf4bb0c1dc7be1732d612817db2e0d"
  says: "the token's owner"
  for: [evidence-3, justification, action, notes]
- id: "admin-key"
  code: "0x0d637543a8bf4bb0c1dc7be1732d612817db2e0d"
  is: empty
  says: "the owner is a plain key"
  for: [evidence-3, notes]
- id: "move-grant"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  data: "0x983b2d56000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0d637543a8bf4bb0c1dc7be1732d612817db2e0d"
  is: "0x"
  says: "it can give the mint right to another contract"
  for: [evidence-3, justification, action, notes]
- id: "move-revoke"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  data: "0x3092afd5000000000000000000000000d4c6184dec4e10395ab84b9e7a7ab46d0d57329e"
  from: "0x0d637543a8bf4bb0c1dc7be1732d612817db2e0d"
  is: "0x"
  says: "and take it from this pool"
  for: [evidence-3, justification, action, notes]
- id: "move-stranger"
  call: "0x153a381d1207862ca003f68600462faa66a828a7"
  data: "0x983b2d56000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot give it"
  for: [evidence-3, notes]
- id: "other-chains"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c663c2128a84c44681b1e1e6effbbe94e7ec365a/shared-infrastructure/other-chains.md"
  says: "who owns the pools on the other chains: CCIP"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks hold: 1,980 ANIMA a message from Ronin, one more refused. The token's owner, a plain key, can add another minter and remove this pool; a stranger can't. Ronin's pool is CCIP's too."
  claims: "4c925e7a98d84571346a7be3655196e5da707abc722de3405b174e7bf20221e6"
related: []
---

## What happens

This pool mints ANIMA on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 1,980; more is refused.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e#code) acts only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) takes 6 of 16 ECDSA signatures.
- One message mints up to 1,980 [ANIMA](https://etherscan.io/token/0x153a381d1207862ca003f68600462faa66a828a7): the call was simulated from that off-ramp.
- [The token's owner](https://etherscan.io/address/0x0d637543a8bf4bb0c1dc7be1732d612817db2e0d), a plain key, can give the mint right to another contract and take it from this pool.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that commit store 0xe4167750 holds, which takes f+1 = 6 ECDSA signatures from a listed sender; their keys are public. The mint was simulated from that off-ramp for 1,980 ANIMA; one token more is refused, and from another account the same call reverts.

Who can change it: 0x0d637543, a plain key that owns the token, can give the mint right to a new bridge with a check of its own and then take it from this pool (move-grant, move-revoke). Revoking alone is no fix: it would strand the tokens on the other chains. The one other side is on Ronin: CCIP owns the pool, and the same key owns the token. Second, CCIP's timelock 0x44835bbb owns the pool and can point it at another router, after three hours.

Rating: the token's own admin can move the mint right, and the other chains' pools belong to the same CCIP administration: MEDIUM (the census on #7479).

### Checks

- eth_getCode at block 26,740,000: 17,051 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits for Ronin (the pool: 1,980 now, capacity 1,980, refilling 0.0229 a second).
- Who sets the limits and the router: the owner.
- A power of its own, apart from CCIP: that one key could also give the mint right to a forger and so mint ANIMA without this pool's limit.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed for #6611 after the confirmed pool cards, with parithosh's published scripts as the guide.
- 2027-01-02: confirmed by a second reader; the fix is now the token admin's move of the mint right, by the census's ruling (#7479, #7495).
