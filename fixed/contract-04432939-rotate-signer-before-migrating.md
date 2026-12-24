---
id: contract-04432939-rotate-signer-before-migrating
format: 2
title: Safe policy guard refuses owner signatures once their accounts take code
status: candidate
severity: INFORMATIONAL
justification: Fails only once a Safe owner's account takes real code; the owner can replace that key in the Safe
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  code: bytecode
  code_url: https://etherscan.io/address/0x04432939e6b0951c92e2c962a33869e03f83b741#code
  copies: 1
  upgradeable: 'no'
  admin: '0x951642bfefdff579617f7cb9d16fc59aa44831d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace this owner key in the Safe before its account takes real code, or keep the account on an EIP-7702
  delegation.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  has: 60015afa
  says: both signed functions recover with the precompile and forward all their gas to it
  for:
  - evidence-2
- id: exitfn
  bytecode: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  has: 63ca1d6ea0
  says: the runtime code holds the exit function's selector
  for:
  - notes
- id: wlfn
  bytecode: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  has: 6334d7d786
  says: the runtime code holds the whitelist function's selector
  for:
  - notes
- id: isowner-const
  bytecode: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  has: 6317aa5fb7
  says: both signed functions hold the Safe's isOwner(address) selector doubled and shift it back for the check
    call
  for:
  - evidence-2
- id: opskey-const
  bytecode: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  has: 41684720c057237ce49af297a3387dbcd0a318fa
  says: both signed functions hold this address as a constant that their recovery check compares against
  for:
  - what
- id: owners
  call: '0x5fc5f11de7dd1fc23160a297520061fe0f1847f9'
  data: '0xa0e67e2b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000041684720c057237ce49af297a3387dbcd0a318fa0000000000000000000000002e9abe5d768bd3f7bb8f94f0b238ef76e9a289b3'
  says: the account's owner list is the guard's hardcoded key and the user's key
  for:
  - action
  - what
- id: signereoa
  code: '0x2e9abe5d768bd3f7bb8f94f0b238ef76e9a289b3'
  is: empty
  says: the owner key's account holds no code at the block
  for:
  - justification
  - what
- id: swapowner
  bytecode: '0xedd160febbd92e350d4d398fb636302fccd67c7e'
  has: 63e318b52b
  says: the account's wallet code contains swapOwner(address,address,address), the owners' way to replace a key
  for:
  - action
- id: exitnonce
  call: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  data: '0x6d518e920000000000000000000000005fc5f11de7dd1fc23160a297520061fe0f1847f9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the account''s exit counter is one: the exit flow recorded state'
  for:
  - what
- id: exitwindow
  storage: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  slot: '0x7211d2828f5f1c47c67639da63372484877e4eef304062078ae31fdc82c99712'
  is: '0x000000000000000000000000000000000000000000000000000000006a82d3d7'
  says: the stored exit window for the account is a timestamp long past at the block
  for:
  - notes
- id: allow
  call: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  data: '0xf1ca07530000000000000000000000005fc5f11de7dd1fc23160a297520061fe0f1847f90000000000000000000000009a760aa1fe631fd9ac0aee0965736121c7c132cc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the whitelist flow's allow flag for the account and its target is set
  for:
  - what
- id: exitlog
  logs: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  topic: '0x3cafcb1f6e5a91ea8988692200facb7474c941ee27a019ea2f93ff75dc26bef5'
  from: 25773798
  to: 25773798
  has: 2e9abe5d768bd3f7bb8f94f0b238ef76e9a289b3
  says: the guard logged the account's exit window with the owner's address in it
  for:
  - evidence-1
  - what
- id: exittx
  tx: '0x807f2189fae55b050c3aa921013e2fb54049bb3510444c29e31579f301431fd9'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the exit flow ran inside a 4337 user operation from the account
  for:
  - evidence-1
- id: replay-ok
  call: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  data: '0xca1d6ea00000000000000000000000005fc5f11de7dd1fc23160a297520061fe0f1847f9000000000000000000000000000000000000000000000000000000006a82d2a0000000000000000000000000000000000000000000000000000000000000001caebc7ee97b58d04f542ba755a7e5a0cf17b353b05db42b64432485074d2a1a0842df340c7abd5c2ff06af841f6c404f83a1553ac80731ac3510457945ecf78b4'
  from: '0x5fc5f11de7dd1fc23160a297520061fe0f1847f9'
  at: 25773797
  is: 0x
  says: the exact signed exit passes against the state before its transaction
  for:
  - evidence-2
- id: replay-tampered
  call: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  data: '0xca1d6ea00000000000000000000000005fc5f11de7dd1fc23160a297520061fe0f1847f9000000000000000000000000000000000000000000000000000000006a82d2a1000000000000000000000000000000000000000000000000000000000000001caebc7ee97b58d04f542ba755a7e5a0cf17b353b05db42b64432485074d2a1a0842df340c7abd5c2ff06af841f6c404f83a1553ac80731ac3510457945ecf78b4'
  from: '0x5fc5f11de7dd1fc23160a297520061fe0f1847f9'
  at: 25773797
  reverts_with: '0x5cd5d233'
  says: changing one signed word sends the recovery to a non-owner and the guard refuses it with its refusal error
  for:
  - evidence-2
  - justification
  - what
- id: replay-open
  call: '0x04432939e6b0951c92e2c962a33869e03f83b741'
  data: '0xca1d6ea00000000000000000000000005fc5f11de7dd1fc23160a297520061fe0f1847f9000000000000000000000000000000000000000000000000000000006a82d2a0000000000000000000000000000000000000000000000000000000000000001caebc7ee97b58d04f542ba755a7e5a0cf17b353b05db42b64432485074d2a1a0842df340c7abd5c2ff06af841f6c404f83a1553ac80731ac3510457945ecf78b4'
  from: '0x0000000000000000000000000000000000049d21'
  at: 25773797
  is: 0x
  says: the same signed exit from an unrelated sender also passes; the signature, not the sender, decides
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04432939, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Safe policy guard, unverified code established by executed replays at the block: its two signed
    policy functions (exit and whitelist) recover the signature with the precompile, refuse the zero address and
    the guard''s own hardcoded key, require isOwner(recovered) on the calling Safe, then open a timestamp-plus-1200-seconds
    exit window or set an allow flag. PQ-17, INFORMATIONAL migration notice, covered (no unfixed) - the entry imposes
    no sender constraint (the refuter re-ran the exact signed exit from an unrelated sender), so the owner''s wallet
    can vouch first and the recovery forwards all remaining gas; the card carries no unfixed reason and waits for
    the lead''s sweep to move it to fixed/. The census''s mechanism confirmed end to end: the real signed exit passes
    pre-flow and changing one signed word reverts. The card names the Safe it serves and leaves the operating team,
    other Safes using this guard, and the Safe''s 4337 entry execution as its open questions; its guard slot points
    at a module address, which no sentence contradicts.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The executed replays (exact exit passes, one word changed reverts, unrelated sender passes) and the isOwner check settle the card; the covered reading follows from the sender-independent entry."
  claims: "51d37397686a86b1725fd355e453e5ffab384361d3c4b5e387deb2da01c62737"
related: []
---

## What happens

This guard holds a Safe's spending policy, driven by owner signatures. The signature must recover to a listed owner; the guard's own hardcoded key is refused despite being one. Once an owner's account takes real code, recovery returns zero and the guard refuses it; an EIP-7702 delegation works.

## Evidence

- [The exit flow](https://etherscan.io/tx/0x807f2189fae55b050c3aa921013e2fb54049bb3510444c29e31579f301431fd9) ran inside a user operation from the account, and the guard logged the owner's address with it.
- [The guard's code](https://etherscan.io/address/0x04432939e6b0951c92e2c962a33869e03f83b741#code) recovers each signature with the precompile and asks the calling Safe whether the recovered address is one of its owners.

## Reviewer notes

### Mechanism

Two signed functions carry the policy: exit and whitelist. Each takes the Safe, a deadline and a signature; the whitelist also takes the target. Each requires the deadline to be ahead, reads that Safe's counter, hashes its own domain string (BP2-EXIT-V7 or BP2-WL-V7) with the chain id, the guard, the Safe, the counter, the target and the deadline, wraps the hash in the personal-sign prefix and recovers the signature with the precompile, forwarding all gas. Each refuses a zero recovery and refuses the hardcoded key, which is also an owner of the one account seen here. Each then calls isOwner(recovered) on the calling Safe and requires true; that selector sits in the code doubled and is shifted back at the call. The exit function then adds one to the Safe's exit counter and stores an exit window of timestamp plus 1200 seconds; the whitelist function sets the Safe's allow flag for the target and bumps its own counter. A replay of the exact signed exit passes against the state before its transaction; changing one signed word reverts with the refusal error; the same call from an unrelated sender also passes, so the signature, not the sender, decides. Under the amended change the owner's wallet can vouch for its signature when a transaction calls it first, which its holder can arrange because the entry does not check the sender; the standard bundler operation alone does not call it. The guard's owner can also set allow flags and per-selector rules directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the guard's only call into the Safe is isOwner(address); the signed functions never ask the Safe to check a signature.
- Ruled out: A fixed gas amount on the recovery: both recoveries forward all their gas to the precompile, so the change's higher price does not break them.
- Ruled out: An empty recovery taken as a match: the code refuses a zero recovery, and a replay with a tampered signature reverts with the guard's refusal error.
- Ruled out: A signer key stored in the guard itself: the guard keeps no signer and asks the calling Safe's owner list live.
- Ruled out: Other copies of this code: the row names this address alone.

### Questions

- Which team runs this guard: the code is unverified and no explorer page names an operator; its owner address configures it.
- Whether more Safes use this guard: the flows and the guard's state name one account (0x5fc5f11de7dd1fc23160a297520061fe0f1847f9); the reader can read this guard's logs for others.
- How that account's 4337 entry executes: its module side is outside this card and was not resolved here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
