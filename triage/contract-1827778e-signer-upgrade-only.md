---
id: contract-1827778e-signer-upgrade-only
format: 2
title: A vault can't pay depositors once two of three signers' accounts have real code
status: candidate
severity: HIGH
justification: "Depositors can't make a signer vouch; only an upgrade by the vault's live governance would free their funds."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x1827778e92058823d1c577075907406959e38bf5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1827778e92058823d1c577075907406959e38bf5#code
  proxy_of: "0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys, or upgrade, before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers
  call: "0x1827778e92058823d1c577075907406959e38bf5"
  fn: signerList()(address[])
  is: ["0x763c0f7a67fba80b17483cf5468ebc5b3aa7e391", "0xc2d503dff50813008f9e57c24c50c31c14da3390", "0xd29a946f763de32d3af374112df87b549194809a"]
  says: "the vault's three signers"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0x1827778e92058823d1c577075907406959e38bf5"
  fn: threshold()(uint256)
  is: 2
  says: "two of them must sign"
  for: [what, evidence-1, justification, notes]
- id: pay-1
  bytecode: "0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62"
  has: "63aa1f8530"
  says: "the function that pays out on signatures is in the code"
  for: [what, evidence-2, notes]
- id: pay-2
  bytecode: "0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62"
  has: "6307a1d61d"
  says: "and so is the one that runs a call on signatures"
  for: [notes]
- id: deposit
  selector: "0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62"
  fn: "deposit(bytes32,address,uint256)"
  says: "users pay in with deposit"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for: [what, evidence-2, notes]
- id: governance
  call: "0x1827778e92058823d1c577075907406959e38bf5"
  fn: governance()(address)
  is: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  says: "the vault's governance"
  for: [evidence-3, notes]
- id: upgrade
  call: "0x1827778e92058823d1c577075907406959e38bf5"
  data: "0x4f1ef286000000000000000000000000b9b44c889cbaf094e8d7ab2002b9202fd1960e6200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  is: "0x"
  says: "governance can upgrade the vault by a direct call"
  for: [justification, evidence-3, action, notes]
- id: upgrade-other
  call: "0x1827778e92058823d1c577075907406959e38bf5"
  data: "0x4f1ef286000000000000000000000000b9b44c889cbaf094e8d7ab2002b9202fd1960e6200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [evidence-3, notes]
- id: gov-safe
  call: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  fn: getThreshold()(uint256)
  is: 1
  says: "governance is a Safe that can act"
  for: [justification, notes]
- id: signer-1
  code: "0x763c0f7a67fba80b17483cf5468ebc5b3aa7e391"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-2
  code: "0xc2d503dff50813008f9e57c24c50c31c14da3390"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-3
  code: "0xd29a946f763de32d3af374112df87b549194809a"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault holds what users deposit and pays out only on the signatures of two of its three signers, checked with ecrecover only. Once two signers' accounts take real code, payouts stop: users can't make a signer vouch, and only an upgrade by the vault's governance would free the funds.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0x1827778e92058823d1c577075907406959e38bf5#readProxyContract) and needs two of them.
- [Its code](https://etherscan.io/address/0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62#code) recovers each signature with ecrecover and pays only a listed signer's order; it never asks an account with code.
- [Governance](https://etherscan.io/address/0x8191d4791696596fad0b59a666d94f0f7b2ddfa1) can upgrade the vault, but has no call that replaces a signer or pays a depositor.

## Reviewer notes

### Mechanism

A proxy (EIP-1967) of 0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62, unverified, read from the bytecode. deposit(bytes32,address,uint256) takes a listed token. Six functions check signatures (0xaa1f8530 and 0x07a1d61d pay or call out; 0xf8b027cc, 0xe6bf0bf9, 0xcab80044 and 0x8ae9b676 change settings, the signers among them), and each looks every recovered address up in the stored set. Governance calls setPaused, setGuardian, setLimits, disallow, transferGovernance and upgradeToAndCall directly. sweep, open to anyone, moves only what exceeds the recorded deposits. So with the quorum gone the signers are replaced by an upgrade alone. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- eth_getCode at block 26,720,000: 130 bytes
- EIP-1967 implementation slot at block 26,720,000: 0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,720,000: no answer
- Sourcify for 0x1827778e92058823d1c577075907406959e38bf5: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover, what the recovered address is compared with, and which functions write state without a signature.
- HIGH, not CRITICAL: the governance is live and its upgrade call passes at the block.
- 0x0c654db9 sets the first signers and has already run, from the creation transaction; which of the four settings functions changes them later is not established.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.

### Questions

- Is the implementation 0xb9b44c889cbaf094e8d7ab2002b9202fd1960e62 upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- 2026-12-27: filed for #5740 from skylenet's lead on that task (it named the implementation 0xb9b44c88).
