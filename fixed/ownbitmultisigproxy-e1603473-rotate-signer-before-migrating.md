---
id: ownbitmultisigproxy-e1603473-rotate-signer-before-migrating
format: 2
title: "Ownbit 2-of-2 wallets lock if their owners' accounts take real code unrotated"
status: confirmed
severity: "INFORMATIONAL"
justification: "The owners are fixed at initialize and spend needs their signatures; no function replaces an owner."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe160347388e5360843001c9a8db6f3fcab27b3ee"
  name: "OwnbitMultiSigProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe160347388e5360843001c9a8db6f3fcab27b3ee#code
  proxy_of: "0xad63df1c78aaddc3ee033308671ed59ee19e20a8"
  copies: 3
  family: "0xef4df4f2605254fee9d2ea1397c66bf44aa8e28fa3a238b27cfe7272781ef23d"
  upgradeable:
  admin:
value:
  usd: 5839
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "Move the funds out with a signed spend before any owner's account takes real code; a new wallet replaces the key."
evidence_level: "source"
checks:
- id: owners
  call: "0xe160347388e5360843001c9a8db6f3fcab27b3ee"
  fn: getOwners()(address[])
  is: ["0x226faf619c4443066199f6bfdac65db1e39f9c01", "0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d"]
  says: the wallet has two owners
  for: [what, evidence-2]
- id: required
  call: "0xe160347388e5360843001c9a8db6f3fcab27b3ee"
  fn: getRequired()(uint256)
  is: "2"
  says: both owners must sign a spend
  for: [what, evidence-2]
- id: nonce
  call: "0xe160347388e5360843001c9a8db6f3fcab27b3ee"
  fn: getSpendNonce()(uint256)
  is: "60"
  says: the wallet has executed 60 signed spends
  for: [evidence-2]
- id: owner-1-code
  code: "0x226faf619c4443066199f6bfdac65db1e39f9c01"
  is: empty
  says: owner 1 is a plain key
  for: [justification]
- id: owner-2-code
  code: "0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d"
  is: empty
  says: owner 2 is a plain key
  for: [justification]
- id: recover
  source: "0xad63df1c78aaddc3ee033308671ed59ee19e20a8"
  file: OwnbitMultiSig_AccidentProtection.sol
  line: 170
  has: "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"
  says: spend recovers each signature with the precompile
  for: [what, evidence-1, action]
- id: distinct
  source: "0xad63df1c78aaddc3ee033308671ed59ee19e20a8"
  file: OwnbitMultiSig_AccidentProtection.sol
  lines: [161, 172]
  has: "function _validSignature(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes memory data) private returns (bool) {"
  says: spend needs the required count of owner signatures
  for: [what]
- id: init
  source: "0xad63df1c78aaddc3ee033308671ed59ee19e20a8"
  file: OwnbitMultiSig_AccidentProtection.sol
  lines: [58, 69]
  has: "function initialize(address[] memory _owners, uint _required) public validRequirement(_owners.length, _required) {"
  says: initialize fixes the owners once and no other function writes them
  for: [justification, action]
- id: proxy-target
  source: "0xe160347388e5360843001c9a8db6f3fcab27b3ee"
  file: OwnbitMultiSigV11(Proxy).sol
  line: 5
  has: "address public constant implementation = 0xAd63df1c78AaddC3Ee033308671Ed59ee19E20a8;"
  says: the proxy fixes this implementation in its code
  for: [proxy_of, evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "695c81c8d38d0f48541bcd31de1dd185d192c0849fb9432ae573f400e1cac5ec"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
---

## What happens

This 2-of-2 multisig wallet moves funds only through spend, with both owners' ECDSA signatures and no way to replace an owner. An owner whose account takes real code can no longer sign; once either owner's key stops verifying, the wallet's funds lock.

## Evidence

- [spend](https://etherscan.io/address/0xad63df1c78aaddc3ee033308671ed59ee19e20a8#code) recovers each signature with ecrecover and requires the owner signatures; initialize fixes the owner list once.
- [The wallet](https://etherscan.io/address/0xe160347388e5360843001c9a8db6f3fcab27b3ee#readContract) has two owners, needs both, and has run 60 signed spends.
- [The proxy](https://etherscan.io/address/0xe160347388e5360843001c9a8db6f3fcab27b3ee#code) fixes the implementation as a constant.

## Reviewer notes

### Mechanism

The address is an Ownbit proxy whose code fixes the implementation as a constant (OwnbitMultiSigV11(Proxy).sol, line 5). spend is the only path that moves funds: it recovers every signature with ecrecover (line 170) and requires the recovered addresses to be owners (_distinctOwners, line 182), of which at least getRequiredWithoutInactive() must sign (line 165). initialize (line 58) fixes the owner list once; no function adds or removes an owner. Under EIP-8151 an owner whose account has real code is not recovered; with required 2 of 2, the wallet locks when either owner migrates. isValidSignature (line 275) answers ERC-1271 for the wallet itself and does not help the owners sign.

### Checks

- Header facts at block 26,590,000; row 220 of the post-snapshot proxy rows (#524, task #559), family `0xef4df4f2`, 3 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).