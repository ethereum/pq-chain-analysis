---
id: contract-c8b7d105-fixed-signer
format: 2
title: Paymaster stops sponsoring once its fixed signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the signer is fixed in the code with
  no setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  code: bytecode
  code_url: https://etherscan.io/address/0xc8b7d105b4e4ab8337c617249fed817861fe0851#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9289c9f97a90cfc40b639dc06c5867b76c0ce8da'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a paymaster with a new signer, and withdraw this deposit with the owner key, before the signer account
  takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  fn: verifyingSigner()(address)
  is: '0x9289c9f97a90cfc40b639dc06c5867b76c0ce8da'
  says: verifyingSigner() returns 0x9289c9f9...
  for:
  - what
- id: const
  bytecode: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  has: 7f0000000000000000000000009289c9f97a90cfc40b639dc06c5867b76c0ce8da
  says: the signer is pushed as a constant (immutable) in the runtime code
  for:
  - action
  - evidence-1
  - justification
- id: ecdsa
  bytecode: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  has: 63f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error, so it recovers with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: sel-validate
  bytecode: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  has: 6352b7512c
  says: the code has validatePaymasterUserOp for EntryPoint v0.7
  for:
  - what
- id: exec
  call: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b5c8b7d105b4e4ab8337c617249fed817861fe0851000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: called by EntryPoint v0.7 with a signature from another key, validatePaymasterUserOp runs and returns validation
    data 1 (signature failed)
  for:
  - what
- id: no-pause
  selector: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: signer-eoa
  code: '0x9289c9f97a90cfc40b639dc06c5867b76c0ce8da'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  is: '1958144208227246'
  says: the paymaster has 0.00196 ETH deposited at EntryPoint v0.7
  for:
  - what
  - whose
- id: owner
  storage: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  slot: '0x0'
  is: '0x0000000000000000000000009289c9f97a90cfc40b639dc06c5867b76c0ce8da'
  says: slot 0 holds the owner, the same account as the signer
  for:
  - action
  - what
  - whose
- id: owner-eoa
  nonce: '0x9289c9f97a90cfc40b639dc06c5867b76c0ce8da'
  min: 376
  says: the owner is a plain account that has sent transactions
  for:
  - action
- id: owner-only
  call: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  data: '0x205c2878000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: withdrawTo reverts for an address other than the owner
  for:
  - action
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: no-set-verifying-signer
  selector: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function in the code
  for:
  - notes
- id: no-set-signer
  selector: '0xc8b7d105b4e4ab8337c617249fed817861fe0851'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8b7d105, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Migration notice (PQ-17, moved from fixed-signer): the EntryPoint v0.7 paymaster sponsors operations
    only on an ECDSA signature from a signer fixed in its code, no setter, no ERC-1271; the remedy is a new deployment
    (patterns.md step 3). Live: deposit about 0.002 ETH, no pause. INFORMATIONAL, candidate (partly decompiled);
    refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed signer recovered by ECDSA, no setter, no 1271; PQ-17 via patterns step 3 (fixed key, new deployment); step 6: live, deposit set, no pause"
  claims: "98933f456e1bfe0a344848a2c41d80efbbdd09939639725a8ae1b77977bb5fed"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "d9de3a41f978bdaea133a5fe476a674af9e0bf12d3db4d426c6421e7d34d556e"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer is an immutable/constant with no setter: no-set-verifying-signer and no-set-signer are absent (ok); only a new deployment replaces it; validation runs in the bundler, so no-vouch holds"
  claims: "276efb01651bd8e17de6d905579830b11e3ee8d3bee34ca56d22ec72701058a7"
related: []
---

## What happens

This ERC-4337 paymaster pays for user operations that one fixed signer approves with ECDSA, from a 0.002 ETH EntryPoint deposit; nothing pauses it. The signer, also the owner, is a plain account. Once it takes real code, no operation is sponsored; no vouch can be set in the bundler's validation.

## Evidence

- The [runtime code](https://etherscan.io/address/0xc8b7d105b4e4ab8337c617249fed817861fe0851#code) holds the signer as a constant, uses OpenZeppelin ECDSA errors and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) reverts 'Sender not EntryPoint' unless EntryPoint v0.7 calls it. It reads validUntil/validAfter and a 65-byte signature from paymasterAndData, hashes the operation (getHash 0x94d4ad60), recovers the signer with OpenZeppelin ECDSA (precompile call forwards all gas) and returns validation data with the failure bit set when the result differs from verifyingSigner, an immutable (PUSH32 of 0x9289c9f9...) in the runtime code. A call from EntryPoint at the block with a signature by another key returns validation data 1 (failed), so the path runs. Guards at the block: only the EntryPoint caller check and the per-signature time window the signer chooses; no pause, no cap, no counter; the EntryPoint deposit is 1958144208227246 wei, so sponsorship is live. The only state the code writes is the owner slot 0 (transferOwnership 0xf2fde38b, renounceOwnership 0x715018a6). Owner-only: withdrawTo (0x205c2878), addStake, unlockStake, withdrawStake. The owner and the signer are the same plain account, nonce 376; owner functions check msg.sender, so the owner can still withdraw after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a setter for the signer: it is a PUSH32 immutable; setVerifyingSigner (0xf5cba98c) and setSigner (0x6c19e783) are absent, and the decompiled functions write only the owner slot.
- Ruled out: a pause: pause() and paused() selectors are absent.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so EIP-8151's price does not break it by itself.
- Ruled out: the copy filed as contract-e4edf643-fixed-signer runs other code (another signer and owner); this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: stays no-vouch under the census ruling of #5704: key fixed in code, no direct-call setter behind an owner check.
