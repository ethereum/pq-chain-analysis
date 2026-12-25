---
id: bridge-5bcbf87c-signer-key
format: 2
title: "Bridge deposits need a permit signed with its owner's ECDSA key"
status: confirmed
severity: LOW
justification: "A forged permit only lets the sender deposit its own tokens; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b#code
  proxy_of: "0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x927b29c7c3d7d56b982104596fe50b9a0ef6a736"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check a post-quantum signature, or drop the permit."
evidence_level: source
checks:
- id: "recover"
  source: "0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44"
  file: "contracts/main/libraries/ECDSAChecks.sol"
  lines: [54, 67]
  has: "address _signer = _messageHash.recover("
  says: "validate recovers the signature and requires the recovered address to equal the signer address"
  for:
  - evidence-1
  - what
- id: "signer"
  source: "0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44"
  file: "contracts/main/modules/bridge/Bridge.sol"
  line: 551
  has: "signerAddress: owner(),"
  says: "the expected signer passed to the check is owner()"
  for:
  - evidence-2
  - what
- id: "owner"
  call: "0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b"
  fn: "owner()(address)"
  is: "0x927b29c7c3d7d56b982104596fe50b9a0ef6a736"
  says: "the owner address"
  for:
  - what
  - justification
  - action
- id: "mapper"
  call: "0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b"
  fn: "Mapper()(address)"
  is: "0x9b9f7f5804385793c1a757c85249c83248d171f3"
  says: "the Mapper address the contract reads"
  for:
  - what
- id: "map1"
  call: "0x9b9f7f5804385793c1a757c85249c83248d171f3"
  fn: "mapInfo(uint256)(uint256,uint256,uint8,uint8,bytes32,bytes32,bool,bool,bool)"
  args: [1]
  is: [1, 1875, 1, 0, "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0x000000000000000000000000f97b9bf62916f1eb42dd906a7254603e7b9fc4a7", false, true, false]
  says: "map id 1 reads withdraw type 0 and allowed true"
  for:
  - what
- id: "wt"
  source: "0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44"
  file: "contracts/main/modules/mapper/interfaces/IMapper.sol"
  lines: [31, 35]
  has: "None,"
  says: "withdraw type 0 is None"
  for:
  - what
- id: "receive-direct"
  source: "0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44"
  file: "contracts/main/modules/bridge/Bridge.sol"
  lines: [204, 209]
  has: "onlyOwner"
  says: "receiveTokens, which pays bridged tokens out, is a direct owner call with no signature"
  for:
  - what
  - notes
- id: "owner-eoa"
  code: "0x927b29c7c3d7d56b982104596fe50b9a0ef6a736"
  is: empty
  says: "the owner has no code at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate (ECDSAChecks.sol 54-67) recovers and compares with owner() (Bridge.sol 551) on deposits only; receiveTokens is onlyOwner (204-209), so the signature releases nothing"
  claims: "daa4b18cc76f381d4a2031f944d7c860600b3cb6fb2e2ab075d14de766a2e73f"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate (ECDSAChecks.sol 54-67) recovers and compares with owner() (Bridge.sol 551) on deposits only; receiveTokens is onlyOwner (204-209), so the signature releases nothing"
  claims: "fd251757ab1dc1a4517bf5ff9e68deca50922310ef5ed37f32e23f924f23f6a5"
related:
- bridge-5bcbf87c-rotate-signer-before-migrating
---

## What happens

This bridge takes a user's deposit only with a permit signed by the owner's key, checked with ECDSA. A quantum attacker who derives that key can approve its own deposits. The signature releases nothing the bridge holds.

## Evidence

- [ECDSAChecks.validate](https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code) recovers the signature and compares it with the signer address passed in.
- [bridgeTokens](https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code) passes the owner as that signer address.

## Reviewer notes

### Mechanism

bridgeTokens (Bridge.sol line 126) builds a hash of the sender, destination, token, gas, amount, chains, deadline and salt, and ECDSAChecks.validate (lines 54-67) requires that owner() signed it (line 551); map id 1 reads isAllowed true. The owner is a plain account. What the bridge pays out leaves by receiveTokens and the withdraw functions, direct owner calls with no signature, and an upgrade is the owner's too (line 418). Rated LOW (exposure rubric, step 1): the signature only admits the sender's own deposit.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x927b29c7c3d7d56b982104596fe50b9a0ef6a736
- the verified source of 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44 can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify and Etherscan (a Similar Match only) for 0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b: not verified; Etherscan shows only a Similar Match of 0x7daaf1eb3bacf883eaa96acf8320ad8428192890, a lead
- Etherscan for 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism rewritten from the source, with the owner's direct payout path.
