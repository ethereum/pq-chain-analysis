---
id: contract-d49b8175-fixed-signer
format: 2
title: "Position owners can't reinvest here if the fixed attestor takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "A user's reinvest needs the operator's fixed attestor; users keep their positions, so nothing is locked."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd49b81757285cebcff901fc772e55299ddb23097"
  name:
  project:
  label:
  code: decompiled
  code_url: code/4474c3c341a5c7a4f95a57629247727073625a43e58766229524add9fe378879.sol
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
unfixed: third-party
action: Keep attestor 0x0b76...816c free of real code while this contract is in use; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: getter
  call: "0xd49b81757285cebcff901fc772e55299ddb23097"
  fn: "attestor()(address)"
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: "attestor() returns 0x0b76...816c"
  for: [what, evidence-1]
- id: entry
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "6396355ad6"
  says: "the dispatcher routes the entry point 0x96355ad6"
  for: [what, notes]
- id: prec
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "7f0000000000000000000000000b7607ad8b52185a09ae888ac17e9563dffd816c6001600160a01b03908116911614"
  says: "the recovered address is compared for equality with the constant 0x0b76...816c"
  for: [what, evidence-1, justification, action, notes]
- id: branch
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "5b5050905015611e1f57"
  says: "a false result of the check jumps to 0x1e1f"
  for: [evidence-1, notes]
- id: rev
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "5b60405162461bcd60e51b815260206004820152600b60248201526a494e56414c49445f46454560a81b6044820152606490fd"
  says: "0x1e1f reverts with INVALID_FEE"
  for: [evidence-1, notes]
- id: modify
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "63dd46508f"
  says: "the code calls modifyLiquidities(bytes,uint256), a Uniswap position manager function"
  for: [what, evidence-2, notes]
- id: no-pull
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "23b872dd"
  absent: true
  says: "no transferFrom selector: the contract does not take position tokens in"
  for: [evidence-2, justification, whose]
- id: no-receive
  bytecode: "0xd49b81757285cebcff901fc772e55299ddb23097"
  has: "150b7a02"
  absent: true
  says: "no onERC721Received: it cannot receive a safely transferred position token"
  for: [evidence-2, justification, whose]
- id: same-key
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: "signer()(address)"
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: "the operator's intake contract names the same key as its signer"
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
- id: owner-sends
  call: "0xd49b81757285cebcff901fc772e55299ddb23097"
  data: "0x96355ad6000000000000000000000000ef22d4235aa03bffa3f52f27edb09d62bb204a25000000000000000000000000c36442b4a4522e871399cd717abdd847ab11fe8800000000000000000000000000000000000000000000000000000000000dbba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xef22d4235aa03bffa3f52f27edb09d62bb204a25"
  reverts_with: "INVALID_REVIEW"
  says: "the owner of Uniswap position 900,000 passes the caller check and stops at the next one, the empty review"
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: others-refused
  call: "0xd49b81757285cebcff901fc772e55299ddb23097"
  data: "0x96355ad6000000000000000000000000ef22d4235aa03bffa3f52f27edb09d62bb204a25000000000000000000000000c36442b4a4522e871399cd717abdd847ab11fe8800000000000000000000000000000000000000000000000000000000000dbba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "NOT_OWNER"
  says: "any other sender is refused with NOT_OWNER"
  for:
  - what
  - evidence-1
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: its only non-view function reverts INVALID_FEE unless the recovered address is the fixed attestor; no code takes position tokens in; the path is live."
  claims: "c0a5242bbf776d2b13410e1bfd47d8f117541eba0fe5134dc94f72d39ee18d8d"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Attestor constant compared with ecrecover, no setter or proxy; only the position's owner may call (NOT_OWNER checked), so the user loses the reinvest; users keep positions; attestor has no code."
  claims: "52a3ee230b5540c9e472fd64625a94606acd980d5ed7652a1fbcbee70efcf428"
related: []
---

## What happens

An automation contract for Uniswap liquidity positions. Only a position's owner can call it, to reinvest fees, and only with a signature by the operator's fixed attestor 0x0b76...816c. If that account takes real code, owners are refused here and can't make it sign.

## Evidence

- Its one function refuses anyone but the position's [owner](code/4474c3c341a5c7a4f95a57629247727073625a43e58766229524add9fe378879.sol), then compares the address ecrecover returns with the constant 0x0b76...816c.
- It changes positions through modifyLiquidities and has [no code](https://etherscan.io/address/0xd49b81757285cebcff901fc772e55299ddb23097#code) to take position tokens in, so users keep them.

## Reviewer notes

### Mechanism

Who sends: the caller must be ownerOf the position (0x0352 to 0x0380, NOT_OWNER), so it is the user, who loses the reinvest and can't make the attestor vouch: unfixed third-party. A user can still collect and add liquidity at the position manager directly. 0x96355ad6 recovers a signer with ecrecover (0x39ee) over an EIP-712 digest and compares it for equality with the immutable attestor 0x0b76...816c (0x1f54-0x1f82); a false result jumps to 0x1e1f, which reverts with INVALID_FEE. With a valid attestation the call goes on to modifyLiquidities on a position manager. The contract has neither a transferFrom call nor onERC721Received, so position tokens stay with their owners. The same key signs for the operator's intake contract 0x9967...3c58. The path was followed by executing the code on a local EVM with ecrecover answering the attestor and then another address.

### Checks

- eth_getCode at block 26,590,000: 15,443 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xd49b81757285cebcff901fc772e55299ddb23097: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: 0x96355ad6 is the only non-view function.
- Path state: no pause flag or stored switch guards the entry point.
- Path state at the block: the signer 0x0b76...816c has no code (a key that has never sent a transaction is presumed live), so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; comparison and its revert read in the bytecode, no direct twin, nothing held, rated INFORMATIONAL as a migration notice.
- 2026-12-28: #6011: decompiled; the position's owner sends the call, so the amended text does not cover it. Moved from fixed/ to triage/.
