---
id: contract-afdd18e1-fixed-signer
format: 2
title: This liquidity automation stops if its fixed attestor takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed attestor takes real code; users keep their positions, so nothing is locked.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xafdd18e13c63172919c13f21612ceb7fad368d06#code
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
action: Keep attestor 0x0b76...816c free of real code while this contract is in use; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: getter
  call: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  fn: "attestor()(address)"
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: "attestor() returns 0x0b76...816c"
  for: [what, evidence-1]
- id: keeper
  call: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  fn: "keeper()(address)"
  is: "0xdae373b222cf7ca4f3701f7961cf6342073228e6"
  says: "keeper() returns 0xdae3...28e6"
  for: [notes]
- id: remit
  selector: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  fn: "remit(address,uint256)"
  says: "the contract has remit(address,uint256), which sends a token to the fee receiver"
  for: [notes]
- id: withdraw-gas
  selector: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  fn: "withdrawGas(uint256)"
  says: "the contract has withdrawGas(uint256)"
  for: [notes]
- id: entry
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "632e8837e0"
  says: "the dispatcher routes the entry point 0x2e8837e0"
  for: [what, notes]
- id: prec
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "7f0000000000000000000000000b7607ad8b52185a09ae888ac17e9563dffd816c6001600160a01b03908116911614"
  says: "the recovered address is compared for equality with the constant 0x0b76...816c"
  for: [what, evidence-1, justification, action, notes]
- id: branch
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "5b50505015612f6e57"
  says: "a false result of the check jumps to 0x2f6e"
  for: [evidence-1, notes]
- id: rev
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "5b60405162461bcd60e51b815260206004820152601360248201527224a72b20a624a22fa0aa2a22a9aa20aa24a7a760691b6044820152606490fd"
  says: "0x2f6e reverts with INVALID_ATTESTATION"
  for: [evidence-1, notes]
- id: modify
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "63dd46508f"
  says: "the code calls modifyLiquidities(bytes,uint256), a Uniswap position manager function"
  for: [what, evidence-2, notes]
- id: no-pull
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
  has: "23b872dd"
  absent: true
  says: "no transferFrom selector: the contract does not take position tokens in"
  for: [evidence-2, justification, whose]
- id: no-receive
  bytecode: "0xafdd18e13c63172919c13f21612ceb7fad368d06"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: the keeper entry point reverts INVALID_ATTESTATION unless the recovered address is the fixed attestor; no code takes position tokens in; the path is live."
  claims: "11d7e08d846874b98956e49c7ea6db68ff63d2acaa59dbf0f64534a6fb5fe947"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only the operator's own keeper 0xdae373b2, a constant, can send the signed call: CALLER must equal it, else NOT_AUTHORIZED (0x10a6 to 0x1111; decompiled in code/6419c66e76d5cd23ae23dfe24dc184ba08ba61b4d247d95f863bc5a07528c153.sol). The operator takes 5% (FEE_BPS 500), so the sender loses by a failure and can make its attestor vouch first. Users keep their positions. Answers the census's question on #6011."
related: []
---

## What happens

An automation contract for Uniswap liquidity positions. Its entry point 0x2e8837e0 acts on a position only when the address ecrecover returns equals the fixed attestor 0x0b76...816c. If that account takes real code, the automation stops until a new deployment.

## Evidence

- The [runtime](https://etherscan.io/address/0xafdd18e13c63172919c13f21612ceb7fad368d06#code) compares the address ecrecover returns with the constant 0x0b76...816c and reverts with INVALID_ATTESTATION when they differ.
- It changes positions through modifyLiquidities and has [no code](https://etherscan.io/address/0xafdd18e13c63172919c13f21612ceb7fad368d06#code) to take position tokens in, so users keep them.

## Reviewer notes

### Mechanism

0x2e8837e0 recovers a signer with ecrecover (0x52ea) over an EIP-712 digest and compares it for equality with the immutable attestor 0x0b76...816c (0x3161-0x318f); a false result jumps to 0x2f6e, which reverts with INVALID_ATTESTATION. With a valid attestation the call goes on to modifyLiquidities on a position manager. The contract has neither a transferFrom call nor onERC721Received, so position tokens stay with their owners. The same key signs for the operator's intake contract 0x9967...3c58. The path was followed by executing the code on a local EVM with ecrecover answering the attestor and then another address.

### Checks

- eth_getCode at block 26,590,000: 21,871 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xafdd18e13c63172919c13f21612ceb7fad368d06: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: the other non-view functions register (0x3ee77fcd) or pause a policy, take or return gas credit (fundGas, 0x2852aebe, withdrawGas), or send a token to the fee receiver (remit); none acts on a position without the attestation.
- Path state: per-position policies can be paused by their owner; no global pause flag guards the entry point.
- Path state at the block: the signer 0x0b76...816c has no code (a key that has never sent a transaction is presumed live), so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; comparison and its revert read in the bytecode, no direct twin, nothing held, rated INFORMATIONAL as a migration notice.
