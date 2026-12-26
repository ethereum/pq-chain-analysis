---
id: wolfgamebridge-e195ddbb-signer-key
format: 2
title: "Wolf Game bridge mints NFTs on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints NFTs without a cap here; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe195ddbb48bf2ccee049cff277e8344643f54b21"
  name: "WolfGameBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe195ddbb48bf2ccee049cff277e8344643f54b21#code
  proxy_of: "0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on mints."
evidence_level: source
checks:
- id: "recover"
  source: "0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  file: "/contracts/aux/WolfGameBridge.sol"
  lines: [48, 52]
  has: "signerAddress == messageHash.toEthSignedMessageHash().recover(signature)"
  says: "mint recovers the signature over (caller, mintId) with ECDSA and requires it to equal the stored signerAddress"
  for: [evidence-1, what, justification, action, notes]
- id: "mintcall"
  source: "0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  file: "/contracts/aux/WolfGameBridge.sol"
  lines: [54, 56]
  has: "woolfGen2.mint(msg.sender);"
  says: "after the signature check, mint mints a Gen2 token to the caller"
  for: [evidence-1, what, notes]
- id: "rotate"
  source: "0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  file: "/contracts/aux/WolfGameBridge.sol"
  lines: [66, 68]
  has: "function updateSignerAddress(address newSignerAddress) external onlyOwner"
  says: "the owner can replace the signer with any non-zero address"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0xe195ddbb48bf2ccee049cff277e8344643f54b21"
  fn: "owner()(address)"
  is: "0x25025e203f892f50c357bc0703eaf258879a8def"
  says: "the owner that can replace the signer"
  for: [evidence-2, notes]
- id: "signer"
  call: "0xe195ddbb48bf2ccee049cff277e8344643f54b21"
  fn: "signerAddress()(address)"
  is: "0xb0485fa76b10ae597c1449a2b5d84785e1d2d61e"
  says: "the stored signer key is set"
  for: [what, notes]
- id: "gen2-name"
  call: "0xfb40afd6b7cb87922e4fd828771c62421447e1d5"
  fn: "name()(string)"
  is: "Wolf Gen2"
  says: "the contract the bridge mints through is named Wolf Gen2"
  for: [what, notes]
- id: "controller"
  call: "0xfb40afd6b7cb87922e4fd828771c62421447e1d5"
  fn: "controllers(address)(bool)"
  args: ["0xe195ddbb48bf2ccee049cff277e8344643f54b21"]
  is: true
  says: "Wolf Gen2 lists this bridge as a controller allowed to mint"
  for: [what, notes]
- id: "mint-ok"
  call: "0xfb40afd6b7cb87922e4fd828771c62421447e1d5"
  data: "0x6a627842000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe195ddbb48bf2ccee049cff277e8344643f54b21"
  is: "0x"
  says: "a Gen2 mint called by the bridge succeeds at the block, so the signed path is open"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xe195ddbb48bf2ccee049cff277e8344643f54b21"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000005641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c"
  says: "the proxy's admin contract is 0x5641…e14c"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c"
  fn: "owner()(address)"
  is: "0x25025e203f892f50c357bc0703eaf258879a8def"
  says: "the admin contract's owner is 0x2502…8def"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c"
  data: "0x99a88ec4000000000000000000000000e195ddbb48bf2ccee049cff277e8344643f54b21000000000000000000000000e686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  from: "0x25025e203f892f50c357bc0703eaf258879a8def"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x2502…8def calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c"
  data: "0x99a88ec4000000000000000000000000e195ddbb48bf2ccee049cff277e8344643f54b21000000000000000000000000e686fb68b98f4e1508e98d0b8799f79f6db0f2aa"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: wolf Game bridge mints NFTs on one stored key's forgeable signature."
  claims: "1105ef13a4be0028a368440fd8c5a79d5f40339a553de9a7a938ffc7c3b48aab"
related:
- wolfgamebridge-e195ddbb-rotate-signer-before-migrating
---

## What happens

This bridge mints a Wolf Gen2 NFT to a caller who shows an ECDSA signature of one stored key over the caller and a mint id. A quantum attacker who derives that key can mint any number of NFTs to itself and dilute every holder.

## Evidence

- [mint](https://etherscan.io/address/0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa#code) requires the recovered address to equal the stored signerAddress, then mints through Wolf Gen2.
- [updateSignerAddress](https://etherscan.io/address/0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

mint(mintId, signature) (WolfGameBridge 45-57) requires an unused mint id, recovers the signer of (msg.sender, mintId) with OpenZeppelin ECDSA, requires signerAddress and calls woolfGen2.mint. The bridge is a Gen2 controller. updateSignerAddress and the upgrade are for its owners. The last mint was in block 19,933,047. The signed path is live: signerAddress is set and mint is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa
- EIP-1967 admin slot at block 26,700,000: 0x5641d3f12e8dd979bc0dd555d4c3dd6f5d48e14c
- Sourcify for 0xe195ddbb48bf2ccee049cff277e8344643f54b21: verified, name TransparentUpgradeableProxy
- Sourcify for 0xe686fb68b98f4e1508e98d0b8799f79f6db0f2aa: verified, name WolfGameBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: taking NFTs people hold: the bridge mints only.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
