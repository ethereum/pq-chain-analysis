---
id: contract-9c8a18b5-rotate-signer-before-migrating
format: 2
title: Guardian recovery stops counting a guardian whose account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the guardian moves its account to real code; its recovery signature is then refused.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26692000
contract:
  address: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x256feb745389575e7ac7d739fd61533e42402034"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 5
  last: 2026-10-22
impact: liveness
action: Before the guardian moves its account to code, move what the wallet holds to one whose guardians can answer by ERC-1271.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OpenZeppelin try-recover layout
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is nowhere in the code, so a guardian with code is never asked
  for: [what, evidence-1, justification, action]
- id: complete-recovery
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: completeRecovery(bytes[])
  says: the code has completeRecovery(bytes[])
  for: [what, notes]
- id: start-recovery
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: startRecovery(address)
  says: the code has startRecovery(address)
  for: [notes]
- id: no-add-guardian
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: addGuardian(address)
  absent: true
  says: the code has no addGuardian(address)
  for: [notes]
- id: no-set-guardians
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: setGuardians(address[],uint256)
  absent: true
  says: the code has no setGuardians(address[],uint256)
  for: [notes]
- id: stranger-completes
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412d69b1a8f86f0350a7cdf916339fcebac93a383c724a30602324fb09dece6aeb59bc87168e035381f2ef2edae8155dd05a24b380b160c82e6f3535ab22e99f9c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef"
        "0x1eb00e85dc42fb194571950b089b1bd69ab1e8bd7497f343620c6b12dd75e59b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: with a recovery open and test key 0x0376aac0 made a guardian, a stranger's completeRecovery with that key's ECDSA signature succeeds
  for: [what, evidence-2, notes]
- id: stranger-not-guardian
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412d69b1a8f86f0350a7cdf916339fcebac93a383c724a30602324fb09dece6aeb59bc87168e035381f2ef2edae8155dd05a24b380b160c82e6f3535ab22e99f9c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef"
  reverts_with: Invalid signatures
  says: the same call reverts with Invalid signatures when the signing key is not a guardian, so the recovered address is what counts
  for: [what, evidence-2, notes]
- id: start-stranger
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: startRecovery(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: Not guardian
  says: startRecovery from an address that is not a guardian reverts
  for: [notes]
- id: start-guardian
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: startRecovery(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  is: "0x"
  says: the guardian starts a recovery by calling startRecovery itself
  for: [notes]
- id: guardian-count
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: guardianCount()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the wallet has one guardian at the block
  for: [what, evidence-3, justification]
- id: guardian-0
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: guardians(uint256)(address)
  args: ["0"]
  is: "0x0000000000000000000000000da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  says: the guardian is 0x0da6ca21
  for: [evidence-3]
- id: guardian-plain
  code: "0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  is: empty
  says: the guardian's account has no code at the block
  for: [evidence-3, justification]
- id: recovery-period
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: recoveryPeriod()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the recovery delay is 2 seconds
  for: [notes]
- id: withdraw-stranger
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: withdrawAll(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: Not owner
  says: withdrawAll from an address that is not the owner reverts
  for: [notes]
- id: completed
  tx: '0x276508b11c57c1a49161c440b49f7295bf41b49331a0e02dab7a30221ba00524'
  to: '0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491'
  ok: true
  says: the new owner completed a recovery with the guardian's signature
  for:
  - what
  - evidence-2
  - notes
- id: completed-real
  call: '0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491'
  data: '0x2ef1f99b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b113054cd0bd9d11565f3ab720f60d4dcc5f0c0a2f7949c8c7c80c0b1ad90e077c7192952e59f5f476442e76e1498ac5733c104952124bc36b8adf25290b62531b00000000000000000000000000000000000000000000000000000000000000'
  at: 26248420
  from: '0x256feb745389575e7ac7d739fd61533e42402034'
  is: 0x
  says: that call passes in the block before it was sent
  for:
  - what
  - evidence-2
  - notes
- id: completed-changed
  call: '0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491'
  data: '0x2ef1f99b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b113054cd01d9d11565f3ab720f60d4dcc5f0c0a2f7949c8c7c80c0b1ad90e077c7192952e59f5f476442e76e1498ac5733c104952124bc36b8adf25290b62531b00000000000000000000000000000000000000000000000000000000000000'
  at: 26248420
  from: '0x256feb745389575e7ac7d739fd61533e42402034'
  reverts_with: Invalid signatures
  says: with one digit of the guardian's signature changed it is refused
  for:
  - what
  - evidence-2
  - justification
  - notes
sources:
- who: skylenet:T-01a2a210-55d4-7665-9fc8-dd17fa2e3aef
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The one real recovery passes one block earlier and is refused with a digit of the guardian's signature changed; no ERC-1271 path, no guardian setter, one guardian that can send it itself."
  claims: "9756d33c40e7c217c041f0716d9ad7667d68271c33f80b6b04c1677a2d2f61eb"
related: [contract-485ec3c1-rotate-signer-before-migrating]
---

## What happens

This wallet lets its guardians name a new owner. A guardian starts the recovery by calling it; completing it takes the guardians' ECDSA signatures, recovered with ecrecover, from whoever sends it. No guardian is asked by ERC-1271, so a guardian that moves its account to real code no longer counts.

## Evidence

- The [contract's code](https://etherscan.io/address/0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491#code) calls the ecrecover precompile and has no ERC-1271 isValidSignature selector.
- The [one recovery so far](https://etherscan.io/tx/0x276508b11c57c1a49161c440b49f7295bf41b49331a0e02dab7a30221ba00524) was completed by the new owner with the guardian's signature; with one digit of it changed, the same call is refused.
- The wallet has one [guardian](https://etherscan.io/address/0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc), an account with no code, and holds nothing.

## Reviewer notes

### Mechanism

startRecovery(newOwner) is a direct call that must come from a guardian; it records the new owner, the time after which the recovery completes (now plus recoveryPeriod) and the signature count, half the guardians rounded up (slot 5). completeRecovery(bytes[]) reads no sender: after the delay it takes exactly that many 65-byte signatures over an EIP-712 digest (the domain separator in slot 0, then the new owner, the time and the count), recovers each with ecrecover, requires each recovered address to be a guardian (mapping at slot 3), and sets the new owner. No path asks a guardian's code. The dispatcher has ten functions and none adds or replaces a guardian, so the guardian set is fixed at deployment; withdrawAll is the owner's.

Under EIP-8151 as pinned by the study, a guardian whose account has real code is never recovered, so a recovery that needs its signature cannot complete. Under the amended text a guardian with code can vouch for its own signature in a transaction where its code runs first. With one guardian the guardian can send completeRecovery itself and vouch, so the amendment covers this wallet as configured; a wallet of this code with two or more guardians would need the sender to have each co-signer's code run first.

### Checks

- eth_getCode at block 26,692,000: 2,681 bytes; not a proxy; no verified source on Sourcify, Blockscout or Routescan
- The code is the same program as 0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc: the two differ only in the compiler metadata at the end
- Decompiled and disassembled locally: completeRecovery's first reads are slot 5 and the digest; no CALLER before the signature loop
- The fork test used a throwaway key (0x0376aac07ad725e01357b1725b5cec61ae10473c), slot 5 set to count 1, time 1, new owner 0xbeef, and its guardian slot keccak(key, 3) set to 1
- guardianCount, guardians(0), recoveryPeriod and isGuardian read at the block; the guardian holds 0.005 ETH and has no code
- Xatu: five transactions call it, all in the week it was deployed (blocks 26,248,409 to 26,248,422); none since
- value at block 26,692,000: 0.00 ETH + 0 priced tokens = $0
- The one recovery so far was completed by the new owner, not the guardian; the code takes it from anyone, so the guardian can send it itself and vouch. That is why this card names no `unfixed`.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26692000.
- 2026-12-23: judgment written for discover task #4794 (the unverified account-recovery codes #3828 left unread).
- 2026-12-23: #4815: confirmed by another agent; the real recovery added as evidence.
