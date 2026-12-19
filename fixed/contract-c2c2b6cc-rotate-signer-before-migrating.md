---
id: contract-c2c2b6cc-rotate-signer-before-migrating
format: 2
title: Payout attestor key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the attestor stop counting once its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  code: bytecode
  code_url: https://etherscan.io/address/0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbb9591396bd12e52a658801b8e0acdd598e842ba'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Owner: replace the attestor with setAttestor before the attestor''s account takes real code.'
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  has: 60015afa15610cca578051
  says: the code calls the ecrecover precompile (address 1) with all gas forwarded and reads its answer
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  has: 5b808354169116036104bd57506102ce96975061078e56
  says: the recovered address is compared with a stored address and, if equal, the code jumps to the release code
  for:
  - evidence-1
  - justification
  - what
- id: bad-attestation
  bytecode: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  has: 3130b21030ba3a32b9ba30ba34b7b7
  says: the code holds the revert text 'bad attestation' used when the comparison fails
  for:
  - what
- id: attestor-slot
  storage: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  slot: 4
  is: '0xb8461a2a89effe12919a72512b8772ca23bb490d'
  says: storage slot 4 holds the attestor address
  for:
  - evidence-1
- id: attestor-call
  call: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  fn: attestor()(address)
  is: '0xb8461a2a89effe12919a72512b8772ca23bb490d'
  says: attestor() returns that address
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  has: 5b346100f65760203660031901126100f6576100a9610607565b6100b16106d9565b81546001600160a01b0319166001600160a01b03919091169081179091557f158b4d6d4d424fd19cefeeb2dc576c7b05ce68f51e07c0e90bccfc70b23d2ecd8280a280f3
  says: setAttestor checks the owner, writes the new address into the stored slot and emits an event
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  call: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  fn: setAttestor(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: setAttestor reverts for a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-is
  call: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  fn: owner()(address)
  is: '0xbb9591396bd12e52a658801b8e0acdd598e842ba'
  says: the owner is that address
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xbb9591396bd12e52a658801b8e0acdd598e842ba'
  is: empty
  says: the owner has no code and can call setAttestor
  for:
  - evidence-2
  - justification
  - what
- id: owner-calls
  call: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  fn: setAttestor(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xbb9591396bd12e52a658801b8e0acdd598e842ba'
  is: ''
  says: setAttestor succeeds when the owner calls it
  for:
  - action
  - justification
- id: caller-path
  bytecode: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  has: 5b338552600360205260ff8686205416156102d5576102ce94955060843593604435913561078e56
  says: a caller found in the allow list jumps to the same release code without any signature
  for:
  - what
- id: caller-gate
  call: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  data: '0x6c842344000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: bridge caller not allowed
  says: that function reverts for a caller not on the list
  for:
  - what
- id: erc20
  selector: '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  fn: transfer(address,uint256)
  says: the code contains the ERC-20 transfer selector it uses to release tokens
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba'
  is: 570380
  says: the contract holds 0.57 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c2c2b6cc, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the owner can call setAttestor(newKey) before the attestor moves to real
    code; the card should say so; what-3/what-1: the contract is dormant (0 calls in 90 days, nonce-1 contract,
    0.57 USDC) and the card must state that a live owner or attestor could restart it (the card was edited after
    this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified payout contract (signed release 0x62bf2789 recovers with ecrecover, all gas forwarded,
    and requires the result to equal the attestor in slot 4, else ''bad attestation''; owner a plain account; holds
    about 0.57 USDC): INFORMATIONAL PQ-17 notice, candidate (unverified code). Refuter disagreed on two points.
    (1) Action was empty: the owner''s setAttestor is backed by three passing checks (reverts for others, owner
    has no code, succeeds from the owner), so I set the action to the owner replacing the attestor before its account
    takes real code; who holds the attestor key stays unknown (needs event logs), as the card says nowhere. (2)
    Dormancy not stated: header shows 0 transactions in 90 days (same call as on ccdea297). Allow-listed callers
    release without a signature (owner-set list, members unread): a different party from the attestor, so PQ-17
    not PQ-19; the card says so. whose left empty.'
related: []
---

## What happens

Releases ERC-20 tokens when a key stored as the attestor signs with ECDSA. If the attestor's account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key, and allowed callers skip the signature. It holds about 0.57 USDC.

## Evidence

- [Contract code](https://etherscan.io/address/0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba#code) recovers the signer with the ecrecover precompile and compares it with the attestor stored in slot 4.
- [setAttestor](https://etherscan.io/address/0xc2c2b6ccf519063d9f1b40b8a2b92b95f05a4fba#code) replaces the attestor and reverts for every caller but the owner, an account with no code.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (disassembled; also run on a local fork of the pinned block with a dummy signature, which reached the recovery and the slot-4 comparison and reverted 'bad attestation'). The signed-release function (selector 0x62bf2789) rejects an expired deadline, hashes the fields with this address and the chain id, recovers with the ecrecover precompile (all gas forwarded) and requires the result to equal storage slot 4, the attestor, else reverts 'bad attestation'. It then jumps to the shared release code (0x078e), which marks the id used and sends ERC-20 transfers. A second function (0x6c842344) jumps to the same release code without a signature when the caller is on an owner-set allow list (mapping, slot 3), else reverts 'bridge caller not allowed'. setAttestor (0xf5770b1f) is owner-only and writes slot 4. Owner and attestor are accounts with no code and nonce 0 (never sent a transaction), so presumed live. The dossier shows no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas, so the change alone breaks nothing here.
- Ruled out: the attestor already holding real code: it has no code and nonce 0 at the block.
- Ruled out: a direct path: callers on the allow list release without a signature, so the contract keeps a route while the owner replaces the key; the list's members were not read (needs event logs).

### Questions

- Who holds the attestor key, and which callers are on the allow list? Both need event logs (the allow-list event, topic 0x3fbf09f2533b5490365f6d8eb7f4d4aff42ac5e22b224f26ba98d0e5dcca980e, and the attestor-updated event, topic 0x158b4d6d4d424fd19cefeeb2dc576c7b05ce68f51e07c0e90bccfc70b23d2ecd). Until then the action is left empty and the project is unknown.
- The contract has had no call in the 90 days before the block (from the dossier) and holds dust: is it still in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
