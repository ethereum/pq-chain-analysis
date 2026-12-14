---
id: contract-d356bc40-rotate-signer-before-migrating
format: 2
title: Vault recovery stops once the owner's stored key has real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored key's account takes real code; a recovery it signs can first move the vaults
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  code: bytecode
  code_url: https://etherscan.io/address/0xd356bc40586c60fba897383834e3b8130cf53fd7#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the agent calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: readkey
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b6000805473ffffffffffffffffffffffffffffffffffffffff1663a087a87e
  says: the recovery reads the old owner's entry with read(address) from the contract in slot 0
  for:
  - what
- id: cmp
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff161461077c57
  says: the recovered address is compared with the key from that entry, else it reverts Invalid signature
  for:
  - evidence-1
  - what
- id: hashcmp
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: '8160200151811461083057'
  says: the keccak of the two byte strings is compared with the entry's recovery hash
  for:
  - what
- id: newkey
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b8660a001610f7a56
  says: the recovery registers the new owner with the new key and hash from the call
  for:
  - justification
- id: mismatch
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614801561110e575081602001358160200151145b6102cd57
  says: an owner whose entry is already stored must pass the same key and hash, else Security data mismatch
  for:
  - notes
- id: setowner
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff811663900bf1fc
  says: for each vault the recovery calls 0x900bf1fc(new owner, new key)
  for:
  - justification
  - what
- id: rewrite
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b604080518082018252865173ffffffffffffffffffffffffffffffffffffffff908116825260e08b81013560208401908152
  says: the old owner's entry is written again with the key it read and the next hash from the call
  for:
  - notes
- id: reg
  storage: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  slot: '0x0'
  is: '0xdd721bff225477d9b6fa7ae180c501be8dff6624'
  says: slot 0 holds the registry 0xdd72...6624
  for:
  - notes
- id: regagent
  storage: '0xdd721bff225477d9b6fa7ae180c501be8dff6624'
  slot: '0x0'
  is: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  says: the registry's slot 0 holds this agent
  for:
  - notes
- id: regguard
  call: '0xdd721bff225477d9b6fa7ae180c501be8dff6624'
  data: '0xe1d4fa2f000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller must be SecurityAgent
  says: the registry refuses a write from another sender
  for:
  - notes
- id: regkey
  storage: '0xdd721bff225477d9b6fa7ae180c501be8dff6624'
  slot: '0x1006cb4450424deccde0be76a4771074274fbb12df5e02bc94e34a03288f5400'
  is: '0x317d51383c5e96ddc160e800045661716e01359f'
  says: the registry stores key 0x317d...359f for owner 0xd4a1...3dc4
  for:
  - evidence-3
  - what
- id: reghash
  storage: '0xdd721bff225477d9b6fa7ae180c501be8dff6624'
  slot: '0x1006cb4450424deccde0be76a4771074274fbb12df5e02bc94e34a03288f5401'
  is: '0x4beee16071fe13301625afae7920895685045c47248518969250e92c44d9763a'
  says: and a recovery hash for that owner
  for:
  - what
- id: keycode
  code: '0x317d51383c5e96ddc160e800045661716e01359f'
  is: empty
  says: the stored key has no code at the block
  for:
  - evidence-3
  - what
- id: vaultagent
  storage: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  slot: '0x1'
  is: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  says: vault 0x4a7a...e36b names this agent in slot 1
  for:
  - evidence-3
  - what
- id: vaultowner
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  fn: getOwner()(address)
  is: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  says: the vault's owner is 0xd4a1...3dc4
  for:
  - evidence-3
  - what
- id: agentset
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x900bf1fc000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  is: 0x
  says: the vault accepts 0x900bf1fc from this agent at the block
  for:
  - justification
- id: agentonly
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x900bf1fc000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  reverts_with: Caller must be SecurityAgent
  says: the vault refuses 0x900bf1fc from its owner
  for:
  - notes
- id: sigok
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000d4a1dec441846fcc444dcdab7122f690370a3dc4000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b00000000000000000000000000000000000000000000000000000000000000021111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041db54e2053015d61af04da506d1d58c705403ac1cdf7f45316ef7962f15b9987d5701ee347a1422e3965cbdfe4aa07a3751ed22c1d27eb244e33f7f167b2fd4971b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xdd721bff225477d9b6fa7ae180c501be8dff6624':
      stateDiff:
        '0x1006cb4450424deccde0be76a4771074274fbb12df5e02bc94e34a03288f5400': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x1006cb4450424deccde0be76a4771074274fbb12df5e02bc94e34a03288f5401': '0x52775448d69df653edbf6877861761433014544bd8871f69c9aed6eed947b46f'
  is: 0x
  says: with a test key stored and its signature on the raw hash, a recovery of the vault sent by anyone succeeds
    at the block
  for:
  - evidence-2
  - what
- id: sigother
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000d4a1dec441846fcc444dcdab7122f690370a3dc4000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b00000000000000000000000000000000000000000000000000000000000000021111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041db54e2053015d61af04da506d1d58c705403ac1cdf7f45316ef7962f15b9987d5701ee347a1422e3965cbdfe4aa07a3751ed22c1d27eb244e33f7f167b2fd4971b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000011496e76616c6964207369676e6174757265'
  says: the same recovery signed by a key other than the stored one reverts Invalid signature
  for:
  - evidence-1
  - what
- id: sigzero
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000d4a1dec441846fcc444dcdab7122f690370a3dc4000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b00000000000000000000000000000000000000000000000000000000000000021111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature from which no address is recovered reverts ECDSA: invalid signature, as a key with real code
    will'
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the agent has no ERC-1271 call
  for:
  - notes
- id: no1271b
  selector: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy one
  for:
  - notes
- id: factory
  storage: '0x41383908433a61975ed7b899ac68203a1e86bbfa'
  slot: '0x1'
  is: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  says: the vault factory 0x4138...bbfa names this agent in slot 1
  for:
  - notes
- id: sa30
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b600254604080517f69c1a712000000000000000000000000000000000000000000000000000000008152905162278d00
  says: the agent reads lastHeartbeat() from the contract in slot 2 and compares it with 30 days
  for:
  - notes
- id: hbslot
  storage: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  slot: '0x2'
  is: '0xaeb47565f56cc108d206560810f9e7266d9b2f41'
  says: slot 2 holds 0xaeb4...2f41
  for:
  - notes
- id: heartbeat
  call: '0xaeb47565f56cc108d206560810f9e7266d9b2f41'
  fn: lastHeartbeat()(uint256)
  is: 1715297699
  says: the last heartbeat is 1715297699 (2024-05-09)
  for:
  - notes
- id: ownerdisable
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0xb8428f1e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  from: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  is: 0x
  says: the vault's owner can make the agent clear that vault's second factor at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d356bc40, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified vault security agent (bytecode, so a candidate), the same shape as 0xbb386393: a recovery
    anyone may send moves a vault to a new owner and key when the old owner''s stored key signs (ECDSA, no ERC-1271)
    and its recovery secret matches. A stored key with real code can no longer recover. Live: vault 0x4a7a names
    this agent; key 0x317d has no code. Moved from signed-shortcut-lost to PQ-17: there is no direct path for the
    same act, and only a recovery replaces the key. LOW -> INFORMATIONAL, liveness. The refuter agreed. The action
    stays empty, with the author''s questions open (who holds the key; which other vaults use this agent).'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block checks establish live recovery through the stored ECDSA key, rejection of zero recovery, and signed migration to a new owner/key; no duplicate exists."
  claims: "043de42326bdfb5c90f8a34f4809d382e598cabb59775dc658218306b74041e5"
related: []
---

## What happens

This agent moves a vault to a new owner and key on a signature from the key stored for its owner, plus that owner's recovery secret. If that key's account takes real code, the recovery reverts; an EIP-7702 delegation keeps working. It is live: vault 0x4a7a…e36b's owner has a stored key without code.

## Evidence

- [The agent](https://etherscan.io/address/0xd356bc40586c60fba897383834e3b8130cf53fd7#code) reverts "ECDSA: invalid signature" when nothing is recovered, "Invalid signature" for another key.
- With a test key stored and its signature, [a recovery](https://etherscan.io/address/0xd356bc40586c60fba897383834e3b8130cf53fd7#code) of a real vault by anyone succeeds at the block.
- [Vault 0x4a7a…e36b](https://etherscan.io/address/0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b) uses this agent; the key stored for its owner, 0x317d…359f, has no code.

## Reviewer notes

### Mechanism

Function 0x9dcdf85b takes a recovery (old owner, vaults, two byte strings, new owner, new key, new owner's recovery hash, old owner's next hash) and a signature, from any sender. It requires a different new owner and reads the old owner's key and recovery hash with read(address) from the registry in slot 0, which refuses writes from other senders. OpenZeppelin ECDSA.recover runs on the recovery's hash (0xf6354aad, no message prefix) through precompile 1 with all gas. Under EIP-8151 a key whose account has real code recovers zero, and ECDSA.recover reverts "ECDSA: invalid signature" before any comparison; another signer reverts "Invalid signature". The keccak of the two byte strings must equal the stored hash. The agent then registers the new owner's key and hash when none is stored (a stored entry must match), and for each vault whose getOwner() is the old owner calls 0x900bf1fc(new owner, new key), which the vault refuses from its owner. Last it writes the old owner's entry again with the same key and the next hash. So an owner's stored key is never rewritten with another key: only a recovery that key signs moves its vaults to a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signed shortcut beside a direct call, as the row claimed: the vault refuses 0x900bf1fc from its owner, and the agent's code holds 0x900bf1fc once, in the recovery.
- Ruled out: The zkLink template of the row's old note: this code is a vault security agent with its own registry.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the agent's code.
- Ruled out: Fixed gas: the precompile gets all remaining gas.
- Ruled out: Path closed: key 0x317d…359f has no code; with a matching signature the recovery passes every other guard at the block.
- Ruled out: A signature another party already acted on: the recovery checks and uses it in the same call.
- Ruled out: Not in use: vault 0x4a7a…e36b and factory 0x4138…bbfa name this agent in slot 1; no call in the 90 days to the block.
- Ruled out: Funds locked: the vault's owner can make the agent clear the second factor, the heartbeat of slot 2 being from 2024-05-09 (30 days needed); that check is the vault's own card.

### Questions

- Who holds the stored key 0x317d51383c5e96ddc160e800045661716e01359f (no code, nonce 0) and the recovery secret of owner 0xd4a1…3dc4? Without that the card names no action.
- Which other vaults name this agent and which of their owners have a stored key? The factory's vault list needs its creation logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
