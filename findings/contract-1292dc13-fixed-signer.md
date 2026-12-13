---
id: contract-1292dc13-fixed-signer
format: 2
title: This bundle executor stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; it holds nothing, and its profit goes to a fixed wallet.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0x2154...876d free of real code while this executor is needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: getter
  call: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  data: "0x123719be"
  is: "0x00000000000000000000000021540d97155eeabec3ec5098bc1596a74894876d"
  says: "the 0x123719be getter returns the signer 0x2154...876d"
  for: [what, evidence-1]
- id: entry
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "637e6f4c9e"
  says: "the dispatcher routes the entry point 0x7e6f4c9e"
  for: [what, notes]
- id: entry2
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "63e7d6ec85"
  says: "and the entry point 0xe7d6ec85"
  for: [what, notes]
- id: prec
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: compare
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "fa156107ed575f516001600160a01b037f00000000000000000000000021540d97155eeabec3ec5098bc1596a74894876d811691160361018c57"
  says: "right after ecrecover the returned address is compared with 0x2154...876d and a difference jumps to 0x18c"
  for: [what, evidence-1, justification, action, notes]
- id: rev
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "5b630495040f60e11b5f5260045ffd"
  says: "the block at 0x18c reverts with the custom error 0x092a081e"
  for: [evidence-1, notes]
- id: profit
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "73ed105ac389d53df4afdaf14e9e2c10c644e8b9455af1"
  says: "it sends ETH to the profit wallet 0xed10...b945, a constant"
  for: [evidence-2, whose, notes]
- id: profit-getter
  call: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  fn: "profitWallet()(address)"
  is: "0xed105ac389d53df4afdaf14e9e2c10c644e8b945"
  says: "profitWallet() returns 0xed10...b945"
  for: [evidence-2, whose]
- id: signer-code
  code: "0x21540d97155eeabec3ec5098bc1596a74894876d"
  is: empty
  says: "the signer has no code at the block, so its ECDSA key signs"
  for: [action, notes]
- id: signer-nonce
  nonce: "0x21540d97155eeabec3ec5098bc1596a74894876d"
  is: 1
  says: "the signer has sent 1 transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: both entry points compare the recovered address with the fixed key and revert on a mismatch; no other non-view function; the signer has no code, so the path is live."
  claims: "dd1b578ccde09547928fd1c4d92cca1e05c72671bb0928f49f1a473b8c8b206c"
related: []
---

## What happens

An executor whose two entry points run a batch of calls only when the address ecrecover returns equals the fixed signer 0x2154...876d. If that account takes real code, both entry points stop until a new deployment; the contract holds nothing.

## Evidence

- The [runtime](https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code) compares the address ecrecover returns with the constant 0x2154...876d and reverts with error 0x092a081e when they differ.
- Its [profit](https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code) goes to the constant profit wallet 0xed10...b945.

## Reviewer notes

### Mechanism

Both entry points, 0x7e6f4c9e (bytes, uint16, uint256) and 0xe7d6ec85 (bytes, uint16, uint32, bool), build an EIP-712 digest, recover a signer with ecrecover (0x7b2) and compare it with the constant 0x2154...876d (0x7c2-0x7eb); a difference jumps to 0x18c, which reverts with 0x092a081e. Neither checks the caller, so anyone may submit a signed batch. After the check they run the batch's actions, can pay the block builder (COINBASE) and send ETH to the constant profit wallet. The signer is an immutable that no function sets. The comparison was followed by executing the code on a local EVM with ecrecover answering the signer and then another address.

### Checks

- eth_getCode at block 26,590,000: 6,252 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1292dc130df0f76cd6f808345cf5c95f1c192318: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: the contract has no other non-view function, so nothing runs a batch without the signature.
- Path state: no pause flag or stored switch guards the entry points.
- Path state at the block: the signer 0x2154...876d has no code (it has sent 1 transactions), so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; both entry points traced to the comparison, no direct twin, rated INFORMATIONAL as a migration notice.
