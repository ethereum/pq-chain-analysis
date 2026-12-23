---
id: contract-2ff45e65-rotate-signer-before-migrating
format: 2
title: Signed strategy calls stop if the verifier key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key moves to real code; the master Safe can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ff45e654929b8eb049e52b55f1178e76528f45f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ff45e654929b8eb049e52b55f1178e76528f45f#code
  proxy_of: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  copies: 3
  family: a70d723366a8498e177f81c0ce1329d4
  upgradeable: 'yes'
  admin: '0x26e8ecd1e5e95ab3ba7788fdd681618acd7edb38'
value:
  usd: 154
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the master Safe call setVerifier with a new key before the current verifier key's account takes real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 600060018787878760405160008152602001604052604051611d73949392919061349a565b6020604051602081039080840390855afa158015
  says: the signature is recovered by a static call to precompile 0x01 with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff16609e60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16146110c557
  says: the recovered address must equal the address stored in slot 0x9e, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: delegate
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 5b60606116ee838360405180606001604052806027815260
  says: after the signer matches, the strategy is delegate-called with the given data
  for:
  - what
- id: strategy-check
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 5b609760008573ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16610f7e57
  says: the strategy must be in the allowed list (mapping at slot 0x97)
  for:
  - what
- id: flag-check
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 5b609e60149054906101000a900460ff1615610ef257
  says: the signed call reverts when the break flag in byte 20 of slot 0x9e is set
  for:
  - what
- id: setverifier
  bytecode: '0x62597017ac31967b259e07be2a06f07d2e7009db'
  has: 5b609b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610772576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016107699061289c565b60405180910390fd5b80609e60006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setVerifier requires the caller to be the master in slot 0x9b and writes the new verifier into slot 0x9e
  for:
  - action
  - evidence-1
  - justification
- id: verifier
  storage: '0x2ff45e654929b8eb049e52b55f1178e76528f45f'
  slot: '0x9e'
  is: '0x892d5ac7fbe0385f29e9ccba2bf3b2ae99008776'
  says: the verifier is 0x892d...8776 and the break flag above it is 0
  for:
  - what
- id: verifier-code
  code: '0x892d5ac7fbe0385f29e9ccba2bf3b2ae99008776'
  is: empty
  says: the verifier account has no code today
  for:
  - what
- id: verifier-nonce
  nonce: '0x892d5ac7fbe0385f29e9ccba2bf3b2ae99008776'
  is: 0
  says: the verifier account has never sent a transaction
  for:
  - justification
- id: master
  storage: '0x2ff45e654929b8eb049e52b55f1178e76528f45f'
  slot: '0x9b'
  is: '0x6d9af122e838c6a4bd5e69ca64a038dbaa837fa3'
  says: the master is 0x6d9a...7fa3
  for:
  - action
  - justification
- id: safe-threshold
  call: '0x6d9af122e838c6a4bd5e69ca64a038dbaa837fa3'
  fn: getThreshold()(uint256)
  args: []
  is: 3
  says: the master is a Safe that needs 3 signatures
  for:
  - action
  - justification
- id: safe-owners
  call: '0x6d9af122e838c6a4bd5e69ca64a038dbaa837fa3'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x319be17974398409cb5f787a52ab259f2c6d6022'
  - '0x064582e0976fb0a4fd89b032c4a026db05e7a247'
  - '0x1112c0c4b3961b9002da1a9c69098e64ec885bc9'
  - '0x7f880e728aa1ecb49b55013b1f4772fee898805d'
  - '0xd22fb1ad3743680d78aff59f169f435cbf4ee850'
  says: the master Safe has five owners
  for:
  - action
- id: strategy-on
  call: '0x2ff45e654929b8eb049e52b55f1178e76528f45f'
  fn: strategies(address)(bool)
  args:
  - '0x9237d2f89aa343efb46783da45d80e17fd2e67cd'
  is: true
  says: the strategy used in the signed call is still allowed
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x94e4c02b60808e255c9f9f1f49040a7a906cc1baa016ffe57019c3782b507668'
  to: '0x2ff45e654929b8eb049e52b55f1178e76528f45f'
  ok: true
  says: a signed call to this address with strategy 0x9237...67cd succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ff45e65, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified strategy executor (bytecode): delegate-calls an allowed strategy only on an ECDSA signature
    of the verifier in slot 0x9e (no code, never sent a tx); the master Safe (3 of 5) can replace it with setVerifier;
    a breaker it owns can pause, off today, so the path is open. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified strategy executor (bytecode): delegate-calls an allowed strategy only on an ECDSA signature of the verifier in slot 0x9e (no code, never sent a tx); the master Safe (3 of 5) can replace ..."
  claims: "116d23bda6cf0502eed755721ac1c025843fd9e820bf5f0d60bbf8372ec7fc9b"
related: []
---

## What happens

It runs an allowed strategy in its own context when the call is signed by one stored verifier key. If that key's account takes real code, signed calls revert; an EIP-7702 delegation keeps working. The path is open: not paused, a used strategy still allowed, the verifier an account with no code.

## Evidence

- The [deployed code](https://etherscan.io/address/0x62597017ac31967b259e07be2a06f07d2e7009db#code) compares the recovered signer with the stored verifier, and only the master can replace it.
- A [signed call](https://etherscan.io/tx/0x94e4c02b60808e255c9f9f1f49040a7a906cc1baa016ffe57019c3782b507668) ran a strategy through this contract.

## Reviewer notes

### Mechanism

Unverified implementation 0x6259...09db behind an EIP-1967 proxy, read from the bytecode. Selector 0xc219d41d(address,bytes,bytes,bytes), payable, takes the reentrancy lock, requires the break flag (byte 20 of slot 0x9e) to be false, requires strategies[strategy] (mapping at slot 0x97), and, when its order data is not empty, hashes it as an Ethereum signed message, requires the hash not used before (mapping at slot 0x9a) and marks it, recovers the signer with OpenZeppelin ECDSA (precompile 0x01 with all remaining gas), requires it to equal the verifier (low 20 bytes of slot 0x9e), then delegate-calls the strategy with the data. setVerifier (0x5437988d) requires CALLER == slot 0x9b (the master) and writes slot 0x9e. setBreakFlag (0x08e21dfa) requires CALLER == slot 0x9d (the breaker) and writes byte 20 of slot 0x9e. At the block the master is a Safe 1.3.0 with 3 of 5 owners, the verifier 0x892d...8776 is an account with no code that has never sent a transaction, the break flag is 0, and strategy 0x9237...67cd used in a signed call is still allowed. Under EIP-8151 the recovery returns nothing once the verifier's account has real code, so the comparison fails.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or second path for a verifier with code: the dispatcher has no isValidSignature, and the recovered address is only compared with slot 0x9e.
- Ruled out: a fixed gas amount on the recovery: the precompile gets all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a pause or closed path: the break flag is 0 at the block and strategy 0x9237d2f89aa343efb46783da45d80e17fd2e67cd is still allowed; the breaker contract 0x5528...d8e5 could set the flag and so pause it.
- Ruled out: an unreachable owner: the master and the Ownable owner are the same Safe 1.3.0 (3 of 5 owners), which can call setVerifier; the owner-only function 0x8a60daac can also reset master, client, breaker and verifier.
- Ruled out: the other two addresses of this code family: the dossier lists none by address, and the study gives them no value; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
