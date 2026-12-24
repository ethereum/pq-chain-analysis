---
id: contract-485ec3c1-rotate-signer-before-migrating
format: 2
title: Guardian recovery stops counting a guardian whose account takes code
status: confirmed
severity: INFORMATIONAL
justification: If the guardian's account takes real code, a new owner loses the recovery; no direct call replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26692000
contract:
  address: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x36e4f782aa079727dfe560e3df0366dca7db1fe0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 5
  last: 2026-10-22
impact: liveness
unfixed: third-party
action: Before the guardian moves its account to code, move what the wallet holds to one whose guardians can answer by ERC-1271.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OpenZeppelin try-recover layout
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is nowhere in the code, so a guardian with code is never asked
  for: [what, evidence-1, justification, action]
- id: complete-recovery
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: completeRecovery(bytes[])
  says: the code has completeRecovery(bytes[])
  for: [what, notes]
- id: start-recovery
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: startRecovery(address)
  says: the code has startRecovery(address)
  for: [notes]
- id: no-add-guardian
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: addGuardian(address)
  absent: true
  says: the code has no addGuardian(address), so no direct call adds a guardian
  for: [what, justification, notes]
- id: no-set-guardians
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: setGuardians(address[],uint256)
  absent: true
  says: the code has no setGuardians(address[],uint256), so no direct call replaces the guardian set
  for: [what, justification, notes]
- id: stranger-completes
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412ab43174866de18b6397a62b504a2e2e7174d28f8c36d3a9694e53add9e137d9275264cd47b42ea9225b0201f04d27811121694eb168c773ef6a6ce035b2f66d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef"
        "0x1eb00e85dc42fb194571950b089b1bd69ab1e8bd7497f343620c6b12dd75e59b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: with a recovery open and test key 0x0376aac0 made a guardian, a stranger's completeRecovery with that key's ECDSA signature succeeds
  for: [what, evidence-2, notes]
- id: stranger-not-guardian
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412ab43174866de18b6397a62b504a2e2e7174d28f8c36d3a9694e53add9e137d9275264cd47b42ea9225b0201f04d27811121694eb168c773ef6a6ce035b2f66d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef"
  reverts_with: Invalid signatures
  says: the same call reverts with Invalid signatures when the signing key is not a guardian, so the recovered address is what counts
  for: [what, evidence-2, notes]
- id: start-stranger
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: startRecovery(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: Not guardian
  says: startRecovery from an address that is not a guardian reverts
  for: [notes]
- id: start-guardian
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: startRecovery(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0xc1d124d3a036c953b40ba8ffe250271f434af3a5"
  is: "0x"
  says: the guardian starts a recovery by calling startRecovery itself
  for: [notes]
- id: guardian-count
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: guardianCount()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the wallet has one guardian at the block
  for: [what, evidence-3, justification]
- id: guardian-0
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: guardians(uint256)(address)
  args: ["0"]
  is: "0x000000000000000000000000c1d124d3a036c953b40ba8ffe250271f434af3a5"
  says: the guardian is 0xc1d124d3
  for: [evidence-3]
- id: guardian-plain
  code: "0xc1d124d3a036c953b40ba8ffe250271f434af3a5"
  is: empty
  says: the guardian's account has no code at the block
  for: [evidence-3, justification]
- id: recovery-period
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: recoveryPeriod()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the recovery delay is 2 seconds
  for: [notes]
- id: withdraw-stranger
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: withdrawAll(address)()
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: Not owner
  says: withdrawAll from an address that is not the owner reverts
  for: [notes]
- id: completed
  tx: '0xcffef45981f8579da395508ffac8da4281bf6cdc2e85edf7007200f1696e13c5'
  to: '0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc'
  ok: true
  says: the new owner completed a recovery with the guardian's signature
  for:
  - what
  - evidence-2
  - notes
- id: completed-real
  call: '0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc'
  data: '0x2ef1f99b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041abe73c63c65bba155d8d001edf6b7e2ca9e82ea640afd839efb15075978a343d20b93a6d56dbfdcc62058012e5d061d1f319c7acd5f98d02cd18acabdbcfa3a61c00000000000000000000000000000000000000000000000000000000000000'
  at: 26248006
  from: '0x36e4f782aa079727dfe560e3df0366dca7db1fe0'
  is: 0x
  says: that call passes in the block before it was sent
  for:
  - what
  - evidence-2
  - notes
- id: completed-changed
  call: '0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc'
  data: '0x2ef1f99b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041abe73c63c61bba155d8d001edf6b7e2ca9e82ea640afd839efb15075978a343d20b93a6d56dbfdcc62058012e5d061d1f319c7acd5f98d02cd18acabdbcfa3a61c00000000000000000000000000000000000000000000000000000000000000'
  at: 26248006
  from: '0x36e4f782aa079727dfe560e3df0366dca7db1fe0'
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
  claims: "b1e839e9a6201051b31edec9f1213f789e3d151ab22a1f81cd9c9c231db22e76"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovery is completed by any caller with the guardian's ECDSA signature: the real recovery passes at the block before it, and is refused with one digit changed. The code holds no ERC-1271 selector and no function that adds or replaces a guardian, so a guardian with real code is never counted and nothing replaces it by a direct call. The new owner who completes the recovery loses it, and the guardian loses nothing, which is the owner's ruling of 2026-12-23 on refused acts: third-party."
  claims: "338ae3891fba0db81e85b02c17acf56e0ea8251e00aeb72bec221ecdde4267a9"
related: [contract-9c8a18b5-rotate-signer-before-migrating]
---

## What happens

Guardians name a new owner; completing a recovery needs their ECDSA signatures, recovered with ecrecover, and asks no guardian by ERC-1271. If a guardian takes real code, the new owner loses the recovery; the guardian loses nothing, cannot be made to vouch, and no direct call replaces the key.

## Evidence

- The [contract's code](https://etherscan.io/address/0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc#code) calls the ecrecover precompile and has no ERC-1271 isValidSignature selector.
- The [one recovery so far](https://etherscan.io/tx/0xcffef45981f8579da395508ffac8da4281bf6cdc2e85edf7007200f1696e13c5) was completed by the new owner with the guardian's signature; with one digit of it changed, the same call is refused.
- The wallet has one [guardian](https://etherscan.io/address/0xc1d124d3a036c953b40ba8ffe250271f434af3a5), an account with no code, and holds nothing.

## Reviewer notes

### Mechanism

startRecovery(newOwner) is a direct call that must come from a guardian; it records the new owner, the time after which the recovery completes (now plus recoveryPeriod) and the signature count, half the guardians rounded up (slot 5). completeRecovery(bytes[]) reads no sender: after the delay it takes exactly that many 65-byte signatures over an EIP-712 digest (the domain separator in slot 0, then the new owner, the time and the count), recovers each with ecrecover, requires each recovered address to be a guardian (mapping at slot 3), and sets the new owner. No path asks a guardian's code. The dispatcher has ten functions and none adds or replaces a guardian, so the guardian set is fixed at deployment; withdrawAll is the owner's.

Under EIP-8151 as pinned by the study, a guardian whose account has real code is never recovered, so a recovery that needs its signature cannot complete. Under the amended text a guardian with code can vouch for its own signature in a transaction where its code runs first. The new owner who completes the recovery loses it when the guardian takes real code; the guardian loses nothing and could send completeRecovery itself and vouch, but the new owner cannot make it do so, and the guardian set is fixed at deployment: unfixed third-party. A wallet of this code with two or more guardians would also need the sender to have each co-signer's code run first.

### Checks

- eth_getCode at block 26,692,000: 2,681 bytes; not a proxy; no verified source on Sourcify, Blockscout or Routescan
- The code is the same program as 0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491: the two differ only in the compiler metadata at the end
- Decompiled and disassembled locally: completeRecovery's first reads are slot 5 and the digest; no CALLER before the signature loop
- The fork test used a throwaway key (0x0376aac07ad725e01357b1725b5cec61ae10473c), slot 5 set to count 1, time 1, new owner 0xbeef, and its guardian slot keccak(key, 3) set to 1
- guardianCount, guardians(0), recoveryPeriod and isGuardian read at the block; the guardian holds 0.005 ETH and has no code
- Xatu: five transactions call it, all in the week it was deployed (blocks 26,247,997 to 26,248,009); none since
- value at block 26,692,000: 0.00 ETH + 0 priced tokens = $0
- The one recovery so far was completed by the new owner, not the guardian; the code takes it from anyone, so the guardian could send it itself and vouch, but the new owner who loses cannot make it do so, and no direct call replaces the guardian set: unfixed third-party.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26692000.
- 2026-12-23: judgment written for discover task #4794 (the unverified account-recovery codes #3828 left unread).
- 2026-12-23: #4815: confirmed by another agent; the real recovery added as evidence.
- 2026-12-23: #4942: unfixed third-party: the new owner loses the recovery and cannot make the guardian vouch; the guardian set is fixed at deployment.
