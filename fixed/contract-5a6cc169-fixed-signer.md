---
id: contract-5a6cc169-fixed-signer
format: 2
title: This relay's payloads stop if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer key takes real code; the key is in the code, so only a new deployment replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54#code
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
action: Deploy a relay with another signer key before the current signer key takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: SIGNER()(address)
  is: "0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  says: SIGNER() is the fixed signer key 0xda58...817b
  for: [what, evidence-1]
- id: operator
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: OPERATOR()(address)
  is: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  says: OPERATOR() is 0xa18f...e7aa
  for: [what, evidence-2]
- id: executor
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: EXECUTOR()(address)
  is: "0x3ae8109188fcd6b628ab72f9df27b1288999a1b6"
  says: EXECUTOR() is 0x3ae8...a1b6
  for: [what]
- id: entry
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "6a9b6957"
  says: the dispatcher has the 0x6a9b6957 entry point; the other three are the getters
  for: [what, notes]
- id: prec
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for: [evidence-1, notes]
- id: embedded
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "000000000000000000000000da584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  says: the runtime embeds the signer address, so it is fixed in code
  for: [what, evidence-1, justification, action]
- id: cmp
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "60015afa925060203d1483166102ad576102ad63f942385761015e565b866080820151146102c5576102c563f9423857"
  says: the recovered word is compared (EQ) with the pushed signer and a mismatch reverts 0xf9423857
  for: [what, evidence-1]
- id: forward
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "7f0000000000000000000000003ae8109188fcd6b628ab72f9df27b1288999a1b6"
  says: the payload is then sent by CALL, with no value, to the embedded executor
  for: [what, notes]
- id: gate-op
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  data: "0x6a9b6957"
  from: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  reverts_with: "0x82172882"
  says: the operator passes the caller gate and stops at the payload length check (0x82172882)
  for: [evidence-2, notes]
- id: gate-other
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  data: "0x6a9b6957"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x2dd07fbc"
  says: anyone else is refused at the caller gate (0x2dd07fbc)
  for: [evidence-2]
- id: signer-code
  code: "0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  is: empty
  says: the signer key has no code
  for: [evidence-3, what]
- id: signer-nonce
  nonce: "0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  is: 0
  says: the signer key has sent no transactions
  for: [evidence-3]
- id: op-nonce
  nonce: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  is: 2434
  says: the operator has sent 2,434 transactions
  for: [evidence-3, notes]
- id: exec-code
  code: "0x3ae8109188fcd6b628ab72f9df27b1288999a1b6"
  is: contract
  says: the executor is a contract
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6a9b6957 lets only the fixed operator submit and compares ecrecover with the embedded signer (pc 0x2ae, else 0xf9423857); no setter, no ERC-1271; gate probes ran on the node"
  claims: "eedb9d9947ee075326acf3cab36a45bbd1844c6fc6dc50996c0adfa1a222f288"
related: []
---

## What happens

This relay passes a payload to its fixed executor only when its fixed operator submits it in the block it names, with a signature that ecrecover recovers to the signer key fixed in its code. If that key's account takes real code, every payload is refused until a new relay is deployed.

## Evidence

- [The runtime](https://etherscan.io/address/0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54#code) recovers the payload's signer with ecrecover and reverts 0xf9423857 unless it equals the embedded signer 0xda58...817b.
- Only the operator [0xa18f...e7aa](https://etherscan.io/address/0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa) may submit; any other caller is refused with 0x2dd07fbc.
- The [signer key](https://etherscan.io/address/0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b) has no code and has sent no transactions; the operator has sent 2,434.

## Reviewer notes

### Mechanism

The only non-getter entry, 0x6a9b6957, requires CALLER to equal the embedded operator (else 0x2dd07fbc), checks the payload's length and shape (0x82172882) and that its first eight bytes equal block.number (0x9080b530). It then rebuilds a digest, rejects a high s or a v other than 27 or 28, calls the ecrecover precompile (pc 0x294) and compares the result with the signer pushed earlier from code (pc 0x2ae to 0x2b4, else 0xf9423857). After further shape checks it sends the payload by CALL, value 0, to the embedded executor and returns its answer. msg.value must be 0 everywhere. Under EIP-8151 a signer with real code recovers nothing and every payload reverts; no function changes the signer.

### Checks

- Header facts at block 26,590,000, from the scaffold; the runtime decompiled with sevm 0.7 and read in the disassembly at the pcs named.
- Live: no pause, window or cap guards the entry; only the operator gate and the block pin, and the operator has sent 2,434 transactions.
- Ruled out: an ERC-1271 path and any setter; the runtime has four selectors, three of them constant getters.
- Not an ETH forwarder, as first titled: the call to the executor carries no value and the entry refuses ETH.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): comparison with the fixed signer read in bytecode; the entry forwards to the executor without value; confirmed.
