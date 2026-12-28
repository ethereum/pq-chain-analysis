---
id: contract-ff61f755-rotate-signer-before-migrating
format: 2
title: Factory stops deploying if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can name a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  code: bytecode
  code_url: https://etherscan.io/address/0xff61f7551c8117e623de56cf65f972a61bcd38f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x039a8df29012d218396695830fe2875ee8a09647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Name a new signer key with the owner's signer setter before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 6020600160805f60015afa5191503d62000b1a57638baa579f
  says: the signature is recovered through the precompile with all remaining gas, and an empty result reverts
  for:
  - what
- id: compare
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 5f546001600160a01b03908116911614620006d957604051638baa579f
  says: the recovered address is compared with the address in slot 0, and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  slot: '0x0'
  is: '0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647'
  says: the stored signer is 0x039a8df2...
  for:
  - evidence-1
  - what
- id: signer-getter
  call: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  data: '0x64039dc1'
  is: '0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647'
  says: the signer getter returns 0x039a8df2..., not the sender of the cited transaction
  for:
  - evidence-2
- id: create
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 5b604051809103905ff08015801562000842573d5f803e3d5ffd
  says: the deploy path creates a new contract with CREATE and reverts if creation fails
  for:
  - what
- id: setter-sel
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 636ef6fc5c
  says: the code has the signer setter 0x6ef6fc5c in its dispatcher
  for:
  - action
  - justification
- id: setter
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 5b620005ed620009ae565b6001
  says: the signer setter first runs the owner check
  for:
  - action
  - evidence-1
  - justification
- id: setter-write
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 5b5f80546001600160a01b038381166001600160a01b0319831681178455
  says: the signer setter writes the new address into slot 0
  for:
  - action
  - evidence-1
  - justification
- id: only-owner
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 638b78c6d81954331462000679576382b429005f526004601cfd
  says: the owner check compares the caller with the stored owner and reverts Unauthorized otherwise
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  fn: owner()(address)
  is: '0x039a8df29012d218396695830fe2875ee8a09647'
  says: the owner is 0x039a8df2..., the same account as the signer
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x039a8df29012d218396695830fe2875ee8a09647'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: tx-1
  tx: '0xdbb09ee2d5d37027324167b7af583895dd355af7e7fce4d6f17d519101cc06de'
  to: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  ok: true
  says: a signed deployment succeeded at block 26,340,836
  for:
  - evidence-2
  - what
- id: tx-2
  tx: '0x9568f7f95257261534f9b21883fca412c8a4a1b4e670c19bdb1f88feeecd7cb2'
  to: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  ok: true
  says: a signed deployment succeeded at block 26,407,238, 2026-11-13
  for:
  - what
- id: registry-call
  call: '0x667ec7a1f566f522d73144fb096b1dd0691ccd90'
  data: '0xdd27b8b1000000000000000000000000ff61f7551c8117e623de56cf65f972a61bcd38f6'
  from: '0xff61f7551c8117e623de56cf65f972a61bcd38f6'
  is: '0x0000000000000000000000001cffa02621f12d22c2e1454af035bb53db0b6fe1'
  says: the external call the deploy path makes does not revert at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-ff61f755, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; factory deploys only with an ECDSA signature from the signer in
    slot 0, which the live owner (the same account) can replace via 0x6ef6fc5c. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovery vs slot-0 signer before CREATE, owner setter; live: signer code-less, used November 2026"
  claims: "b792ea80b036e345c842eac882860f96db7b05f1d3894bb02996dc39f821ccae"
related: []
---

## What happens

This factory deploys a contract for a caller only with a signature from its stored signer, recovered with ECDSA. If the signer's account moves to real code, every deployment reverts; an EIP-7702 delegation keeps working. Its signer has no code at the block, and it was last used in November 2026.

## Evidence

- The [code](https://etherscan.io/address/0xff61f7551c8117e623de56cf65f972a61bcd38f6#code) compares the recovered address with the stored signer, which the owner can replace.
- A caller other than the signer deployed through it in [this transaction](https://etherscan.io/tx/0xdbb09ee2d5d37027324167b7af583895dd355af7e7fce4d6f17d519101cc06de).

## Reviewer notes

### Mechanism

Unverified code. The three signed entry points (0x64345e85, 0x444a26dd, 0xcc0d2364) reach one check: it builds an EIP-712 digest with a per-caller nonce (mapping at slot 1), recovers it through the precompile with all remaining gas (reverts InvalidSignature when nothing comes back), compares the result with the address in slot 0 (read by 0x64039dc1) and reverts InvalidSignature on a mismatch, then bumps the caller's nonce. The deploy path then calls the immutable 0x667ec7a1... (dd27b8b1), CREATEs the child and configures it. 0x6ef6fc5c is guarded by the Solady owner check (owner slot ~0x8b78c6d8 == CALLER), rejects zero, writes slot 0 and logs the change. At the block the signer and the owner are the same EOA 0x039a8df2..., with no code, so the path is live: the latest deployments succeeded at blocks 26,340,836 and 26,407,238. Because the owner check uses CALLER, the owner can still replace the signer after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is anywhere in the code.
- Ruled out: a direct deploy without a signature: every deploy entry point passes through the one recovery check; the owner functions only set the signer and ownership.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes GAS, all remaining gas.
- Ruled out: the guard in the external call to 0x667ec7a1... (dd27b8b1) at the block: called from this factory it returns an address, it does not revert.
- Ruled out: the contracts it deploys carry their own code (embedded init code with a second precompile call); they are separate addresses and not judged here.
- Ruled out: it holds nothing at the block (no ETH, no priced token), so whose value is at stake is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed call was the calldata of the deploy path's external read (data 0xdd27b8b1 at registry 0x667ec7a1...), not a setter; the actual signer setter, 0x6ef6fc5c, requires the caller to be the stored owner (checks setter, only-owner). Holds.
