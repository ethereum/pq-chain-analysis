---
id: verifyingpaymaster-5422aad8-fixed-signer
format: 2
title: Wallets lose this gas sponsor once its fixed signing key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each sponsored operation needs one fixed key's signature; with real code there, none passes and no
  function replaces it.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-23
block: 26690000
contract:
  address: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5422aad835d97f1e919fc2ae16bd612f272df537#code
  proxy_of: null
  copies: 27
  family: c24b5a05c34850eed31fc7c31f4a893f
  upgradeable: 'no'
  admin: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy a paymaster with a new key and move the deposit
  there with withdrawTo.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Copy rules hold: parent's rating, pattern, no-vouch and judgment; code = parent's but two immutables (same-code, same-code-twin); signer immutable; take/take-other and gate run here."
  claims: "2ddf111b1e37ccc084c2d866ffa4ed84cd4bb7ac036bdb28b019a1b02794e53f"
related:
- paypangeapaymaster-3f20c692-fixed-signer
unfixed: no-vouch
checks:
- id: signer
  call: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  fn: verifyingSigner()(address)
  is: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-1
  - justification
  - action
- id: recover
  source: "0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d"
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the signer the paymaster recovers must be that key; another one reports a failed signature
  for:
  - what
  - justification
- id: constant
  source: "0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d"
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the key is an immutable of the code
  for:
  - evidence-1
  - justification
  - action
- id: ctor
  source: "0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d"
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-1
  - justification
- id: gate
  source: "0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d"
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  line: 149
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
- id: sponsored
  tx: '0x50e0d01b15546f54a27eb61e267e9b3581b6e2aba3c483fa3c23561742ffe623'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
- id: tampered
  call: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e35b2bba6bcf0a6cc301555e34665c599d5f1e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000927c00000000000000000000000000000eb38000000000000000000000000000000000000000000000000000000000000f12400000000000000000000000044c7656e0000000000000000000000006283b6310000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000054000000000000000000000000000000000000000000000000000000000000000580d117b68a7d440762222ab15a183bd6cfb6cf7575fbfb9cf000000000000000000000000d770d4aec280b140741ee2e10bc5125da9bddc3770f37eb95b19569ba3af505f9e4758ddf21f30c602f9a04c2222961a107a755f0000000000000000000000000000000000000000000000000000000000000000000000000000028447e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000ecbc06bd5e6ecebed60196e469b7559ffc58447900000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000182ce7fe556624dff75fd2563678ac1c642f629e00000000000000000000000000000000000000000000000000000000000f3a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b55422aad835d97f1e919fc2ae16bd612f272df537000000000000000000000000000186a00000000000000000000000000000c350000000000000000000000000000000000000000000000000000000006a2156ac000000000000000000000000000000000000000000000000000000006a2152ec47987292f430f1d43d29f02dc463a8d38791c69077092dddd40eeed999181dab05e9cc257b8e6bb04ff7e522d0274c1862e13d1d3049a05046e350934aa45aff1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 25243426
  is: '0x000000000000000000000000000000000000000000000000000000000000004000006a2152ec00006a2156ac00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed
    signature
  for:
  - what
  - justification
- id: take
  call: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  data: '0x205c2878000000000000000000000000ecbc06bd5e6ecebed60196e469b7559ffc584479000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
- id: take-other
  call: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  data: '0x205c2878000000000000000000000000ecbc06bd5e6ecebed60196e469b7559ffc584479000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0x118cdaa7'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can
  for:
  - whose
- id: owner
  call: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  fn: owner()(address)
  is: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  says: its owner
  for:
  - action
- id: no-1271
  bytecode: '0x5422aad835d97f1e919fc2ae16bd612f272df537'
  has: 1626ba7e
  absent: true
  says: the code never asks the key for an ERC-1271 answer
  for:
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000005422aad835d97f1e919fc2ae16bd612f272df5370000000000000000000000000000000000000000000000000000000000000134000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009a4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000000033"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x669ca0e57a9e005a59f98958dc099c73a7ee9c290f6af6b75945f80512850fd7"
  says: "this contract's code, its 2 immutable words and metadata zeroed, hashes to this"
  for: [action, evidence-1, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000003f20c6921abd5b6c4a42bb9f44c6a70efa34558d0000000000000000000000000000000000000000000000000000000000000134000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009a4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000000033"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x669ca0e57a9e005a59f98958dc099c73a7ee9c290f6af6b75945f80512850fd7"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, justification, what]
- id: made-by
  tx: "0xa511332f9d0080ed33b6d8c5a1049c963ec9479f5cad7b1cff62114a43dedb9a"
  to: "0x4e59b44847b379578588920ca78fbf26c0b4956c"
  ok: true
  says: "0xc0ae3762 deployed this paymaster"
  for: [whose, notes]
- id: paid-in
  tx: "0x970e79056c7403145e15e6cbf9a66826b2cfcbf0e9f7ba34a3ed1ddb64751940"
  to: "0x5422aad835d97f1e919fc2ae16bd612f272df537"
  ok: true
  says: "0xc0ae3762, who deployed it, also paid in its first deposit"
  for: [whose, notes]
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- The [source](https://etherscan.io/address/0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d#code), verified for a contract with the same code, keeps the key as a constant, [0xecbc…4479](https://etherscan.io/address/0xecbc06bd5e6ecebed60196e469b7559ffc584479), and no function sets another.

## Reviewer notes

### Mechanism

Only the EntryPoint can call the validation (`gate`). It takes a signature from the operation's paymaster data, recovers the signer with ECDSA and compares it with `verifyingSigner`; any other signer reports a failed signature (`recover`, `tampered`). That key is an immutable the constructor sets (`constant`, `ctor`), and nothing asks the key for an ERC-1271 answer (`no-1271`). The check runs in the validation phase of handleOps, which a bundler sends, so the key's own code can't have run first: no-vouch. The owner can only take the deposit out, by a direct call (`take`). The card paypangeapaymaster-3f20c692-fixed-signer, another build of the same paymaster, gives the full path and the same judgment.

### Checks

- Etherscan has no source verified at 0x5422aad835d97f1e919fc2ae16bd612f272df537 itself on Ethereum. Its code is that of 0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d but for two immutable words and the metadata (`same-code`, `same-code-twin`), so the source lines are read there.
- Every other check of the card paypangeapaymaster-3f20c692-fixed-signer was asked here at block 26,690,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (signer, owner) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check real and what rests on it (evidence-1, notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000004000006a21.
- Left out here: check deposit and what rests on it (evidence-3, notes), because it gives FAIL: 100000000000000000.
- Left out with those parts: check signer-code.
- Whose money: 0xc0ae3762, the account that deployed the paymaster, paid in its first deposit.

### History

- 2026-12-24: first written by tools/copies.py from paypangeapaymaster-3f20c692-fixed-signer.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
- 2026-12-27: a card of its own (#5760): paypangeapaymaster-3f20c692-fixed-signer is verified at its own address and this one isn't, so it can't repeat that card's facts. Still to be confirmed by a reader.
- 2026-12-30: `whose: operator` shown from who paid in: the account that deployed the paymaster.
