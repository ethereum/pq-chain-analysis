---
id: atomicmintcontract-cbabb568-signer-quorum
format: 2
title: "Mint bridge trusts two of three executors' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint without limit; the proxy admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  name: "AtomicMintContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a#code
  proxy_of: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum executor signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/Permissions.sol"
  line: 300
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor's signature is recovered with ecrecover and must match the executor named"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/Permissions.sol"
  line: 265
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "at least the threshold of executors must sign"
  for: [evidence-1, what]
- id: "member"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/Permissions.sol"
  line: 290
  has: "require(isExecutor, \"Non-executor\");"
  says: "each signer must be in the stored executor set"
  for: [evidence-1, what, justification, action]
- id: "execmint"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/mint/AtomicMintContract.sol"
  lines: [73, 84]
  has: "MintableERC20(tokenAddr).mint(recipient, amount);"
  says: "executeMint checks the executors' signatures and then mints"
  for: [what]
- id: "executors"
  call: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  fn: "getActiveExecutors()(address[],uint256,uint256,uint256)"
  is: [["0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153", "0x8f3c6735152074e4ce2b31bba8b48f128998d76d", "0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2"], 2, 1, 0]
  says: "three executors, threshold two, at index 0"
  for: [evidence-1, what]
- id: "rotate"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/Permissions.sol"
  lines: [180, 212]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors installs a new executor set signed by the current executors"
  for: [evidence-2]
- id: "delay"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/Permissions.sol"
  line: 187
  has: "require(activeSince > block.timestamp + 36 hours"
  says: "a new set takes effect no sooner than 36 hours later"
  for: [evidence-2]
- id: "upgrade"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 27
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}"
  says: "the admin can upgrade the code"
  for: [evidence-2, admin]
- id: "admin"
  call: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  fn: "getAdmin()(address)"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: "the admin at the block"
  for: [evidence-2, what, admin]
- id: "tokens"
  call: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  fn: "getSupportedTokens()(address[],uint8[],uint8[])"
  is: [[], [], []]
  says: "no token is registered at the block"
  for: [what, notes]
- id: "tokenreq"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/ReqHelpers.sol"
  line: 168
  has: "require(tokenAddr != address(0), \"Invalid tokenIndex\");"
  says: "a request for an unregistered token reverts"
  for: [what, notes]
- id: "addtoken"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 29
  has: "function addToken(uint8 tokenIndex, address tokenAddr) external onlyAdmin {"
  says: "the admin can register a token"
  for: [what]
- id: "open-submit"
  source: "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773"
  file: "contracts/mint/AtomicMintContract.sol"
  lines: [68, 68]
  has: "function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeMint has no caller check"
  for: [what]
- id: "do-upgrade"
  call: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  data: "0x4f1ef28600000000000000000000000018bc68fc6037bf46c197f4ea44e0c0fb5177e77300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  is: "0x"
  says: "an upgrade passes when 0x0000…e1e1 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"
  data: "0x4f1ef28600000000000000000000000018bc68fc6037bf46c197f4ea44e0c0fb5177e77300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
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
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint (68-84) mints after _checkMultiSignatures (265-300) finds two of the three listed executors; no token is registered yet, as the notes say; the admin's upgrade passes"
  claims: "0807d348fd6ac7dd9e6775f2d05cc5e842398246e7262675bf5c081027852b67"
related:
- atomicmintcontract-cbabb568-rotate-signer-before-migrating
---

## What happens

This bridge mints tokens for a deposit on another chain when two of its three executors sign with ECDSA. Any account may send the call. A quantum attacker who derives two keys can mint any registered token without limit.

## Evidence

- [The verified code](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) recovers each executor's signature with ECDSA and needs the threshold, two at the block.
- [updateExecutors](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) installs a set signed by the current executors, active 1.5 to 5 days later; the admin can also upgrade.

## Reviewer notes

### Mechanism

executeMint and executeBurn (AtomicMintContract.sol 68-146) call _checkMultiSignatures (Permissions.sol 245-300): distinct listed executors, at least the threshold (2), and ecrecover equal to each. updateExecutors installs a new set on the current one's signatures, after a delay. The admin registers tokens and can upgrade. No token is registered at the block, so executeMint reverts until the admin adds one. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a: verified, name ERC1967Proxy
- Sourcify for 0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773: verified, name AtomicMintContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one executor being enough: the threshold is 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the mint path is dormant until the admin registers a token, which the notes now say; the admin's upgrade is the fix, so MEDIUM stands.
