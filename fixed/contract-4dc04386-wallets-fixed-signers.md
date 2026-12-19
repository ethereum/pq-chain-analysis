---
id: contract-4dc04386-wallets-fixed-signers
format: 2
title: Wallet with three fixed owners locks its ETH once two move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  code: decompiled
  code_url: code/0xb2bf69c3c39a8d7fd33a47e7f41ead698fb139771812c3ec54e1825b71e95c06.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner takes real code, have two owners sign a transfer of the ETH to an account that accepts
  a 2,300-gas transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 60806040526004361061003f5760003560e01c8063025e7c271461004157806342cde4e814610087578063affed0e0146100ae578063f12d394f146100c3575b
  says: 'the dispatcher lists four functions: owners, threshold, nonce, execute'
  for:
  - what
- id: ecrec
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 602081039080840390855afa15801561
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 6001600160a01b03811660009081526002602052604090205460ff16155b15
  says: each recovered address must be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: xfer2300
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 87156108fc02918891818181858888f1
  says: 'the payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer'
  for:
  - action
- id: thr
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: nonce()(uint256)
  is: 0
  says: no payout has run from this wallet
  for:
  - what
- id: olen
  storage: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner array holds three owners
  for:
  - justification
  - what
- id: o0
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  says: owner 0
  for:
  - action
  - what
- id: o1
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x0ae5c01e5ef595906416038089471066667fde2b'
  says: owner 1
  for:
  - action
  - what
- id: o2
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0x4e94ea3e321a1191bcb3da144bfed9469a1fb852'
  says: owner 2
  for:
  - action
  - what
- id: o3
  call: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  fn: owners(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - what
- id: f0
  storage: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  slot: '0xb8c60a307758367573cd55f8006580fb8db35107275b476571c3e4595bad1a26'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0 is flagged in isOwner
  for:
  - justification
  - what
- id: f1
  storage: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  slot: '0x8ab8b1fdca78692080017768e38361e8beba57e9ba1272108dbb163f6bbb178f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 1 is flagged in isOwner
  for:
  - justification
  - what
- id: f2
  storage: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  slot: '0x2286d9862933e535cff4b81123a141e0394c951bea9153dd8e7c0df3b2ddeecf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 2 is flagged in isOwner
  for:
  - justification
  - what
- id: c0
  code: '0xe70df3d93410c662014bda80706f48fe714b76b4'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x0ae5c01e5ef595906416038089471066667fde2b'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x4e94ea3e321a1191bcb3da144bfed9469a1fb852'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  is: '20000000000000000'
  says: the wallet holds 0.02 ETH
  for:
  - what
- id: no1271a
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4dc04386, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig-style wallet (0.02 ETH, never paid out): its deployment set exactly
    three owners, threshold 2; no setter, no caller path; the only exit is a 2,300-gas transfer. Locks once two
    owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection (traced the runtime).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s account first in the same transaction, whose code vouches for that signature; the 2,300-gas transfer pays the destination the owners name in what they sign, so they can name an account that accepts the stipend, and nothing else locks'
related: []
---

## What happens

This wallet pays out on two ECDSA signatures from its three fixed owners; anyone may send the call. It has never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.02 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6#code) recovers each signature with ecrecover and requires a stored owner, two in all.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-like code, read from the disassembly and decompiler. Four functions: owners(uint256), threshold(), nonce(), execute (0xf12d394f). execute has no caller check; it requires the v, r, s arrays to have threshold (slot 1, value 2) entries, recovers each with the precompile (all remaining gas) and requires each address to exceed the previous one and be flagged in isOwner (slot 2). It then increments the nonce (slot 0) and pays with a 2,300-gas transfer. The owner array (slot 3) holds three owners, all flagged and all accounts without code. No function writes owners or threshold. With threshold 2, the wallet keeps working while two owners have no real code; once two of the three take real code, no pair can sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: execute has no caller check at all, and a call never replaces a signature.
- Ruled out: a way to replace owners or threshold, or upgrade: the dispatcher lists four functions, none a setter; not a proxy.
- Ruled out: owners already with code: all three owners are accounts without code at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
