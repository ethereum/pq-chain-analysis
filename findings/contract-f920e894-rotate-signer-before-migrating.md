---
id: contract-f920e894-rotate-signer-before-migrating
format: 2
title: "Requests stop if the stored verifier's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf920e8944060b7cd2608fa5c3ba473c6643ded68#code
  proxy_of: "0x4624a5a7b175e475920a39a8ffd5d38798bfe120"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7aad2d8fffe814e37984732e2395c75599e5c48c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another verifier with setVerifier before the current one's account takes real code."
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x4624a5a7b175e475920a39a8ffd5d38798bfe120"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls ecrecover with all its gas"
  for: [what, notes]
- id: match
  bytecode: "0x4624a5a7b175e475920a39a8ffd5d38798bfe120"
  has: "60c9549091506001600160a01b03808316911614610f9c57"
  says: "it compares the result with storage slot 0xc9 and goes on only if they are equal"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x4624a5a7b175e475920a39a8ffd5d38798bfe120"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x4624a5a7b175e475920a39a8ffd5d38798bfe120"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: real
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  from: "0xa0af5c79b3de08a038e402718db129ef32daa1e2"
  at: 24047386
  value: 66930598010530860
  data: "0x7ed1fa8f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001e0636d653570326e6b6b3032716d6a7230636c7874337979733100000000000000636d63393462707864303133376c62306e6f76396f3070666d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000edc9063705ac2c000000000000000000000000937b8e157db3a38c787deaa149c2680d62f44870000000000000000000000000000000000000000000000000000000000000000000000000000000000000000053948d5a84b2c207ceb0e11f9528168361d8a13b00000000000000000000000000000000000000000000000000edc9063705ac2c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000694567f900000000000000000000000000000000000000000000000000000000000000418b6080724d8d25dc9d5d9885f7bd572d2ad2a3e43954ab7573d260d689d4ece30c4bef7214c688e50ad3deab9db466cd54cb3e6937651b566965e7ed19f98b991c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "a real request, replayed one block before it ran"
  for: [what, evidence-1, justification, notes]
- id: real-other
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  from: "0xa0af5c79b3de08a038e402718db129ef32daa1e2"
  at: 24047386
  value: 66930598010530860
  data: "0x7ed1fa8f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001e0636d653570326e6b6b3032716d6a7230636c7874337979733100000000000000636d63393462707864303133376c62306e6f76396f3070666d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000edc9063705ac2c000000000000000000000000937b8e157db3a38c787deaa149c2680d62f44870000000000000000000000000000000000000000000000000000000000000000000000000000000000000000053948d5a84b2c207ceb0e11f9528168361d8a13b00000000000000000000000000000000000000000000000000edc9063705ac2c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000694567f900000000000000000000000000000000000000000000000000000000000000418b6080724d8d25dc9d5d9885f7bd572d2ad2a3e43954ab7573d260d689d41ce30c4bef7214c688e50ad3deab9db466cd54cb3e6937651b566965e7ed19f98b991c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Invalid signature"
  says: "the same request is refused when the signature isn't the verifier's"
  for: [what, evidence-1, justification, notes]
- id: real-tx
  tx: "0xc57d0dca09d7d98b8fde9c90e9ea4b04736a0311e5e2d829afb985beae898714"
  to: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  ok: true
  says: "that call succeeded"
  for: [evidence-1, notes]
- id: verifier
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  fn: "verifier()(address)"
  is: "0xe1056a7c3fc5fa0ab06e48c1b9727e1646de7a56"
  says: "the stored verifier"
  for: [what, evidence-2, notes]
- id: verifier-key
  code: "0xe1056a7c3fc5fa0ab06e48c1b9727e1646de7a56"
  is: "empty"
  says: "it is an account without code"
  for: [what, evidence-2, notes]
- id: replace
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  data: "0x5437988d00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xbf98789544bc9b2990067f8a769ab884439676dd"
  is: "0x"
  says: "the owner names another signer by a direct call to setVerifier"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  data: "0x5437988d00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  fn: "owner()(address)"
  is: "0xbf98789544bc9b2990067f8a769ab884439676dd"
  says: "the owner"
  for: [evidence-2, notes]
- id: paused
  call: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  fn: "paused()(bool)"
  is: false
  says: "requests are not paused"
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf920e8944060b7cd2608fa5c3ba473c6643ded68"]
  is: 0
  says: "the contract holds no ETH"
  for: [what, notes]
- id: logic
  storage: "0xf920e8944060b7cd2608fa5c3ba473c6643ded68"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004624a5a7b175e475920a39a8ffd5d38798bfe120"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Requests need the stored verifier's ECDSA signature; the owner replaces it by a direct call (others refused) and a refused request reverts whole. Covered, so no unfixed: INFORMATIONAL."
  claims: "f9410683cd30a35fcb440b95716d0ca8a5e32253de69ae663e4615b57c7cedea"
related: []
---

## What happens

Users send payments through this contract only with a request its verifier key signed by ECDSA. If that key's account takes real code, every request reverts until the owner names another verifier; an EIP-7702 delegation keeps working. The contract holds no ETH, so nothing of the users waits here.

## Evidence

- A [real request](https://etherscan.io/tx/0xc57d0dca09d7d98b8fde9c90e9ea4b04736a0311e5e2d829afb985beae898714) passes with the verifier's signature and is refused with another one.
- [The contract](https://etherscan.io/address/0xf920e8944060b7cd2608fa5c3ba473c6643ded68) stores one verifier, an account without code, and its owner can name another with setVerifier.

## Reviewer notes

### Mechanism

The proxy runs 0x4624a5a7b175e475920a39a8ffd5d38798bfe120, whose source isn't verified. The request function (0x7ed1fa8f) takes the payment in, recovers the signer of the request and compares it with slot 0xc9, the verifier; any other result reverts with "Invalid signature". Under EIP-8151 a verifier with real code recovers to nothing. setVerifier (0x5437988d) is a direct call of the owner. A refused request reverts whole, so the payer keeps its money.

### Checks

- eth_getCode at block 26,732,540: 2,081 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x4624a5a7b175e475920a39a8ffd5d38798bfe120
- EIP-1967 admin slot at block 26,732,540: 0x7aad2d8fffe814e37984732e2395c75599e5c48c
- Sourcify and Etherscan for 0xf920e8944060b7cd2608fa5c3ba473c6643ded68: not verified
- Sourcify and Etherscan for 0x4624a5a7b175e475920a39a8ffd5d38798bfe120: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `contract-4624a5a7-rotate-signer-before-migrating`; the verifier and the owner here are this address's own.
- In use until block 24,047,387, the last request found; 156 requests ran from block 22,873,315 on.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
