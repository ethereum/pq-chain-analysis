---
id: contract-54a9eae5-fixed-signer
format: 2
title: This intent solver's signatures stop counting if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops, and only if the owner's account takes real code; the owner still acts by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  name:
  project:
  label:
  code: decompiled
  code_url: code/d4f893e412c2ac8a271997910b73b56ab0ace9348b91c49d504e1970a7e8feea.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x08a767e9f353461d98447dc06471836f72fbd155"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the owner's direct calls to finalise orders and sweep funds, not owner-signed messages, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner-constant
  bytecode: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  has: 7f00000000000000000000000008a767e9f353461d98447dc06471836f72fbd155
  says: the owner 0x08a767e9 is written into the runtime code, the comparison target of the recovery
  for: [what, evidence-1]
- id: owner-getter
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  fn: owner()(address)
  is: "0x08a767e9f353461d98447dc06471836f72fbd155"
  says: owner() returns the same constant key
  for: [evidence-1]
- id: signed-other-key
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0x1626ba7e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  is: "0xffffffff00000000000000000000000000000000000000000000000000000000"
  says: a 65-byte signature by another key returns the ERC-1271 invalid value, not the magic
  for: [what, evidence-1]
- id: escrow-getter
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  fn: escrow()(address)
  is: "0x00fc00edbe7c003b006f870068c548940000223e"
  says: the contract names the escrow 0x00fc00ed, whose orders it fills and finalises
  for: [what, notes]
- id: escrow-signed-finalise
  bytecode: "0x00fc00edbe7c003b006f870068c548940000223e"
  has: 6373ce1aaa
  says: the escrow carries finaliseWithSignature, the signed way to finalise for a solver
  for: [notes]
- id: finalise-call
  bytecode: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  has: 7fbab36441
  says: the contract builds a call to the escrow's direct finalise, in its owner-only function
  for: [what, evidence-2]
- id: fill-call
  bytecode: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  has: 7f7e7fc653
  says: the contract builds calls to fillOrderOutputs, the output settler's fill
  for: [what]
- id: direct-other
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0xe146ad8d0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: the finalising function refuses any caller but the owner (NotOwner)
  for: [evidence-2]
- id: direct-owner
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0xe146ad8d0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x08a767e9f353461d98447dc06471836f72fbd155"
  reverts_with: "0xa3c0e0d1"
  says: the owner passes that guard with no signature and stops only at the empty order
  for: [what, evidence-2, action]
- id: sweep-other
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0x62c06767000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: sweep refuses any caller but the owner
  for: [evidence-2, whose]
- id: sweep-owner
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0x62c06767000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x08a767e9f353461d98447dc06471836f72fbd155"
  is: "0x"
  says: the owner sweeps tokens by a direct call, with no signature
  for: [what, evidence-2, action, whose]
- id: owner-account
  code: "0x08a767e9f353461d98447dc06471836f72fbd155"
  is: empty
  says: the owner account has no code today
  for: [justification]
- id: owner-nonce
  nonce: "0x08a767e9f353461d98447dc06471836f72fbd155"
  is: 67
  says: the owner key has sent 67 transactions, so it is live
  for: [justification, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what, justification]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only the constant owner; owner-only 0xe146ad8d calls the escrow's direct finalise and sweep passes for the owner, so the signed path has a direct twin"
  claims: "8d864cdf22c73b1e6622a0682d0ef333949f9d4da606ec18343ee04b17caa93b"
related: []
---



## What happens

This unverified solver contract fills and finalises orders of an intent escrow. Its signature check answers only
for one owner key written into its code. If the owner's account takes real code, what it signs for the contract
stops counting; the owner still finalises and sweeps by direct calls.

## Evidence

- [The decompiled code](code/d4f893e412c2ac8a271997910b73b56ab0ace9348b91c49d504e1970a7e8feea.sol) recovers an
  ECDSA signer in isValidSignature and compares it with the owner constant; nothing writes it.
- [The contract](https://etherscan.io/address/0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923#code) is unverified; its
  owner-only functions finalise orders at the escrow and sweep tokens with no signature.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) requiring a 65-byte
signature, recovering with the ecrecover precompile and requiring the owner 0x08a767e9 (a PUSH32 constant, also
returned by owner()), otherwise 0xffffffff. The code has no SSTORE and no DELEGATECALL: nothing replaces the key.
The contract names its escrow 0x00fc00ed (escrow()), which carries finaliseWithSignature (0x73ce1aaa), the signed
way for a solver to finalise, and calls ERC-1271. The owner-only function 0xe146ad8d (dispatch to 0x00db) computes
the order id at the escrow, calls the escrow's direct finalise (0xbab36441 pushed at 0x038a, CALL at 0x040a), and
reverts NotOwner (0x30cd7471) for any other caller; orderFinalised (0x73e57c27) is the escrow's callback. sweep
and setAllowance are owner-only token moves. So the act the owner's signature authorises stays open by direct call.

### Checks

- Header facts at block 26,590,000; row 227 of the post-snapshot rows (#465, task #534), family `0xd4f893e4`.
- The owner 0x08a767e9 has no code and nonce 67 at the block; the break needs its account to take real code.
- Disassembly read at the block for SSTORE, DELEGATECALL, CREATE and SELFDESTRUCT: none. Not a proxy; used alone.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's "whose key" question answered from the
  decompile: the constant owner 0x08a767e9.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): pattern PQ-17 to PQ-19 (owner-only finalise and
  sweep are a direct twin, patterns.md step 3), title (not the escrow; it names one), action, justification,
  whose operator, Evidence without working notes, and checks for the direct paths and the owner's nonce.
