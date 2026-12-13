---
id: floorammgovv2-d6744fe6-rotate-signer-before-migrating
format: 2
title: Referral-signed AMM contract with initializers disabled, no state of its own
status: candidate
severity: INFORMATIONAL
justification: Raw ECDSA against a stored key, but nothing is stored or settable here; a notice only for a proxy running this code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  name: FloorAmmGovV2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd6744fe6c991fc14fb96a199b3b745816f030c07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: source
checks:
- id: name
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 22
  has: contract FloorAmmGovV2 is FloorStorage, Initializable
  says: the verified contract names itself FloorAmmGovV2
  for: [name]
- id: recover
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 236
  has: signer != _s().referralAuthority
  says: a referral authorization must recover to the referral authority stored on chain
  for: [what, evidence-1]
- id: ecdsa
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 235
  has: ECDSA.tryRecover
  says: the referral signature is recovered with plain ECDSA, with no ERC-1271 branch for the signer
  for: [what, justification]
- id: consent
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 242
  has: isValidSignatureNow(who
  says: a user's consent signature is checked against the user's own address with OZ SignatureChecker
  for: [notes]
- id: ctor
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  lines: [26, 28]
  has: _disableInitializers();
  says: the constructor disables initializers, so initialize can never run at this address
  for: [what, evidence-2, justification, notes]
- id: initslot
  storage: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  slot: "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"
  is: "0x000000000000000000000000000000000000000000000000ffffffffffffffff"
  says: the OZ initialized flag holds its maximum, set by the constructor
  for: [what, evidence-2, justification, notes]
- id: initreverts
  call: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  from: "0x00000000000000000000000000000000000a11ce"
  data: "0xf8c8765e00000000000000000000000000000000000000000000000000000000000a11ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: a call to initialize from any account reverts
  for: [what, evidence-2, justification, notes]
- id: authority
  call: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  fn: authority()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the authority is unset at the block
  for: [what, evidence-2, justification, notes]
- id: referral
  call: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  fn: referralAuthority()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the referral authority is unset at the block, so the signed path is closed here
  for: [what, evidence-2, justification, notes]
- id: pending
  call: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  fn: pendingAuthority()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no pending authority is set, so acceptAuthority cannot be called by anyone
  for: [notes]
- id: timelock
  call: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  fn: timelock()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the timelock is unset, so setTimelock needs the authority
  for: [notes]
- id: onlyauth
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorStorage.sol
  line: 93
  has: msg.sender != _s().authority
  says: onlyAuthority rejects every caller but the stored authority, which is unset
  for: [notes]
- id: setref
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 83
  has: function setReferralAuthority(address r) external onlyAuthority
  says: the only setter of the referral authority besides initialize needs the authority
  for: [notes]
- id: accept
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 62
  has: msg.sender != s.pendingAuthority || msg.sender == address(0)
  says: acceptAuthority needs the pending authority, which is unset and cannot be the zero address
  for: [notes]
- id: settimelock
  source: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  file: FloorAmmGovV2.sol
  line: 72
  has: "t == address(0) ? msg.sender != s.authority"
  says: with the timelock unset, setTimelock needs the authority
  for: [notes]
- id: implslot
  storage: "0xd6744fe6c991fc14fb96a199b3b745816f030c07"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for: [notes]
- id: otherproxy
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  says: the one candidate proxy found by search has another implementation, not this address
  for: [notes]
- id: otherimpl
  bytecode: "0x3cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  has: d6744fe6c991fc14fb96a199b3b745816f030c07
  absent: true
  says: the candidate proxy's implementation code holds no copy of this address
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L427
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract recovers a referral signature with plain ECDSA and requires it to equal a stored referral authority. At this address its initializers are disabled and nothing is stored, so that check cannot pass here.

## Evidence

- The [verified code](https://etherscan.io/address/0xd6744fe6c991fc14fb96a199b3b745816f030c07#code) reverts unless the recovered signer equals the stored referral authority.
- The constructor disables initializers, and `authority()` and `referralAuthority()` read the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0xd6744fe6c991fc14fb96a199b3b745816f030c07)).

## Reviewer notes

### Mechanism

`_authorized` recovers the signature with ECDSA.tryRecover (check ecdsa) and compares it with the stored referral authority (check recover). Under EIP-8151 a referral authority that takes real code would stop verifying, so a deployment behind a proxy would need that key to stay a plain key or be replaced first. At this address nothing can set that key: initialize reverts (ctor, initslot, initreverts), setReferralAuthority, acceptAuthority and setTimelock all need an authority or pending authority that is the zero address (setref, accept, settimelock, onlyauth, authority, pending, timelock). The signed path is closed for good here.

### Checks

- The EIP-1967 implementation slot is zero (implslot), so this address is not itself a proxy.
- The implementation is therefore a bare implementation; who runs its code is not established.
- A candidate proxy found by search (0xf10000bd05c2c01793c6d55f027346469683d225) points at a different implementation (otherproxy); its code holds no copy of this address. This rules out that one only.
- No creation transaction could be read: Blockscout answered 500 and Etherscan needs a key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-12: #1996: no deployment initializes this address (constructor disables initializers, flag at maximum, initialize reverts on a fork); the path is closed for good here; no proxy named (the one candidate read points elsewhere), so the entry stays a candidate.

### Questions

- Which proxy, if any, runs this code (a deployment that initializes the authority, timelock, referral authority and holder destination)? It cannot be found by reads. A proxy whose implementation slot holds this address would make this a row for that proxy, and this address not affected.
