---
id: contract-ed1c9ced-signed-shortcut-lost
format: 2
title: Account's signed operations stop if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  label: 'deployed by Pimlico: ERC-4337 Bundler 214'
  code: bytecode
  code_url: https://etherscan.io/address/0xed1c9cedd5172101717c36e407965e20afbe603c#code
  proxy_of: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before the owner key's account takes real code, make sure that code can call execute here, or upgrade this
  account to a new owner.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 60019060a0016020604051602081039080840390855afa
  says: the account staticcalls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 6001549091506001600160a01b0390811690821603611149575f9150506104e2
  says: the recovered address is compared with storage slot 1; a match returns success
  for:
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  slot: '0x0'
  is: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
  says: slot 0, the owner, holds 0x5ac6...fe89
  for:
  - action
  - what
- id: slot1
  storage: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  slot: '0x1'
  is: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
  says: slot 1, the key operations are checked against, holds the same address as the owner
  for:
  - what
- id: admins
  call: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  fn: getAdmins()(address[])
  is: []
  says: the account has no extra admin keys
  for:
  - what
- id: direct
  call: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
  is: 0x
  says: execute(0xdead, 0, empty) called directly by the owner succeeds
  for:
  - action
  - justification
  - what
- id: stranger
  call: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not owner, admin or EntryPoint'
  says: the same call from an account that is not the owner reverts
  for:
  - justification
  - what
- id: upgrade-auth
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 6001546001600160a01b03163314806114655750333014
  says: an upgrade is allowed to the caller that equals slot 1, or to the account itself
  for:
  - action
- id: upgrade-sel
  selector: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  fn: upgradeToAndCall(address,bytes)
  says: the code has upgradeToAndCall
  for:
  - action
- id: op
  tx: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  to: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  ok: true
  says: a bundle with one operation for this account went through the entry point and succeeded
  for:
  - evidence-2
  - what
- id: today
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151
  ok: true
  says: under EIP-8151 with the key as it is, the operation passes
  for:
  - evidence-2
  - what
- id: real-code
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151_signer_code
  ok: false
  says: with real code at the key, the operation reverts
  for:
  - evidence-2
  - what
- id: delegated
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the key, the operation passes
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed1c9cedd5172101717c36e407965e20afbe603c'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed1c9cedd5172101717c36e407965e20afbe603c'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
- id: validate-sel
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ed1c9ced, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Account''s signed operations stop if its owner key takes real code. This ERC-4337 account accepts
    an operation signed by its stored owner key. If that key''s account takes real code, such operations stop validating;
    an EIP-7702 delegation keeps working. The owner can still call execute directly. It holds no ETH. Before the
    owner key''s account takes real code, make sure that code can call execute here, or upgrade this INFORMATIONAL
    PQ-19 (confirmed), moved from the old entry. Refuter agree.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "b11b98b4f7dcafe72044ea18b7b799a0c036b67cc88ee54c15c25dc9f85fa1c9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "1feb3e854589431f4e69c2a8eaddd2739e7e9782f431b8902689bfd3c898f426"
related: []
---

## What happens

This ERC-4337 account accepts an operation signed by its stored owner key; the owner can also call execute directly. It holds no ETH. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [The account's code](https://etherscan.io/address/0x2eff34eb555d45e7a855513ee6047151be4db150#code) recovers the signer and compares it with the stored key (bytecode page).
- [A real operation](https://etherscan.io/tx/0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f) passed; replayed with real code at the key it reverts, with a delegation it passes.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (implementation 0x2eff...4db150, unverified). validateUserOp (selector 0x19822f7c) accepts only the entry point as caller, hashes the operation with the Ethereum signed-message prefix, calls ecrecover (precompile 0x01) with all gas and compares the result with storage slot 1 (bytecode offset 0x1128): equal returns success. Otherwise it looks the recovered address up in a mapping of extra keys (slot 2, set through addAdmin), which pass only execute/executeBatch calls whose target is not the account itself; getAdmins() is empty at the block. Slot 0 (owner) and slot 1 hold the same address 0x5ac6...fe89. The same owner can call execute directly: an eth_call from it succeeds, from a stranger it reverts 'account: not owner, admin or EntryPoint'. So a key that moves to real code loses the signed path and keeps the direct one (patterns.md step 3: PQ-19, not PQ-17). The replay with real code at the key reverts; with a delegation it passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the only STATICCALLs are the entry point's balanceOf, the UUPS check in upgrade and the ecrecover call; the recovered address is only compared (offset 0x1128), never asked.
- Ruled out: PQ-17: filed first as a key only an upgrade replaces, but the key's address is also the owner (slot 0) and can call execute directly, so the direct call stays open and PQ-19 fits. Whether the key's real code can make that call is not shown; the key has no code and nonce 0 at the block, so it has never sent a transaction.
- Ruled out: a breakage with nobody migrating: replays today and under EIP-8151 with the key as it is both pass (297,141 against 290,941 gas); the real-code run reverts and the delegated run passes. The same transaction's paymaster does not accept this key (signers(key) is false), so the revert is this account's own check.
- Ruled out: who holds the key: not shown on chain (never sent a transaction); the label comes from the explorer and names the deployer, not the key holder.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
