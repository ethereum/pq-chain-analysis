---
id: contract-6f0bf868-rotate-signer-before-migrating
format: 2
title: Signed claims on deposits stop if the withdraw signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account moves to real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b#code
  proxy_of: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  copies: 5
  family: 7da0a6af9a0c148bfbf7e69fee935401
  upgradeable: 'yes'
  admin: '0x46e1069908daaad0b8877fef67cf29646d39c90a'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner replace the withdraw signer key with setWithdrawSigner before that signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  fn: withdrawSigner()(address)
  is: '0xf22948f9add721006e948f2c61112e9de1d97359'
  says: the stored withdraw signer key at the block
  for:
  - what
- id: signerslot
  storage: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  slot: '0xcd'
  is: '0xf22948f9add721006e948f2c61112e9de1d97359'
  says: the key is a single stored slot value
  for:
  - notes
- id: signercode
  code: '0xf22948f9add721006e948f2c61112e9de1d97359'
  is: empty
  says: the key's account held no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xf22948f9add721006e948f2c61112e9de1d97359'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  fn: owner()(address)
  is: '0x46e1069908daaad0b8877fef67cf29646d39c90a'
  says: the key that can replace the signer
  for:
  - notes
- id: ownernonce
  nonce: '0x46e1069908daaad0b8877fef67cf29646d39c90a'
  min: 1
  says: the owner account has acted on chain
  for:
  - notes
- id: recover
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the claim path calls the ECDSA precompile with all its gas forwarded, no fixed gas
  for:
  - evidence-1
  - what
- id: siglen
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 835160410361122b
  says: the claim entry requires a 65-byte signature
  for:
  - notes
- id: prefix
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 734554485f4a435f434c41494d5f4d455353414745
  says: the claim message is hashed behind a fixed 20-byte prefix
  for:
  - notes
- id: compare
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 60cd549091506001600160a01b0380831691161461097857
  says: the recovered address is compared with the stored key in slot 0xcd
  for:
  - evidence-1
  - justification
  - what
- id: invalidsigner
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 34b73b30b634b21039b4b3b732b9
  says: a failed comparison reverts 'invalid signer'
  for:
  - what
- id: setsigner
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 60cd80546001600160a01b0319166001600160a01b0392909216919091179055
  says: setWithdrawSigner writes the stored key slot
  for:
  - action
  - justification
  - what
- id: setrevert
  call: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  fn: setWithdrawSigner(address)
  args:
  - '0xf22948f9add721006e948f2c61112e9de1d97359'
  from: '0xf22948f9add721006e948f2c61112e9de1d97359'
  reverts_with: 'Ownable: caller is not the owner'
  says: even the signer cannot replace the key; only the owner can
  for:
  - notes
- id: setok
  call: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  fn: setWithdrawSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x46e1069908daaad0b8877fef67cf29646d39c90a'
  is: 0x
  says: the live owner's call to replace the key succeeds at the block
  for:
  - action
- id: ownerwithdraw
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 61075e610bbc565b
  says: the owner-only withdraw function enters the same owner guard and needs no signature
  for:
  - what
- id: no1271
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 signature path stands beside the precompile call
  for:
  - notes
- id: claimtx
  tx: '0x4a5e8225000c13a41eea012e6f511e97ea2a0ae668b5a4d3e905e49349c9855b'
  to: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  ok: true
  says: a real signed claim paid a user USDT out of this contract
  for:
  - evidence-2
  - what
  - whose
- id: deposit
  bytecode: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  has: 23b872dd
  says: the deposit path pulls tokens from their depositor with transferFrom
  for:
  - what
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  is: 8000000
  says: the contract holds 8 USDT
  for:
  - notes
- id: implslot
  storage: '0x6f0bf86873f07898b3f3bbbcc1517cc62561e54b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x79e597102abd947b2a2415cd1660457cdc23e5a2'
  says: the implementation behind this proxy at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f0bf868, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A claim wallet whose signed-claim path recovers with ECDSA and compares against the stored withdraw
    signer (slot 0xcd), so claims revert if that key''s account takes real code until the signer is replaced; an
    EIP-7702 delegation keeps working. Correction the author found against the row: the holder cannot rotate the
    key themselves — setWithdrawSigner is owner-only (the signer''s own call reverts Ownable), so the action names
    the owner 0x46e1069908daaad0b8877fef67cf29646d39c90a (EOA, nonce 16), who can also withdraw unsigned. Nothing
    is locked either way, so the row''s LOW became INFORMATIONAL under the migration-notice rule. The refuter agreed
    after 15 checks including a live owner rotation simulation and an unsigned owner withdrawal; the card stays
    a candidate on the unverified code''s project and label. The row stands for 5 same-code addresses; the other
    4 copies hold at most 90 dollars (richest 0x498e8f865293c9e384ba16a685411d796f693773), under the copies rule,
    listed on the task for the lead.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks re-run at the block pass: the slot-0xcd key, precompile recovery compared against it, owner-only setWithdrawSigner (the signer itself is refused), and the cited claim tx calls the signed selector 0x8376742f and succeeded."
  claims: "2330ce12620b4b155c08cd5ef92e80a1282d317f95d2ba7256be7961d18bf89f"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed claim recovers with the precompile and compares with the stored signer in slot 0xcd (recover, compare, claimtx), setWithdrawSigner is owner-only and the owner is live, no ERC-1271 selector in any form is in the implementation, and the real claim and 8 USDT balance re-read at the block."
  claims: "2330ce12620b4b155c08cd5ef92e80a1282d317f95d2ba7256be7961d18bf89f"
related: []
---

## What happens

Users deposit tokens and withdraw them only with a claim signature from a stored withdraw signer key. If that key's account takes real code, claims revert until the contract's owner installs a new key. An EIP-7702 delegation still works, and the owner can withdraw directly.

## Evidence

- [Code](https://etherscan.io/address/0x79e597102abd947b2a2415cd1660457cdc23e5a2#code) recovers claim signatures with ECDSA and requires the stored withdraw signer key.
- [A real claim](https://etherscan.io/tx/0x4a5e8225000c13a41eea012e6f511e97ea2a0ae668b5a4d3e905e49349c9855b) paid a user USDT out of this contract through the signed path.

## Reviewer notes

### Mechanism

The proxy forwards every call to the implementation its EIP-1967 slot names; all state and code below run behind it. The signed claim entry (selector 0x8376742f) takes a 65-byte signature and claim fields (id, amount, token, recipient), hashes the fixed 20-byte prefix ETH_JC_CLAIM_MESSAGE with those fields, and recovers the signer with the ECDSA precompile, forwarding all its gas (no fixed gas amount). It requires the recovered address to equal the key stored in slot 0xcd (withdrawSigner) and reverts 'invalid signer' otherwise. The payout core then requires the id unused (a mapping keyed in slot 0xcc), the amount above zero and the recipient set, marks the id used, pays the token or ETH (a 2,300-gas stipend on the ETH path), raises a sequence in slot 0xcb and emits a payout event. setWithdrawSigner, behind the Ownable guard, writes slot 0xcd. withdraw, also owner-only, reaches the same payout core without any signature. At the block the owner was an EOA with 16 transactions, and the signer key an EOA that has never sent a transaction and held no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: No ERC-1271 path: the final isValidSignature selector is absent from the implementation's code, and the precompile call is its only recovery site (the scanner counted one).
- Ruled out: Nothing fails with nobody migrating: the recovery forwards all its gas, so no fixed gas amount sits in the code, and the study listed no replay for this family.
- Ruled out: The path is not closed for good: the key is set, its account held no code at the block, and the owner's call to replace it succeeded in a stateless call at the block.
- Ruled out: The key holder cannot rotate the key itself: the setter reverts for the signer's own address with the Ownable error; only the owner can replace it, so the action names the owner.
- Ruled out: The address is in use, not an unused implementation: real signed claims ran through this proxy, one of them cited; 4 more addresses run the same code and need rows of their own.
- Ruled out: Not a later-checked signature (PQ-15): the signature is checked in the same call that pays out; no party holds a claim whose check comes later on chain.
- Ruled out: A dead signer key does not lock the deposits: the owner-only withdraw function pays out without any signature; only the users' signed claim path stops.

### Questions

- Who operates the withdraw signer key, and which team runs this contract? The code is unverified and carries no explorer name tag, and the message prefix ETH_JC_CLAIM_MESSAGE did not identify a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
