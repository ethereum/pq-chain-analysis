---
id: contract-1ca5e016-rotate-signer-before-migrating
format: 2
title: Payments stop if the verifier key moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier moves to real code, and the owner can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c#code
  copies: 4
  family: 588d26116d0be722bad863e021ccb560
  upgradeable: 'no'
  admin: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setVerifier with a new key before the verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signer with ecrecover (staticcall to address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  has: 60c9549091506001600160a01b03808316911614610ff157
  says: the recovered address must equal the address stored in slot 0xc9
  for:
  - evidence-1
  - justification
  - what
- id: selectors
  selector: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  fn: usedMessageHashes(bytes32)
  says: the code tracks used signed messages by hash, so a signed message is the gate of its payment function
  for:
  - what
- id: setter
  selector: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  fn: setVerifier(address)
  says: the code has setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-writes
  bytecode: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  has: 5b6102f9610c7f565b600160
  says: setVerifier first runs the owner check at 0x0c7f
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  fn: owner()(address)
  is: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  says: the owner who can call setVerifier
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  min: 3953
  says: the owner has sent 3,953 transactions, so it is a live account
  for:
  - action
- id: verifier
  call: '0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c'
  fn: verifier()(address)
  is: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  says: the verifier stored in slot 0xc9
  for:
  - evidence-2
- id: verifier-code
  code: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: empty
  says: the verifier account has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1ca5e016, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Payments stop if the verifier key moves its account to real code. Its payment function goes through
    only with a signature from one stored key, the verifier. A verifier that moves to real code stops counting,
    so payments fail; an EIP-7702 delegation keeps working. The owner can replace the verifier with setVerifier.
    Have the owner call setVerifier with a new key before the verifier''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its payment function goes through only with a signature from one stored key, the verifier. A verifier that moves to real code stops counting, so payments fail; an EIP-7702 delegation keeps working. The owner can replace the verifier with setVerifier.

## Evidence

- [Contract code](https://etherscan.io/address/0x1ca5e0165b6fe230b32618d7fa59eb1521adcd2c#code) recovers the signer with ECDSA and requires it to equal the stored verifier.
- The [verifier](https://etherscan.io/address/0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c) is an account with no code; the owner's setVerifier replaces it.

## Reviewer notes

### Mechanism

The payment function (selector 0x7ed1fa8f; reached from the dispatcher, body at 0x03b3) builds a 14-field hash, applies the EIP-191 prefix, and recovers the signer through OpenZeppelin-style ECDSA (staticcall to address 1 forwarding all gas, code 0x1a8b-0x1aa1). At 0x0f9d it loads storage slot 0xc9 and requires equality with the recovered address, else reverts 'Invalid signature'. Slot 0xc9 is the verifier. setVerifier(address) (0x5437988d, body 0x02f1) is onlyOwner (slot 0x65 == caller) and writes slot 0xc9 after a non-zero check. A timestamp field limits a signature to 300 seconds (0x0584-0x059d). Read from bytecode (the code is not verified); my own disassembly, no decompiler output used.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: the code holds neither selector 0x1626ba7e nor 0x20c13b0b, and the recovered address is compared directly (0x0f9d).
- Ruled out: A direct path without a signature: the selectors are verifier, NATIVE_TOKEN, MIN/MAX_GIFT_AMOUNT, usedMessageHashes, pause, unpause, paused, owner, transferOwnership, renounceOwnership, initialize, setVerifier, emergencyWithdraw (owner) and the payment function; none pays without the signature.
- Ruled out: Fixed gas: the recovery forwards all gas (GAS before STATICCALL), so no PQ-14 gas issue.
- Ruled out: Rechecked later (PQ-15): the signature carries a 300-second timestamp limit, so a held signature expires within minutes; this is a notice.
- Ruled out: Holdings: the contract holds 0 ETH; whose money passes through is not shown, so whose is left empty.
- Ruled out: Use: the dossier shows one call in the last 90 days, an initialize by the owner (block 26222273); no payment call is shown. Three other addresses run the same code; their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
