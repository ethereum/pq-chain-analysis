---
id: hanswalletfactory-bcb1c171-fixed-signer
format: 2
title: "HANS wallets can't be opened once the service key's account has code"
status: candidate
severity: INFORMATIONAL
justification: "If the key takes code, users can't open a wallet and can't make it vouch; nothing replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  name: "HANSWalletFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66#code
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
impact: liveness
unfixed: third-party
action: "Keep the service key's account free of code, or deploy a factory with a new key first."
evidence_level: source
checks:
- id: "recover"
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 143
  has: "ECDSA.recover(digest, consent.service) != hans"
  says: "an activation needs the service key's ECDSA signature"
  for: [what, evidence-1, justification]
- id: "code-refused"
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 117
  has: "if (hans.code.length != 0 || hana.code.length != 0) revert InvalidSetup();"
  says: "and it stops outright once that account has any code"
  for: [what, evidence-2, justification]
- id: "fixed"
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  line: 39
  has: "address public immutable hans;"
  says: "the service key is fixed at deployment"
  for: [what, evidence-1, justification, action]
- id: "service"
  call: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  fn: "hans()(address)"
  is: "0x14fdf375df1d420ec5071b4a3573faea81a04540"
  says: "the service key at the block"
  for: [what, evidence-1, notes]
- id: "service-plain"
  code: "0x14fdf375df1d420ec5071b4a3573faea81a04540"
  is: empty
  says: "it is an account with no code today"
  for: [action, notes]
- id: "open"
  source: "0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66"
  file: "out/family/versioned-build/1/src/HANSWalletFactory.sol"
  lines: [112, 115]
  has: "function activate("
  says: "anyone may send an activation"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This factory opens HANS wallets. A user's activation needs the ECDSA signature of one service key, fixed when the factory was deployed, and the code also refuses when that account has any code. If the key's holder migrates, nobody can open a new wallet here, and no function replaces the key.

## Evidence

- [activate](https://etherscan.io/address/0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66#code) recovers the service signature with ECDSA and compares it with the immutable key hans.
- [The first line of activate](https://etherscan.io/address/0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66#code) reverts when that key's account has code, an EIP-7702 delegation included.

## Reviewer notes

### Mechanism

activate (HANSWalletFactory.sol) first requires that hans and hana have no code, then _approvedStart recovers the service signature over the wallet, its policy and a deadline and compares it with hans, an immutable. The user sends it, or anyone for the user; the service key loses nothing by a failure, and no function changes it: unfixed third-party (patterns.md, PQ-17). The code test makes it stricter than EIP-8151: a delegated account is refused too. resumeExit, for a wallet whose exit was finalized on Base, asks two guardians and not this key.

INFORMATIONAL: it breaks only if the key's holder gives its account code, and what is lost is the opening of new wallets.

### Checks

- eth_getCode at block 26,726,400: 12,067 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,400: no answer
- Etherscan for 0xbcb1c171fd7dd9c76bf402db8a2faee0f4737f66: verified, name HANSWalletFactory
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- The policy's guardians are plain accounts too; the wallet's own owners can replace them by a Safe transaction (useAccess in HANSAuthority.sol), so they are covered.
- HANSBudget's payJob needs the same key. A budget that can't pay returns its money to the wallet once it expires.
- The factory had no transaction at the block.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973.
