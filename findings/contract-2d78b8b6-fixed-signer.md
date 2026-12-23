---
id: contract-2d78b8b6-fixed-signer
format: 2
title: A KyberSwap swapper stops swapping if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the swap and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95#code
  copies: 3
  family: 9bfb5c42dc45e6b96c0a56be619b403f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3891
impact: liveness
unfixed: third-party
action: Before signer 0x32b2...1772 moves to real code, deploy a new swapper with another signer; it cannot replace
  this one.
evidence_level: bytecode
checks:
- id: signer
  call: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  fn: signer()(address)
  is: '0x32b264d4ac9a024d78f61027ef121e3921dc1772'
  says: the swapper's signer is 0x32b2...1772
  for:
  - action
  - justification
  - what
- id: cmp
  bytecode: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  has: 73ffffffffffffffffffffffffffffffffffffffff807f00000000000000000000000032b264d4ac9a024d78f61027ef121e3921dc1772169116036114845760ff
  says: at 0xb0f the recovered address is compared with the signer constant 0x32b2...1772; any difference jumps
    to 0x1484
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  has: 5b606460405162461bcd60e51b815260206004820152601160248201527f496e76616c6964207369676e6174757265
  says: 0x1484 is a JUMPDEST followed by the revert 'Invalid signature'
  for:
  - evidence-1
  - what
- id: ecall
  bytecode: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  has: 5282805260015afa15611081
  says: the recovery is an all-gas staticcall to address 1
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector anywhere in the code
  for:
  - what
- id: onlyrouter
  bytecode: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  has: 4f6e6c79206b7962657273776170
  says: swap reverts unless called by the KyberSwap router ('Only kyberswap...')
  for:
  - what
- id: notproxy
  code: '0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95'
  is: contract
  says: the address runs its own code
  for:
  - justification
- id: signercode
  code: '0x32b264d4ac9a024d78f61027ef121e3921dc1772'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: withcode
  replay: '0xde6eb651e63bb92597f44fb7e07fc9eade28a2948f759b4200bd9c2a9c6d11b5'
  run: eip8151_signer_code
  ok: true
  says: the outer transaction to the router still succeeds with code at the signer, using about 68,000 less gas
  for:
  - notes
- id: today
  replay: '0xde6eb651e63bb92597f44fb7e07fc9eade28a2948f759b4200bd9c2a9c6d11b5'
  run: today
  ok: true
  says: baseline gas for the same outer transaction today
  for:
  - notes
- id: txto
  tx: '0xde6eb651e63bb92597f44fb7e07fc9eade28a2948f759b4200bd9c2a9c6d11b5'
  to: '0xf291cccfa2c59cd7c10676f4ea510254c91c5336'
  ok: true
  says: the replayed transaction is sent to the outer router 0xf291...5336, not to the swapper
  for:
  - justification
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2d78b8b6-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swapper: a swap passes only if its signature recovers to the fixed signer 0x32b2...1772
    (else ''Invalid signature''), with no ERC-1271 route and no direct path for the signer, so swaps stop if that
    account takes code: a migration notice. The author''s first not-affected reading rested on a replay where the
    outer transaction survived a reverted inner leg. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s
    objection was applied; a second round agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swappers hold the key's signature and lose the swap; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "1f01359a162fa533d623c33a428438e3576e080f7f13358c06e64b309a0bbb3e"
related: []
---

## What happens

Its swap function recovers a signature with ecrecover and requires it to match the fixed signer 0x32b2...1772, or it reverts. If that account takes real code, every swap reverts until a new deployment; no ERC-1271 or direct path exists. Swappers cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [runtime code](https://etherscan.io/address/0x2d78b8b69de2bac331fc5aabddc1516af5ab6a95#code) recovers with an all-gas staticcall to address 1, compares the result with the constant 0x32b2...1772, and reverts 'Invalid signature' at 0x1484 on a mismatch.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. swap(bytes) (0x627dd56a) takes a reentrancy lock, requires CALLER == KyberSwap router 0x8f10...f996 ('Only kyberswap router can call this function'), and recovers the submitted signature with an all-gas STATICCALL to address 1 (5282805260015afa15611081). The recovered address is compared, at offset 0xb0f, with the PUSH32 constant 0x32b264d4ac9a024d78f61027ef121e3921dc1772 (also returned by signer()); on a mismatch the code jumps to the JUMPDEST at 0x1484 and reverts 'Invalid signature'. No selector for ERC-1271's isValidSignature (0x1626ba7e) appears anywhere in the code, and no branch accepts CALLER == signer instead of the recovered address (the only other CALLER compares are the router, the vault, and whitelisted EOAs for pause/release, none of which perform a swap). The signer is a constant: no setter, not a proxy. A real swap (tx 0xde6eb651...11b5, to the outer router 0xf291...5336) recovers this signer; replayed with real code installed at the signer (eip8151_signer_code), the outer transaction still succeeds, but about 68,000 gas lower than today (1,732,676 vs 1,800,599) — consistent with this swapper's own leg reverting on 'Invalid signature' while the outer router's multi-leg call continues past the failed leg. The outer transaction's status is therefore not evidence that this contract's own check survives code at the signer. Amended text: swappers send the key's signature and lose the swap when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: The replay as a disproof: tx 0xde6eb651...11b5 is sent to 0xf291...5336, not to this swapper; its lower gas use under eip8151_signer_code (about 68,000 less) is consistent with this leg reverting while the outer call proceeds without it, not with the swap succeeding.
- Ruled out: An ERC-1271 route for the signer: no 0x1626ba7e selector anywhere in the code.
- Ruled out: A direct caller path for the signer: swap(bytes) requires CALLER to be the KyberSwap router; the signer's own whitelisted functions (pause, release to the vault) do not swap.
- Ruled out: A way to replace the signer: it is a PUSH32 constant (immutable); the code is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
