---
id: contract-5ebd78c0-fixed-signer
format: 2
title: This escrow's quoted orders and settlements stop if a signer key takes code
status: confirmed
severity: INFORMATIONAL
justification: 'If a key takes real code, users lose orders or settlements and can''t make it vouch; refund returns their tokens later.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code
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
action: Deploy an escrow with other signer keys before either signer key takes real code; pending orders refund after the delay.
evidence_level: bytecode
checks:
- id: quote-signer
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: quoteSigner()(address)
  is: "0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8"
  says: quoteSigner() is 0x374f...1df8
  for: [what, evidence-1]
- id: settle-signer
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: settlementSigner()(address)
  is: "0x3f4340f12521dc531d393fd4ce24272cae575bdd"
  says: settlementSigner() is 0x3f43...5bdd
  for: [what, evidence-1]
- id: prec
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for: [what, evidence-1]
- id: cmp-quote
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "374fe9dcce2cecf0c7f8bdb103a628ee30201df881169116036108e857"
  says: a recovered address is compared with the embedded quote signer, else a jump to the revert at 0x8e8
  for: [what, evidence-1, action]
- id: cmp-settle
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "3f4340f12521dc531d393fd4ce24272cae575bdd811691160361125057"
  says: a recovered address is compared with the embedded settlement signer, else a jump to the revert at 0x1250
  for: [what, evidence-1, action]
- id: err-quote
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "496e76616c69642071756f7465207369676e6174757265"
  says: the runtime carries the revert reason Invalid quote signature
  for: [evidence-1]
- id: err-settle
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "496e76616c696420736574746c656d656e74207369676e6174757265"
  says: the runtime carries the revert reason Invalid settlement signature
  for: [evidence-1]
- id: refund
  selector: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: "refund(bytes32)"
  says: refund(bytes32) is in the runtime
  for: [evidence-2, justification, action]
- id: err-refund
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  has: "526566756e6420756e617661696c61626c65"
  says: refund reverts Refund unavailable outside its timed branch
  for: [evidence-2, notes]
- id: delay
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: REFUND_DELAY()(uint256)
  is: "604800"
  says: REFUND_DELAY is 604,800 seconds, 7 days
  for: [evidence-2]
- id: not-paused
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: paused()(bool)
  is: "false"
  says: the escrow is not paused at the block
  for: [evidence-3, notes]
- id: escrowed
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: escrowed()(uint256)
  is: "0"
  says: escrowed() is 0 at the block
  for: [evidence-3]
- id: qs-code
  code: "0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8"
  is: empty
  says: the quote signer has no code
  for: [evidence-3, what]
- id: ss-code
  code: "0x3f4340f12521dc531d393fd4ce24272cae575bdd"
  is: empty
  says: the settlement signer has no code
  for: [evidence-3, what]
- id: qs-nonce
  nonce: "0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8"
  is: 0
  says: the quote signer has sent no transactions
  for: [evidence-3]
- id: ss-nonce
  nonce: "0x3f4340f12521dc531d393fd4ce24272cae575bdd"
  is: 0
  says: the settlement signer has sent no transactions
  for: [evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: "who-sends"
  tx: "0xa42677050f0ed4de340d75a4b4f338e661e53d40fd77864eaf2663e70e2a7634"
  to: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  ok: true
  says: "an account other than the keys placed an order with a signed quote"
  for:
  - what
  - justification
  - notes
- id: "refund-open"
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  data: "0x7249fbb60000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8888888888888888888888888888888888888888"
  reverts_with: "Refund unavailable"
  says: "refund refuses an unknown order by its state, not by who asks: any account may call it"
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orders need the embedded quote signer (pc 0x504) and settlements the settlement signer (pc 0xc47), with revert strings; refund pays pending orders after the delay"
  claims: "f552f9f13be20486050da94aea5d1339b769b941176e7c55dfeee6a955eecfcb"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both keys are fixed in code; if one takes code, new orders and settlements are refused, and any pending order refunds unsigned after 7 days (delay checked). Nothing is locked."
  claims: "dc6b645b402bde8625c2369931f804b018b3c52c3469138768a666a44ad61cfa"
related: []
---

## What happens

This escrow takes an order only with its fixed quote signer's signature, and settles one only with its fixed settlement signer's. If either key's account takes real code, new orders or settlements stop and users can't make it vouch; anyone can refund a pending order after seven days, unsigned.

## Evidence

- [The runtime](https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code) compares recovered addresses with the quote signer 0x374f...1df8 and the settlement signer 0x3f43...5bdd, reverting Invalid quote signature or Invalid settlement signature.
- [refund(bytes32)](https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code) returns a pending order's tokens once its refund time has passed, with no signature; REFUND_DELAY is 7 days.
- [Both signer keys](https://etherscan.io/address/0x3f4340f12521dc531d393fd4ce24272cae575bdd) have no code and have sent no transactions; the escrow is not paused and escrowed() is 0.

## Reviewer notes

### Mechanism

Both keys are immutables in code; no function changes them. 0x8677ad83 builds a quote digest, recovers it through the shared tryRecover helper (pc 0x1c90, ecrecover at 0x1d63) and requires the quote signer (pc 0x504, else Invalid quote signature) before it pulls the order's tokens with transferFrom. 0x789feea0 recovers a settlement signature and requires the settlement signer (pc 0xc47, else Invalid settlement signature) before it pays out by transfer. refund(bytes32), open to any caller, marks a pending order refunded once block.timestamp passes its stored refund time and transfers its amount back through the same transfer helper. Under EIP-8151 a signer with real code recovers nothing: orders or settlements revert, and pending orders wait for refund. Users send orders with the quote. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Their way out needs no signature: refund, open to anyone once the delay passes.

### Checks

- Header facts at block 26,590,000, from the scaffold; read with sevm 0.7 and the disassembly; each comparison's entry found by walking back from its pc to the dispatcher.
- Live: not paused; the only pause switch, setPaused, is the treasury's (a contract).
- Ruled out: an ERC-1271 path (no 0x1626ba7e) and any signer setter.
- The scaffold named refund as the recovering function; refund takes no signature.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): both signer comparisons read in bytecode; refund is a timed exit without a signature; confirmed.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
