---
id: contract-c9882897-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its own-key signature logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc98828972a4ddcb525ca381b4a4583459c1b8d8b'
  code: decompiled
  code_url: code/0xe14744fe8986eb8d9cde42197dd6ccc2a02730c57ffeae749433a85a6ecbeec6.sol
  copies: 200
  family: '0xf34b76ac0431024bafd37df1d4b9706e0a0be8654ccf85e10c1f0b34feae52ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc98828972a4ddcb525ca381b4a4583459c1b8d8b'
  is: delegation
  target: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  says: the account's code is an EIP-7702 delegation to 0x6e6cf5a13ca0408696f680f5eec849db9e979594
  for:
  - action
  - evidence-3
  - justification
  - what
- id: self
  bytecode: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the runtime code compares a value with ADDRESS, the address the code runs at
  for:
  - evidence-1
  - justification
  - what
- id: sig
  selector: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code holds the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: execsel
  selector: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  fn: execute(address,bytes)
  says: the runtime code holds the execute(address,bytes) selector
  for:
  - evidence-2
  - what
- id: execgate
  bytecode: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  has: 7f0000000000000000000000008f3cd6ac2cb7eb8923b020126b25a564d72c1f0773ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610340
  says: the runtime code compares CALLER with the constant 0x8f3cd6ac2cb7eb8923b020126b25a564d72c1f07
  for:
  - evidence-2
  - what
- id: execval
  bytecode: '0x6e6cf5a13ca0408696f680f5eec849db9e979594'
  has: 5b60405181838237600080838334885af1
  says: the runtime code makes a CALL whose value is CALLVALUE
  for:
  - action
  - evidence-2
  - what
- id: orchgate
  bytecode: '0x8f3cd6ac2cb7eb8923b020126b25a564d72c1f07'
  has: 7f000000000000000000000000731ce67f432533c5b2749ad77320cc4fde312cab73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the runtime code compares CALLER with the constant 0x731ce67f432533c5b2749ad77320cc4fde312cab
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc98828972a4ddcb525ca381b4a4583459c1b8d8b'
  is: '6656503925400'
  says: the account's ETH balance
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9882897, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic''s isValidSignature counts only the account''s
    own key; funds-locked as its ETH has no other way out. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "fe3d3e2b3b53a129c9122af277ae3508f83cde61ce918362e07b3a1dd707c678"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: isValidSignature compares recovery with ADDRESS, execute forwards only CALLVALUE so pre-existing ETH cannot leave; the open questions are not claims."
  claims: "c516991911988986dd2b64c903edd57d0df7f07bada70aa11489f0b1aad7181d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "5b2dc3095a2a6df8fd975007d1b2a3526edcd65fa770d459a9a5ba6d8d07d9b1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 200, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "e3eb965e39d01c2d41fcbff87d6838539da0668915750ea6d1ee09a6b2fcac1f"
related: []
---

## What happens

This account delegates by EIP-7702 to unverified logic, so its signed path is open. It accepts signatures only from its own key, which stop counting if it takes the logic as real code. Its ETH would then lock: an orchestrator's execute sends only the ETH its call brings.

## Evidence

- [The logic](https://etherscan.io/address/0x6e6cf5a13ca0408696f680f5eec849db9e979594#code) answers isValidSignature with a match only when the recovered signer is the account itself.
- [execute](https://etherscan.io/address/0x6e6cf5a13ca0408696f680f5eec849db9e979594#code) runs only for 0x8f3cd6ac2cb7eb8923b020126b25a564d72c1f07 and sends only the ETH that comes with the call.
- [The account](https://etherscan.io/address/0xc98828972a4ddcb525ca381b4a4583459c1b8d8b) delegates to this logic and holds about 0.0000067 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x6e6cf5a13ca0408696f680f5eec849db9e979594 (unverified; runtime hash 0xe14744fe... matches the dossier). Its isValidSignature (0x1626ba7e) takes a 65-byte signature, recovers it through the precompile (STATICCALL) and returns the ERC-1271 magic value only when the recovered address is non-zero and equal to ADDRESS (offsets 0x225-0x28c); otherwise 0xffffffff. No stored key and no second signer path exist. execute(address,bytes) (0x1cff79cd) and 0x288470f7 (a loop of transferFrom(address(this), to, id) calls) run only when CALLER is the immutable 0x8f3cd6ac2cb7eb8923b020126b25a564d72c1f07; execute makes one CALL whose value is CALLVALUE, so it never spends the account's own balance; the transferFrom calls carry value 0. The runtime holds three calls in all (the recovery, execute's call, transferFrom). The orchestrator 0x8f3cd6ac2cb7eb8923b020126b25a564d72c1f07 gates its two state-changing functions on CALLER == 0x731ce67f432533c5b2749ad77320cc4fde312cab (itself an account with an EIP-7702 delegation, nonce 1,229 at the block). Under EIP-8151 the delegated account still recovers. If the account took this logic as real code, its own-key signatures recover nothing, EIP-3607 stops its own transactions, and no call in the logic can send its pre-existing ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 200 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path beside the self check: the logic compares the recovered address with ADDRESS only (offsets 0x225-0x28c), and holds no SLOAD-based signer.
- Ruled out: a direct exit for ETH: execute is gated on the orchestrator and its CALL forwards CALLVALUE, not the account's balance; the batch transferFrom calls carry value 0.
- Ruled out: a break with nobody migrating: the recovery STATICCALL forwards all gas (GAS opcode), and while delegated EIP-8151 still recovers the account; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: 702 other addresses delegate to the same logic (the family); this card covers 0xc98828972a4ddcb525ca381b4a4583459c1b8d8b alone.

- Settled: recent use: the dossier records no call to the account in the 90 days to the block (the activity header), and the nonce counts EIP-7702 authorizations too; the card claims nothing about use before the window.
- Ruled out: further holdings: the funds-locked impact stands on the ETH alone; the card claims only the tokens it reads, and an unpriced token or NFT held beside them would not change the impact or the finding's shape.

### History

- 2026-11-19: reported.
- 2026-12-14: reviewed again; checks re-run.
- 2026-12-18: confirmed; both questions settled.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 703 -> 200 (#3670).
