---
id: contract-15697b16-entry-by-own-signature-only
format: 2
title: Payers whose accounts take real code can no longer pay USDC in here
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a payer's account takes real code; the signed payment paths recover the payer with ECDSA.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x15697b16c7400299750fb3f0288e3bfca1a071aa#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  has: "52565b838052039060015afa"
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: no-erc1271
  bytecode: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  has: "1626ba7e"
  absent: true
  says: the code never asks a payer's account for ERC-1271
  for: [what, justification]
- id: real-payment
  tx: "0x96aa430c90225bf60351b1f027183498d77a437fdd7ca1663bacea4077fe4dac"
  to: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  ok: true
  says: a real payment through 0xcc65bc5c took a payer's USDC with its signed transfer authorization
  for: [what, evidence-1]
- id: signer-mismatch
  call: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  data: "0xcc65bc5c000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000004d000000000000000000000000000000000000000000000000000000000000004d0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfd984a55a1050ec82871455a1175abc5d8dfdf7d734df419e97e5714363ede4f2663dc97fae3b47428710bf763c4495f1cb267d2b77d6e99a754a41cd5119ae0"
  from: "0xe64bbed3c262c9bd33ce8d945ccc9a08177dabaf"
  reverts_with: "0x10c74b03"
  says: an authorization naming one payer but signed by another key is refused by the contract itself (SignerMismatch)
  for: [what, justification, evidence-1]
- id: operator-only
  call: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  data: "0xcc65bc5c000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000004d000000000000000000000000000000000000000000000000000000000000004d0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1d478c07f98a56c39796a4d4fceb277b493aab4781dce0e6302a6dcc88dd03f639fdd6dbd9e0a5dd7bcd1c7735e7c8fc1802cde097ece2285470a73803d29adb"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x7c214f04"
  says: the payment function is refused to anyone but an operator (NotOperator)
  for: [what, evidence-2]
- id: operator
  call: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  fn: operators(address)(bool)
  args: ["0xe64bbed3c262c9bd33ce8d945ccc9a08177dabaf"]
  is: "true"
  says: the deployer is an operator
  for: [evidence-2]
- id: manager
  call: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  fn: manager()(address)
  is: "0xE64bbEd3C262C9BD33CE8d945CCC9A08177dABAf"
  says: the deployer is also the manager
  for: [notes]
- id: only-7702
  call: "0x15697b16c7400299750fb3f0288e3bfca1a071aa"
  data: "0x2530fff6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0xe64bbed3c262c9bd33ce8d945ccc9a08177dabaf"
  reverts_with: "not-7702"
  says: the one payment path without a signature takes only payers whose accounts hold an EIP-7702 delegation
  for: [evidence-2, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a260a0 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: every payment path reaches ecrecover, none reads ERC-1271, nothing a payer holds is locked; questions narrowed to the two unnamed selectors and the team-side action; stays a candidate."
  claims: "b04a8c25e18d2f78b2c8a8ab1b6fc173df544e55513612c36e45f0e1eca04add"
related: []
---

## What happens

This unverified USDC collector lets its operator take a payer's USDC with the payer's signed transfer authorization or
permit, after recovering the payer with ECDSA itself. A payer whose account takes real code can no longer pay here:
the only path without a signature takes EIP-7702 accounts alone.

## Evidence

- [A real payment](https://etherscan.io/tx/0x96aa430c90225bf60351b1f027183498d77a437fdd7ca1663bacea4077fe4dac) passed
  the collector's own ECDSA check of the payer; an authorization signed by another key is refused.
- [The collector](https://etherscan.io/address/0x15697b16c7400299750fb3f0288e3bfca1a071aa#code) takes payments only
  from its operator, and its unsigned path refuses payers without an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The code is unverified; names come from the public signature database. Selector `0xcc65bc5c` (operator-only) rebuilds
USDC's TransferWithAuthorization digest under USDC's own domain, recovers it with the ecrecover precompile, requires
the payer named in the call (`SignerMismatch`), then calls USDC's transferWithAuthorization. Selector `0x53128d47`
does the same with USDC's Permit digest. Selector `0x2530fff6` takes no signature but refuses a payer that is not an
EIP-7702 delegation (`not-7702`). The code holds no ERC-1271 selector, so under EIP-8151 a payer with real code has no
way to pay here, although USDC itself would ask such a payer through ERC-1271. Nothing a payer holds is locked: its
USDC stays in its account.

### Checks

- Header facts at block 26,590,000; row 1607 of the post-snapshot rows (#465, task #604).
- Every transaction so far comes from the deployer, which is manager, guardian and the one operator seen; in the cited
  payment it is also the payer.
- The SignerMismatch probe is signed by a public test key for the payer `0xbeef`; the digests were read from calls
  traced on a local fork at the block. In a control-flow reading of the dispatcher, `0xcc65bc5c`, `0x53128d47`,
  `0x28f1f908` and `0xb0771958` reach the ecrecover precompile.

### Questions

- What does `0x28f1f908` take (a third signed payment, perhaps through Permit2)? The control-flow read puts it and
  `0xb0771958` on paths to the ecrecover precompile like `0xcc65bc5c` and `0x53128d47`; what those two paths verify
  is not named.
- No `action`: a payer with real code has no path here (the unsigned one takes only EIP-7702 delegations, which
  ecrecover still recovers); what the team could change, if anything, is unknown.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: checked by a second reader (parithosh:01a25fd0-9680, Zhipu GLM): questions narrowed to what the
  control-flow read leaves open; stays a `candidate`.
