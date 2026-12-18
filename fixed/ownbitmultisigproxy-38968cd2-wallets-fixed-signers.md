---
id: ownbitmultisigproxy-38968cd2-wallets-fixed-signers
format: 2
title: Multisig wallet locks its funds if either of its two owners takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the owners can move the funds to another wallet first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"
  name: "OwnbitMultiSigProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x38968cd2ab1630c74769f7a90d173c243c6a3dcd#code
  proxy_of: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  copies: 6
  family: "0x9efdbbee344143a449d180a7db1595a287b425f947a16076ca351c525526f330"
  upgradeable: "no"
  admin:
value:
  usd: 1646964
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Move the funds, with both owners signing, to a wallet with changeable owners before either owner's account takes real code.
evidence_level: source
checks:
- id: proxy
  bytecode: "0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"
  has: "738ff6ebd112577e471530d175ce151f1dcbdc4b8a5af4"
  says: the wallet's code delegates every call to the fixed Ownbit implementation
  for: [proxy_of, upgradeable]
- id: proxy-impl
  call: "0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"
  fn: implementation()(address)
  is: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  says: and names it
  for: [proxy_of]
- id: recover
  source: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  file: OwnbitMultiSig_Standard.sol
  line: 131
  has: "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"
  says: spend recovers each signature with ecrecover
  for: [what, evidence-1]
- id: required
  source: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  file: OwnbitMultiSig_Standard.sol
  line: 126
  has: "require(vs.length >= required);"
  says: and needs at least the required number of them
  for: [what, evidence-1]
- id: owners-only
  source: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  file: OwnbitMultiSig_Standard.sol
  line: 143
  has: "if (!isOwner[addrs[i]]) {"
  says: each from a distinct owner
  for: [what, evidence-1]
- id: init-once
  source: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  file: OwnbitMultiSig_Standard.sol
  line: 52
  has: 'require(owners.length == 0, "Already initialized");'
  says: the owners are set once; no function changes them
  for: [what, justification]
- id: spend-fn
  source: "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"
  file: OwnbitMultiSig_Standard.sol
  line: 107
  has: "function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes calldata data) external {"
  says: spend takes the signatures from any sender
  for: [what, evidence-1, action]
- id: owners
  call: "0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"
  fn: getOwners()(address[])
  is: ["0xc21dc079cf946b75b8e945489db0579e3d5c6382", "0x1053a4b13e13163700c9819e4d5191b418f96d61"]
  says: the wallet has two owners
  for: [what, evidence-2]
- id: required-2
  call: "0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"
  fn: getRequired()(uint256)
  is: "2"
  says: and needs both
  for: [what, evidence-2, action]
- id: owner1-code
  code: "0xc21dc079cf946b75b8e945489db0579e3d5c6382"
  is: empty
  says: owner 1 has no code
  for: [justification]
- id: owner2-code
  code: "0x1053a4b13e13163700c9819e4d5191b418f96d61"
  is: empty
  says: owner 2 has no code
  for: [justification]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x38968cd2ab1630c74769f7a90d173c243c6a3dcd"]
  is: "1166250771923440602094"
  says: the wallet holds 1,166.25 ETH
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spend recovers every signature with ecrecover and needs both fixed owners (getRequired 2); owners never change, so either owner migrating locks the wallet: a migration notice"
  claims: "26895af5827b25069d87a316bb537f8c971ece3ac45dd632f42309cb0ff33b51"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Any sender can submit spend through the proxy after both owners' wallets vouch for their own signatures in that transaction."
related: []
---

## What happens

This Ownbit 2-of-2 multisig pays out only on ECDSA signatures of both its fixed owners, sent by anyone. If either
owner's account takes real code, its signature stops counting and the wallet's 1,166 ETH can no longer move; an
EIP-7702 delegation keeps working.

## Evidence

- [spend](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and needs the required number
  of distinct owners; there is no ERC-1271 path and no owner change.
- [The wallet](https://etherscan.io/address/0x38968cd2ab1630c74769f7a90d173c243c6a3dcd#readContract) has two owners, requires both, and holds 1,166.25 ETH.

## Reviewer notes

### Mechanism

The address is a minimal proxy with the Ownbit implementation `0x8ff6ebd1` fixed in its code. spend (lines 107-119)
calls _validSignature (lines 122-135), which recovers every signature with ecrecover (line 131) and requires at least
`required` distinct owners (lines 126, 138-150). initialize (lines 51-62) sets owners and `required` once, and no
function changes them. Under EIP-8151 an owner with real code is not recovered, so with two owners and `required` 2,
either owner migrating first locks the wallet.

### Checks

- Header facts at block 26,590,000; 6 wallets created in blocks 26,438,000 to 26,588,999 run this implementation (the
  post-snapshot proxy rows of #524); they hold $1.76M, this one $1.65M. Its spend nonce is 3.
- Both owners have no code and nonce 0.
- Ruled out: another way out: spend is the only function of the implementation that sends value or calls out.
- Not judged here: the owners' quantum exposure (two fixed ECDSA keys over this balance), a different issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation, as the registry's fixed-signer wallet cards (task #561).
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
