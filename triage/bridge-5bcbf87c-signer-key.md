---
id: bridge-5bcbf87c-signer-key
format: 2
title: "Bridge deposits need a permit signed with its owner's ECDSA key"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

signer: the owner is the expected signer; recover: validate recovers and compares; mapper and map1: the Mapper address and its mapInfo read for map id 1; allowed, wtcheck and wt: the lines that require these values and the enum. Rated LOW (exposure rubric): the signature only admits the sender's own deposit.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x927b29c7c3d7d56b982104596fe50b9a0ef6a736
- the verified source of 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44 can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify and Etherscan (a Similar Match only) for 0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b: not verified; Etherscan shows only a Similar Match of 0x7daaf1eb3bacf883eaa96acf8320ad8428192890, a lead
- Etherscan for 0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
