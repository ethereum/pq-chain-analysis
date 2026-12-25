---
id: wolfgamebridge-73e43e93-signer-key
format: 2
title: "Wolf Game bridge mints Gen2 NFTs on one ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints Wolf Gen2 NFTs with none given up; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  name: "WolfGameBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73e43e93078f3a03d86891a811d81f111e17f879#code
  proxy_of: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x31d97c2fb910232c9b458eff69a9fc1267e39765"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature before it mints."
evidence_level: source
checks:
- id: "recover"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  lines: [63, 67]
  has: "address _recoveredAddress = ECDSA.recover("
  says: "mint recovers the signer of the caller and mintId with ECDSA"
  for:
  - evidence-1
  - what
- id: "sigcheck"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  line: 68
  has: "require(signerAddress == _recoveredAddress, \"Invalid signature\");"
  says: "the recovered address must be the stored signer, else the mint reverts"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  line: 88
  has: "function updateSignerAddress(address newSignerAddress) external onlyOwner {"
  says: "the owner can replace the signer"
  for:
  - evidence-1
  - justification
  - action
- id: "setter-write"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  line: 90
  has: "signerAddress = newSignerAddress;"
  says: "updateSignerAddress writes the stored signer"
  for:
  - evidence-1
- id: "minted"
  call: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  fn: "mintIds(uint256)(uint256)"
  args: ["4570"]
  is: "26208"
  says: "the cited mint's mintId 4570 is recorded with token 26208"
  for:
  - evidence-2
- id: "tx"
  tx: "0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73"
  to: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  ok: true
  says: "a real mint to this proxy succeeded"
  for:
  - evidence-2
- id: "recip"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  line: 74
  has: "recipients[0] = msg.sender;"
  says: "the minted token goes to the caller"
  for:
  - what
- id: "migrate"
  source: "0x62074e272aeff86303062ba3a7a97e51a947972e"
  file: "contracts/abstract-migration/WolfGameBridge.sol"
  line: 78
  has: "woolfGen2.migrate(recipients, tokenIds);"
  says: "mint has the Wolf Gen2 contract issue the token"
  for:
  - what
- id: "owner"
  call: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  fn: "owner()(address)"
  args: []
  is: "0x31D97c2fB910232C9B458eFf69a9fc1267e39765"
  says: "the owner at the block"
  for:
  - justification
  - action
- id: "test-signer"
  call: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  data: "0xdb7fd408000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d19a0a2488427edfc8a2aa73f49ff825df1899d13bcc3e02b994e25b57fa0c0c53583f0170cc4137322e4f87a105d5f93d84393913977ddb6e9216d4e50530151b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x73e43e93078f3a03d86891a811d81f111e17f879":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: "0x"
  says: "with a test key stored as signer, its signature mints a Gen2 NFT to the caller at the block"
  for:
  - evidence-1
  - what
- id: "real-signer"
  call: "0x73e43e93078f3a03d86891a811d81f111e17f879"
  data: "0xdb7fd408000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d19a0a2488427edfc8a2aa73f49ff825df1899d13bcc3e02b994e25b57fa0c0c53583f0170cc4137322e4f87a105d5f93d84393913977ddb6e9216d4e50530151b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid signature"
  says: "the same mint is refused with the real signer stored"
  for:
  - evidence-1
- id: "signer-key"
  nonce: "0x621497209057bb725418ebf39a5d738febaa3075"
  is: 0
  says: "the signer is a key that has sent no transaction"
  for:
  - notes
- id: "owner-live"
  nonce: "0x31d97c2fb910232c9b458eff69a9fc1267e39765"
  min: 300
  says: "the owner key has sent 300 transactions, so the upgrade path is live"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: mint issues Gen2 NFTs on one stored ECDSA signer, live at the block per the test-key mint; the owner key is live and can upgrade, so MEDIUM (a contract upgrade) fits."
  claims: "a0c947ec06d19348f8b8957627866826c060f6fa3df52124dadd611ab37b435c"
related:
- wolfgamebridge-73e43e93-rotate-signer-before-migrating
---

## What happens

WolfGameBridge mints a Wolf Gen2 NFT to a caller who brings a signature of its stored key. A quantum attacker who derives that key can mint NFTs to itself without giving up an older one, at the cost of the collection's holders.

## Evidence

- [mint](https://etherscan.io/address/0x62074e272aeff86303062ba3a7a97e51a947972e#code) recovers the signer with ECDSA and requires the stored signerAddress; updateSignerAddress lets the owner replace it.
- [A mint](https://etherscan.io/tx/0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73) through this proxy succeeded at block 26,368,560, so the signed path is in use.

## Reviewer notes

### Mechanism

mint (WolfGameBridge.sol 60-79) refuses a used mintId (61), hashes the caller and mintId (63), recovers the signer with OpenZeppelin ECDSA.recover (64-67, ecrecover at ECDSA.sol 148), requires it to equal signerAddress (68), records the mintId and calls woolfGen2.migrate to send the next token id to the caller (70-78). updateSignerAddress (88-91, onlyOwner) writes a new non-zero signerAddress; _authorizeUpgrade (95) is onlyOwner too. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x62074e272aeff86303062ba3a7a97e51a947972e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x31d97c2fb910232c9b458eff69a9fc1267e39765
- the verified source of 0x62074e272aeff86303062ba3a7a97e51a947972e can upgrade: _authorizeUpgrade in WolfGameBridge does not always revert
- Sourcify for 0x73e43e93078f3a03d86891a811d81f111e17f879: verified, name ERC1967Proxy
- Sourcify for 0x62074e272aeff86303062ba3a7a97e51a947972e: verified, name WolfGameBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: signerAddress (slot 0) is a key that has sent no transaction; a test key written there mints at the block and the real slot refuses it. The owner, which can upgrade and replace the signer, is a key with 300 transactions. No pause guards mint.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the test-key mint and the signer and owner checks.
