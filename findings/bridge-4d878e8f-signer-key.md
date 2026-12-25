---
id: bridge-4d878e8f-signer-key
format: 2
title: "Sygma bridge executes transfers on one MPC ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key releases what the bridge's handlers hold; its admin can pause it and withdraw the tokens."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d878e8fb90178588cda4cf1dccdc9a6d2757089#code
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
action: "Withdraw the tokens to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "verify"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  lines: [421, 425]
  has: "return signer == _MPCAddress;"
  says: "verify recovers one signature with ECDSA and accepts it only if it is the stored MPC address"
  for:
  - evidence-1
  - what
- id: "endkeygen"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  lines: [361, 364]
  has: "if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();"
  says: "endKeygen sets the MPC address once and reverts if it is already set"
  for:
  - evidence-1
  - justification
  - action
- id: "adminw"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  line: 235
  has: "function adminWithdraw("
  says: "an admin can withdraw tokens from a handler"
  for:
  - evidence-2
  - justification
  - notes
- id: "paused"
  call: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for:
  - evidence-2
- id: "execverify"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  line: 319
  has: "if (!verify(proposals, signature)) revert InvalidProposalSigner();"
  says: "proposals run only when verify passes"
  for:
  - what
- id: "nogate"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  line: 317
  has: "function executeProposals(Proposal[] memory proposals, bytes calldata signature) public whenNotPaused {"
  says: "executeProposals checks only the pause: whoever holds the signature submits it"
  for:
  - what
- id: "hasaccess"
  call: "0xf433efdf1fb438f9d79d1e71df2c2bdeac95e28e"
  fn: "hasAccess(bytes4,address)(bool)"
  args: ["0xffaac0eb", "0x695bd50cb07ffbd4098b272ce8b52b3c256ca049"]
  is: true
  says: "the access control lets 0x695b...a049 call adminUnpauseTransfers"
  for:
  - justification
  - action
- id: "project"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  line: 1
  has: "(c) 2022 Sygma"
  says: "the verified source names Sygma"
  for:
  - notes
- id: "unpause"
  source: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  file: "project:/contracts/Bridge.sol"
  lines: [150, 152]
  has: "_unpause(_msgSender());"
  says: "adminUnpauseTransfers unpauses the bridge for an allowed caller once the MPC address is set"
  for:
  - notes
- id: "paused-at"
  logs: "0x4d878e8fb90178588cda4cf1dccdc9a6d2757089"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 23796006
  to: 23796006
  min: 1
  says: "the bridge logged Paused in block 23,796,006"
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
  note: "tools/verify_card.py, another model, from --prepare: verify (lines 421-425) compares one ECDSA signer with _MPCAddress, which endKeygen sets once (361-364); paused since block 23,796,006, with adminUnpauseTransfers allowed to 0x695b"
  claims: "9c389e2e6995f41ff364e5a59f52ddd157724ce82fc40efebc37488cb590da9b"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (lines 421-425) compares one ECDSA signer with _MPCAddress, which endKeygen sets once (361-364); paused since block 23,796,006, with adminUnpauseTransfers allowed to 0x695b"
  claims: "b7eec06413d1b32dd25d552eb29e48a2753eeaf690a40a1f0a1333b4505f4e81"
related:
- bridge-4d878e8f-fixed-signer
---

## What happens

This bridge carries out transfers from other chains when one address, held jointly by its relayers, has signed them with ECDSA. The address can't be changed. A quantum attacker who derives its key can release the tokens the bridge's handlers hold.

## Evidence

- [verify](https://etherscan.io/address/0x4d878e8fb90178588cda4cf1dccdc9a6d2757089#code) compares one recovered signer with the stored MPC address; endKeygen sets it once and reverts after.
- An admin can [withdraw a handler's tokens](https://etherscan.io/address/0x4d878e8fb90178588cda4cf1dccdc9a6d2757089#code), and the bridge is paused at the block.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol line 317) checks only whenNotPaused, not who sends it; it calls verify (lines 407-426), which hashes the proposals with EIP-712, recovers one signature with OpenZeppelin ECDSA and returns signer == _MPCAddress; a mismatch reverts with InvalidProposalSigner (line 319). On a match each unexecuted proposal goes to the handler mapped to its resourceID. _MPCAddress is written only by endKeygen (lines 361-367), which reverts with MPCAddressIsNotUpdatable once it is set; no other function writes it and the contract is not a proxy. adminChangeAccessControl only changes who may call admin functions, not the key. The bridge has been paused since block 23,796,006, so the signed path is dormant; an account the access control allows (0x695b...a049) can reopen it with adminUnpauseTransfers. Rated MEDIUM (exposure rubric, step 3): the admin withdraws the tokens to a new deployment.

### Checks

- eth_getCode at block 26,700,000: 10,013 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x4d878e8fb90178588cda4cf1dccdc9a6d2757089: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause dated and its reopening condition named.
