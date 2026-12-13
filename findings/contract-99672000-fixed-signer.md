---
id: contract-99672000-fixed-signer
format: 2
title: This intake contract stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; it holds nothing, and its USDC goes to a fixed intake address.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0x0b76...816c free of real code while this contract is needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: getter
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: "signer()(address)"
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: "signer() returns 0x0b76...816c"
  for: [what, evidence-1]
- id: intake
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: "intake()(address)"
  is: "0x28dd5db7ce6e7e0373102d977905f2e207647910"
  says: "intake() returns 0x28dd...7910"
  for: [evidence-2, whose, notes]
- id: stable
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: "stable()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "stable() returns USDC"
  for: [evidence-2, notes]
- id: controller
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: "controller()(address)"
  is: "0xeba1c8b5f96e5fd553a4940d64e6a4596d8a7922"
  says: "controller() returns 0xeba1...7922"
  for: [notes]
- id: entry
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "6372c28cb4"
  says: "the dispatcher routes the entry point 0x72c28cb4"
  for: [what, notes]
- id: prec
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "7f0000000000000000000000000b7607ad8b52185a09ae888ac17e9563dffd816c6001600160a01b03908116911614"
  says: "the recovered address is compared for equality with the constant 0x0b76...816c"
  for: [what, evidence-1, justification, action, notes]
- id: branch
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "5b505015611cef57"
  says: "a false result of the check jumps to 0x1cef"
  for: [evidence-1, notes]
- id: rev
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "5b60405162461bcd60e51b8152602060048201526011602482015270494e56414c49445f5349474e415455524560781b6044820152606490fd"
  says: "0x1cef reverts with INVALID_SIGNATURE"
  for: [evidence-1, notes]
- id: paused-call
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "635c975abb"
  says: "the code asks a contract for paused()"
  for: [notes]
- id: ctl-gate
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  has: "7f000000000000000000000000eba1c8b5f96e5fd553a4940d64e6a4596d8a79221633"
  says: "a function compares CALLER with the controller constant"
  for: [notes]
- id: same-key
  call: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  fn: "attestor()(address)"
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: "a remittance contract names the same key as its attestor"
  for: [notes]
- id: signer-code
  code: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  is: empty
  says: "the signer has no code at the block, so its ECDSA key signs"
  for: [action, notes]
- id: signer-nonce
  nonce: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  is: 0
  says: "the signer has sent 0 transactions"
  for: [notes]
- id: ctl-paused
  call: "0xeba1c8b5f96e5fd553a4940d64e6a4596d8a7922"
  fn: "paused()(bool)"
  is: false
  says: "the controller answers paused() false"
  for: [notes]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: 0x72c28cb4 reverts INVALID_SIGNATURE unless the recovered address is the fixed signer; the other functions are callbacks or controller-only; the path is live."
  claims: "0ffeb3738a826d31138568ee33dcd00485aff4d430cb65ba1fa75814d8f15f25"
related: []
---

## What happens

An intake contract for a pool manager. Its entry point 0x72c28cb4 runs only when the address ecrecover returns equals the fixed signer 0x0b76...816c, then sends USDC to the fixed intake 0x28dd...7910. If the signer takes real code, it stops until a new deployment.

## Evidence

- The [runtime](https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code) compares the address ecrecover returns with the constant 0x0b76...816c and reverts with INVALID_SIGNATURE when they differ.
- With a valid signature it [sends USDC](https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code) to the intake 0x28dd...7910 and calls it.

## Reviewer notes

### Mechanism

0x72c28cb4 (six uint256, a tuple array and bytes) hashes the array and requires the hash to equal an argument and an EIP-712 signature by the constant signer 0x0b76...816c: the address from ecrecover (0x40e8) is compared with it (0x1d79-0x1da7), and a false result reaches 0xddf, which jumps to 0x1cef and reverts with INVALID_SIGNATURE. It does not check the caller. With a valid signature it calls the intake 0x28dd...7910, transfers USDC to it and calls it again. The code also asks a contract for paused(), which the controller 0xeba1...7922 answers. The signer is an immutable. The same key is the attestor of remittance contracts such as 0xafdd...8d06. The path was followed by executing the code on a local EVM with ecrecover answering the signer and then another address.

### Checks

- eth_getCode at block 26,590,000: 16,752 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46
- Sourcify/Blockscout for 0x99672000731e3c863779baad4cac1b76f2be3c58: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: the other non-view functions are callbacks (unlockCallback, uniswapV3SwapCallback) and 0x26a9a6c0, whose code compares CALLER with the controller; none sends the intake its USDC without the signature.
- Path state at the block: the signer 0x0b76...816c has no code (a key that has never sent a transaction is presumed live), so the signed path is live. The controller answers paused() false.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; comparison and its revert read in the bytecode, no direct twin, rated INFORMATIONAL as a migration notice.
