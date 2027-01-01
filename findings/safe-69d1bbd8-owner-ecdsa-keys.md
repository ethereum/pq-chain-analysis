---
id: safe-69d1bbd8-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: EOA owners approve with secp256k1; owners can swap them for post-quantum signer contracts, so MEDIUM.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69d1bbd881817795811e3e2973716ddc98bfe9b2'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Replace each owner with a post-quantum signer contract via swapOwner, and remove the AllowanceModule's delegate."
evidence_level: source
checks:
- id: c1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign-style owner signatures are verified with ecrecover.
  for:
  - what
- id: c2
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Standard owner signatures are verified with ecrecover.
  for:
  - evidence-1
  - justification
  - what
- id: gs026
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  line: 331
  says: Recovered signer must be a current owner.
  for:
  - evidence-2
  - what
- id: v0
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  line: 315
  says: Contract owners are verified through their own isValidSignature.
  for:
  - action
  - evidence-3
  - justification
- id: threshold
  call: '0x69d1bbd881817795811e3e2973716ddc98bfe9b2'
  fn: getThreshold()(uint256)
  args: []
  is: '1'
  says: the Safe runs a transaction on one owner approval
  for:
  - what
  - notes
- id: singleton
  storage: "0x69d1bbd881817795811e3e2973716ddc98bfe9b2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy's singleton, read from slot 0, is 0x41675c09, Safe 1.4.1 and not its L2 build"
  for: [notes, proxy_of]
- id: version
  call: "0x69d1bbd881817795811e3e2973716ddc98bfe9b2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe answers version 1.4.1"
  for: [notes]
- id: owners
  call: "0x69d1bbd881817795811e3e2973716ddc98bfe9b2"
  fn: "getOwners()(address[])"
  is: ["0x66e2a637cc99dd0bfe1922a77cf747de727836b0", "0x947fd96e803d6ab91f9621547cedc5f7c2840688"]
  says: "its two owners"
  for: [what, notes]
- id: owner-1-key
  code: "0x66e2a637cc99dd0bfe1922a77cf747de727836b0"
  is: empty
  says: "this owner has no code: it signs with an ECDSA key"
  for: [what, notes]
- id: owner-2-key
  code: "0x947fd96e803d6ab91f9621547cedc5f7c2840688"
  is: empty
  says: "this owner has no code: it signs with an ECDSA key"
  for: [what, notes]
- id: no-guard
  storage: "0x69d1bbd881817795811e3e2973716ddc98bfe9b2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the transaction guard slot is empty"
  for: [notes]
- id: modules
  call: "0x69d1bbd881817795811e3e2973716ddc98bfe9b2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: Safe's allowance module 0xcfbfac74"
  for: [notes]
- id: module-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x69d1bbd881817795811e3e2973716ddc98bfe9b2", "0", "20"]
  is: [["0x66e2a637cc99dd0bfe1922a77cf747de727836b0"], 0]
  says: "its only delegate for this Safe is the owner 0x66e2a637, so it adds no key beyond the owners"
  for: [notes]
- id: delegate-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x69d1bbd881817795811e3e2973716ddc98bfe9b2", "0x66e2a637cc99dd0bfe1922a77cf747de727836b0", "0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9"]
  is: ["2000000000000000000000000", "0", "43200", "29913671", "2"]
  says: "delegate 0x66e2a637 may take 2,000,000 sENA every 30 days"
  for: [action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "648f8c6da12fc0f851b7c39ae76b5fd2964e4420daa6149997111ac97f5c5930"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: singleton 0x41675c09 (Safe 1.4.1) from slot 0, two owners with no code and one approval needed, empty guard slot, and the allowance module's only delegate is an owner; contract owners are checked by ERC-1271, so owners can swap in post-quantum signers: MEDIUM."
  claims: "29b17e90a00b721c2f1787e074bb71ab5d3cde0cf00466a0b6a727bf92a8b1ed"
- who: "skylenet:T-01a2d197-d46a-762c-bbf4-9c0a90add90e, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: one of two plain ECDSA owners runs the Safe, and the allowance module's delegate keeps a 2,000,000 sENA limit every 30 days after an owner swap."
  claims: "832e2c883f1164ac75bf2d263aa5719a634e6b59aaaef354896097a601e0944a"
related: []
---

## What happens

This Safe executes transactions once enough owners approve, and an EOA owner approves with an ECDSA signature checked by ecrecover. A quantum attacker who recovers enough owner keys could approve any transaction from this Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers an owner from a signature with ecrecover over the transaction hash.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts the recovered address if it is a Safe owner.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) also accepts contract owners through isValidSignature.

## Reviewer notes

### Mechanism

Safe.checkNSignatures (Safe.sol lines 286-333) walks threshold-many signature slots. For v > 30 it calls ecrecover on the eth_sign-prefixed hash (line 325); otherwise ecrecover(dataHash, v, r, s) (line 329). Line 331 requires the recovered address to be an owner in ascending order. An attacker who derives threshold-many EOA owner private keys from their public keys can produce valid signatures and run execTransaction, including transfers, swapOwner or singleton changes. Contract owners use v == 0 and isValidSignature (line 315), which allows migrating seats to post-quantum signer contracts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard is set on any tracked Safe.
- Read at block 26,438,999: the singleton in slot 0 is 0x41675c09 (Safe 1.4.1, not the L2 build); two owners, all plain keys, one of them needed; the guard slot is empty. One module is enabled, Safe's allowance module 0xcfbfac74; its only delegate here is an owner, so it adds no key. But it stays a delegate when he is replaced as an owner, and may send 2,000,000 sENA every 30 days (the Safe holds none at the block).
- `whose` is empty: the Safe holds nothing at the block, and no reading of who paid in backs a value. The positions scan of #6709 finds no protocol position either.
- `contract.project` is empty: the team that has to act is the key holders, and no check names them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: project: safe removed and the unbacked whose emptied (#6921's ruling, #6978); singleton, owners, guard and modules checked.
- 2027-01-01: the action names the AllowanceModule's delegates, who keep their limits when the owners are replaced (#209).
