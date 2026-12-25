---
id: nftbridgetransfers-3a470598-signer-quorum
format: 2
title: "NFT bridge settings change on two of three managers' keys"
status: confirmed
severity: MEDIUM
justification: "Two forged manager keys redirect the bridge's vault; the managers can replace a key, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  name: "NFTBridgeTransfers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge whose settings need a post-quantum approval."
evidence_level: source
checks:
- id: "verify"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  line: 380
  has: "address mSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig);"
  says: "the approval is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  line: 381
  has: "require(mSigner == managers[0] || mSigner == managers[1] || mSigner == managers[2], \"Invalid signature\"  );"
  says: "the recovered address must be one of the stored managers"
  for:
  - evidence-1
  - what
- id: "different"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  line: 382
  has: "require(mSigner != msg.sender, \"Signature from different managers required\");"
  says: "the signer must be a manager other than the caller"
  for:
  - evidence-1
- id: "ismanager"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  line: 306
  has: "require(managers[0] == msg.sender || managers[1] == msg.sender || managers[2] == msg.sender, \"Not manager\");"
  says: "only one of the three stored managers can call the settings"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "rotate"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  lines: [387, 393]
  has: "managers[_index] = _manager;"
  says: "changeManager replaces a manager after verifyApproval passes"
  for:
  - evidence-2
  - justification
  - action
- id: "unlockapproval"
  source: "0x3a47059869d6b650086ca9081ae00e9aad9135a4"
  file: "NFTBridgeTransfers.sol"
  lines: [370, 376]
  has: "IERC721(NFT2DAddress).setApprovalForAll(unlocker, _approval);"
  says: "the unlocker's approval over held NFTs is set only through verifyApproval"
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: verifyApproval recovers with ECDSA (380) and requires another stored manager (381-382) for every setting, including the unlocker's approval over held NFTs (370-376)"
  claims: "eded9ec1eaad8a7ba8abb57b7865b5feffc4e4be9e07d8d112cb1649ce5c3f25"
related:
- nftbridgetransfers-3a470598-rotate-signer-before-migrating
---

## What happens

Three managers run this NFT bridge: one calls, and another signs with ECDSA. Together they set the vault and who may unlock NFTs. A quantum attacker who derives two managers' keys can point both to itself and take NFTs that users deposit.

## Evidence

- [verifyApproval](https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code) recovers the signature with ECDSA and accepts only a stored manager other than the caller.
- [changeManager](https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code) replaces a manager key when one manager calls and another signs.

## Reviewer notes

### Mechanism

setBankVault, setGasFee, setUnlocker, setUnlockerApproval and changeManager are gated by isManager (lines 305-308: msg.sender is one of managers[0..2]) and call verifyApproval (lines 378-385), which recovers an eth_sign signature over (value, taskIndex, function id) with ECDSA, requires the signer to be one of the three stored managers and different from the caller, and marks the task used. setUnlockerApproval (lines 370-376) is the only way deposited NFTs leave: it approves the unlocker on both NFT contracts. changeManager (lines 387-393) replaces any of the three managers. bridgeSend needs no signature and keeps working. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 6,518 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x3a47059869d6b650086ca9081ae00e9aad9135a4: verified, name NFTBridgeTransfers
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
