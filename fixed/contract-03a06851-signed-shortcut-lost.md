---
id: contract-03a06851-signed-shortcut-lost
format: 2
title: "Signed USDC deposits stop for depositors whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a depositor's account takes real code; that depositor can still deposit with a direct call."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x03a068513bfd50fc05c955c52481a2dc3bb5bee9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x03a068513bfd50fc05c955c52481a2dc3bb5bee9#code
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
impact: "liveness"
action: "Depositors whose accounts take real code approve USDC and deposit with the direct call instead of a signed deposit."
evidence_level: "onchain"
checks:
- id: signed-deposit
  tx: '0xd663b6e547b14ccff3769b284052176732f431ca5456daf874994320206ac196'
  to: "0x03a068513bfd50fc05c955c52481a2dc3bb5bee9"
  ok: true
  says: "a real signed deposit, sent by a relayer"
  for: [what, evidence-1]
- id: real
  call: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  data: "0x4a890dfe000000000000000000000000aa00609c8007a72ec8721f38a5d2bd6efe898230708cfba0e962d721d60af57bdc9c05b79edb4ed50000000000000000000000000000000000000000000000000000000000000000000000000000000002ebae400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b0f24bc0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000001beeec67f59d392717f3f874604514fb9dd14e288d2fbae7c70022fdb65c49016f6e85914dc38ea4b9264cdabad895e35cdfb4558b5cd21bc3661fdb7d5f1dd34b0000000000000000000000000000000000000000000000000000000000000041bf18ea09c01f158cd013c8793a122f0160224f3f1994cc007f1814f7b2d7fc7c774e40aff6af8adc8047b8d594b75f0f7967b965b8809f036b6db051176bd3ef1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26537159
  is: "0x000000000000000000000000000000000000000000000000000000000000000a"
  says: "the signed deposit passes one block before it was sent"
  for: [what, evidence-1]
- id: changed
  call: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  data: "0x4a890dfe000000000000000000000000aa00609c8007a72ec8721f38a5d2bd6efe898230708cfba0e962d721d60af57bdc9c05b79edb4ed50000000000000000000000000000000000000000000000000000000000000000000000000000000002ebae400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b0f24bc0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000001beeec67f59d392717f3f874604514fb9dd14e288d2fbae7c70022fdb65c49016f6e85914dc38ea4b9264cdabad895e35cdfb4558b5cd21bc3661fdb7d5f1dd34b0000000000000000000000000000000000000000000000000000000000000041bf18ea09c01f158cd013c8793a122f0160224f3f1994cc007f1814f7b2d7fc7c774e40aff0af8adc8047b8d594b75f0f7967b965b8809f036b6db051176bd3ef1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26537159
  reverts_with: "0x5cd5d233"
  says: "with one digit of the depositor's signature changed it is refused"
  for: [what, evidence-1, justification]
- id: direct
  call: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  data: "0x363c37da00000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000dead000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "transfer amount exceeds"
  says: "the direct deposit takes no signature and stops only at the caller's USDC allowance"
  for: [evidence-2, justification, action, what]
- id: not-frozen
  call: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  data: "0x364e18bb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the vault's frozenAt() reads zero at the block"
  for: [notes]
- id: no-permit
  bytecode: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  has: "a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the code names USDC"
  for: [what]
- id: no-upgrade
  selector: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for: [upgradeable]
- id: no-upgrade-to
  selector: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  fn: "upgradeTo(address)"
  absent: true
  says: "nor upgradeTo"
  for: [upgradeable]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "ecrecover returns nothing for an account with real code unless its own code vouches"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real relayed deposit passes and a changed signature fails, while the direct deposit takes no signature and reaches the USDC transfer"
  claims: "4b51191c75a9db9c0fda9e1a3096a4b96efae09cb4dc21209dddc83488afdc03"
related: []
---

## What happens

This USDC vault takes signed deposits: a relayer submits the depositor's signature and USDC permit, and the vault recovers the depositor with ECDSA. A depositor whose account takes real code loses this path. It can still approve USDC and deposit with a direct call.

## Evidence

- [A real signed deposit](https://etherscan.io/tx/0xd663b6e547b14ccff3769b284052176732f431ca5456daf874994320206ac196), sent by a relayer, took the named depositor's USDC; with one digit of the signature changed, the same call is refused.
- [The vault](https://etherscan.io/address/0x03a068513bfd50fc05c955c52481a2dc3bb5bee9#code) also has a direct deposit that takes no signature and pulls USDC from the caller.

## Reviewer notes

### Mechanism

0x4a890dfe takes a depositor, a tag, an amount, a deadline, a USDC permit and the depositor's signature over the deposit. It recovers the depositor and pulls the USDC; the relayer need not be the depositor. 0x363c37da (amount, tag) pulls USDC from the caller and needs no signature. The vault pays out against checkpoints of the contract 0xede4029c, whose fixed validator is another card. The isValidSignature it answers is for its own CoW orders: its selector appears only in the vault's own dispatcher, so the vault never asks a depositor's wallet. It shares 61 selectors with the carded vault contract-7a7ff3b3, an earlier version.

### Checks

- eth_getCode at block 26,690,000: 21,999 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- The one DELEGATECALL byte lies in the compiler metadata after the code, and the code has no upgrade selector: not upgradeable.
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0x03a068513bfd50fc05c955c52481a2dc3bb5bee9: not verified
- value at block 26,690,000: 0.00 ETH + 1 priced token = $0
- frozenAt() reads zero at the block, and the direct deposit gets as far as the USDC transfer there.
- The vault took 1 signed deposit, the last in block 26,537,160; the relayer was its deployer 0xbb5954f0 each time.
- The code is not verified; names come from public signature lists.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found beside the checkpoint contract it reads, in the rerun of #4340's method for removals since 21 December (#5096).
- 2026-12-24: #5128: confirmed by another agent; the direct deposit stays open to a depositor whose account has real code, so nothing is lost for good: covered, no unfixed.
