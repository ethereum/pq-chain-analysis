---
id: contract-38a94deb-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x38a94debfa939d46d68b154397ad215d941211a3"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/56dcbd6980569dcee70120b75cea4188115bd3d4b1d5dea5cb39da3087ab7838.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: 
  admin: "0x329ecaa413fe3a21f4f40499f457647b6ac9ef06"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Deploy a replacement paymaster with a new signer key before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x38a94debfa939d46d68b154397ad215d941211a3"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x38a94debfa939d46d68b154397ad215d941211a3"
  has: "56d68da73805e34589bae029d3bd7e487047ab0e"
  says: "the runtime code carries the signer address 56d68da73805e34589bae029d3bd7e487047ab0e"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0x38a94debfa939d46d68b154397ad215d941211a3"
  data: "0x23d9ac9b"
  is: "0x00000000000000000000000056d68da73805e34589bae029d3bd7e487047ab0e"
  says: "verifyingSigner() returns the fixed key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x56d68da73805e34589bae029d3bd7e487047ab0e"
  is: "empty"
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime code embeds the signer the getter returns, the signer has no code; sponsored users submit its signature and cannot make it vouch: third-party holds"
  claims: "63e1a31370fc5171b91ea7b30ebd244573dc7c8f8948ce619de0cdf763ef3c4e"
- who: "siriusthemaster, Grok"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four checks hold at block 26,660,000: validatePaymasterUserOp present, runtime carries signer 0x56d68da7, verifyingSigner() returns it, signer has no code."
  claims: "dabea9f861dc2e73212c31c7b9cace8366200e715c34b873a9e37e32f44d2f27"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime embeds the signer the getter returns; no DELEGATECALL, so upgradeTo changes nothing; sponsored users lose and can't make the signer vouch: third-party"
  claims: "69310b4fabcf4524be1621873120846c19288b33686af3a32175a111a47c8f7a"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/56dcbd6980569dcee70120b75cea4188115bd3d4b1d5dea5cb39da3087ab7838.sol) recovers the signature with ecrecover and compares it with the signer key fixed in its code.
- verifyingSigner() returns [0x56d6…ab0e](https://etherscan.io/address/0x56d68da73805e34589bae029d3bd7e487047ab0e) at the block.
- [The signer account](https://etherscan.io/address/0x56d68da73805e34589bae029d3bd7e487047ab0e) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the signer key 0x56d68da73805e34589bae029d3bd7e487047ab0e embedded in the runtime code; verifyingSigner() returns the same address. The key is written into the runtime code, so only a new deployment or an upgrade replaces it. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops. The users whose operations it sponsors lose: they submit the signer's signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.
- The runtime's disassembly at the block has no DELEGATECALL, CALLCODE or SELFDESTRUCT, so upgradeTo (restricted to
  0x329ecaa4) only writes a storage slot and cannot change the code that runs here: no upgrade path; the action stands.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: checked by a second reader; kept a candidate with the question above.
- 2026-12-20: #3916: answered the question (no delegatecall in the runtime, so upgradeTo changes nothing that runs); left for a stamp, which Blockscout
  blocks for this unverified code.
- 2026-12-26: #3916: confirmed by another reader; every check re-read, and its rating and unfixed reason still follow AGENTS.md.
