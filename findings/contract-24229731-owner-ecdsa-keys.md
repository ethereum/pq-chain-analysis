---
id: contract-24229731-owner-ecdsa-keys
format: 2
title: Two forged ECDSA owner keys could move everything this multisig holds
status: confirmed
severity: MEDIUM
justification: Two forged owner keys take all funds; the fix needs the owners to replace their ECDSA keys with post-quantum
  signers.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  name: PolarMultiSigProxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x856b330a64fa346f61916e13fd3305d15d2292f5#code
  proxy_of: '0x856b330a64fa346f61916e13fd3305d15d2292f5'
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the funds to a wallet with post-quantum signers; this wallet checks its owners by ECDSA only.
evidence_level: onchain
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  is: '90000000000000'
  says: the wallet holds 0.00009 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  is: '1490000'
  says: the wallet holds 1.49 USDT
  for: *id001
- id: impl
  storage: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  slot: '0x0'
  is: '0x000000000000000000000000856b330a64fa346f61916e13fd3305d15d2292f5'
  says: slot 0 holds the singleton
  for:
  - proxy_of
  - notes
- id: version
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  fn: VERSION()(string)
  is: '1.1.0'
  says: the singleton names itself 1.1.0
  for:
  - notes
- id: threshold
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for:
  - what
  - evidence-1
  - justification
- id: owners
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  fn: getOwners()(address[])
  is:
  - '0x2cf459c6bca5d93fcd9b375b1bb19d0be6dfc17a'
  - '0x761161e1dcf210d2b58f64198e0ef84cfc8ada32'
  - '0xe1b24a3b7cd47b19473b9535cd516b3277c02c38'
  says: the wallet has three owners
  for:
  - what
  - evidence-2
- id: code-o1
  code: '0x2cf459c6bca5d93fcd9b375b1bb19d0be6dfc17a'
  is: empty
  says: owner 1 has no code
  for:
  - what
  - evidence-2
- id: code-o2
  code: '0x761161e1dcf210d2b58f64198e0ef84cfc8ada32'
  is: empty
  says: owner 2 has no code
  for:
  - what
  - evidence-2
- id: code-o3
  code: '0xe1b24a3b7cd47b19473b9535cd516b3277c02c38'
  is: empty
  says: owner 3 has no code
  for:
  - what
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf55c54d7e2ace9f20f97abb0778ccb9a12b60e01b3a7a1cabda7fb1369f2e799000000000000000000000000000000000000000000000000000000000000001bfb079df2a3ec99b82d72c84371ae4d057190cf65f1938ef6211bfb6a9f131e446f4e2cec88572070d0b406958857a72b3d6f85e6890d15d3b5a2a477eb223912'
  says: the first signature recovers to owner 1
  for:
  - evidence-1
  - what
  is: '0x0000000000000000000000002cf459c6bca5d93fcd9b375b1bb19d0be6dfc17a'
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf55c54d7e2ace9f20f97abb0778ccb9a12b60e01b3a7a1cabda7fb1369f2e799000000000000000000000000000000000000000000000000000000000000001b3725009152230967ccffbb93327ff351230ff4fe8ea8c6287936001148d61b7a23db923b57b707e2b4ad63ade061348fc665cbe006a75c571402e656074733ce'
  says: the second signature recovers to owner 2
  for:
  - evidence-1
  - what
  is: '0x000000000000000000000000761161e1dcf210d2b58f64198e0ef84cfc8ada32'
- id: checksig
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  fn: checkSignatures(bytes32,bytes)()
  args:
  - '0xf55c54d7e2ace9f20f97abb0778ccb9a12b60e01b3a7a1cabda7fb1369f2e799'
  - '0xfb079df2a3ec99b82d72c84371ae4d057190cf65f1938ef6211bfb6a9f131e446f4e2cec88572070d0b406958857a72b3d6f85e6890d15d3b5a2a477eb2239121b3725009152230967ccffbb93327ff351230ff4fe8ea8c6287936001148d61b7a23db923b57b707e2b4ad63ade061348fc665cbe006a75c571402e656074733ce1b'
  is: []
  says: checkSignatures accepts the two owner signatures at the block
  for:
  - evidence-1
  - what
  - justification
- id: checksig-bad
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  data: '0xed516d51f55c54d7e2ace9f20f97abb0778ccb9a12b60e01b3a7a1cabda7fb1369f2e79800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000082fb079df2a3ec99b82d72c84371ae4d057190cf65f1938ef6211bfb6a9f131e446f4e2cec88572070d0b406958857a72b3d6f85e6890d15d3b5a2a477eb2239121b3725009152230967ccffbb93327ff351230ff4fe8ea8c6287936001148d61b7a23db923b57b707e2b4ad63ade061348fc665cbe006a75c571402e656074733ce1b000000000000000000000000000000000000000000000000000000000000'
  says: a changed hash is refused
  for:
  - evidence-1
  - notes
  reverts_with: '0xc928a8db'
- id: tx
  tx: '0x7b72e6d95dd6f75e2522929f200acef61bf382a3f0edc3e6415d047306ae2766'
  to: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  ok: true
  says: an owner-signed execTransaction succeeded on 2026-11-25
  for:
  - evidence-1
  - notes
- id: no1271
  selector: '0x856b330a64fa346f61916e13fd3305d15d2292f5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-3
  - action
  - what
- id: no1271l
  selector: '0x856b330a64fa346f61916e13fd3305d15d2292f5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - evidence-3
  - action
  - what
- id: swap
  selector: '0x856b330a64fa346f61916e13fd3305d15d2292f5'
  fn: swapOwner(address,address,address)
  says: owners can be swapped
  for:
  - action
- id: no-approve
  selector: '0x856b330a64fa346f61916e13fd3305d15d2292f5'
  fn: approveHash(bytes32)
  absent: true
  says: no approveHash selector, so there is no approved-hash route
  for:
  - notes
- id: v1-hash
  call: '0x242297314a03987a44b1fb65f97ed9b7cee140ad'
  data: '0xed516d51deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbee0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000820000000000000000000000002cf459c6bca5d93fcd9b375b1bb19d0be6dfc17a000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000761161e1dcf210d2b58f64198e0ef84cfc8ada32000000000000000000000000000000000000000000000000000000000000000001'
  says: two v==1 signatures are fed to ecrecover and refused with InvalidRecoveredSigner(0), so there is no approved-hash branch
  reverts_with: '0xc928a8db'
  for:
  - notes
- id: paid-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002cf459c6bca5d93fcd9b375b1bb19d0be6dfc17a", "0x000000000000000000000000242297314a03987a44b1fb65f97ed9b7cee140ad"]
  from: 26492848
  to: 26492848
  has: "000000000000000000000000000000000000000000000000000000000016e360"
  says: "0x2cf459c6, an owner, paid in 1.5 USDT"
  for: [whose, notes]
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures recovers both owner signatures by ecrecover and requires owners; both ERC-1271 selectors, approveHash and the v==1 approved-hash branch are absent."
  claims: "5afbdfd765979d65890b49cc19610a780872eadd5351a62bf732df00e8924baa"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 ECDSA owners (all code-less) proven by a live checkSignatures and a real transaction, with no ERC-1271 or approved-hash path in the singleton"
  claims: "622511cd7f9ab8b91418f99d20872db3854cd8ffc775e6fb9332634f55beab85"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two ECDSA owners pass checkSignatures and no ERC-1271 path exists; I re-read the payers: owner 0x2cf459c6 sent the 1.5 USDT, and 0x4e2f99bd had funded that owner before it ran the wallet."
  claims: "da08ac076e1ce1d715481df72e84153e18779af3a76c6e66c849bcaafd9eb60b"
related: []
---

## What happens

This multisig runs Safe-like code and moves funds when 2 of its 3 owners sign; all three are plain ECDSA keys and the code has no contract-signature path. Whoever derives two owner keys with a quantum computer can take all it holds.

## Evidence

- A [real transaction](https://etherscan.io/tx/0x7b72e6d95dd6f75e2522929f200acef61bf382a3f0edc3e6415d047306ae2766) carries two ECDSA signatures that recover to two owners, and checkSignatures accepts them at the block.
- The [three owners](https://etherscan.io/address/0x242297314a03987a44b1fb65f97ed9b7cee140ad#readProxyContract) are accounts without code; the wallet holds 0.00009 ETH and 1.49 USDT.
- The [singleton](https://etherscan.io/address/0x856b330a64fa346f61916e13fd3305d15d2292f5#code) has no isValidSignature selector, so an owner cannot be a signer contract.

## Reviewer notes

### Mechanism

The proxy delegates to 0x856b330a64fa346f61916e13fd3305d15d2292f5 (VERSION 1.1.0, Safe-like: execTransaction(address,uint256,bytes,uint8,bytes), checkSignatures(bytes32,bytes), swapOwner, addOwnerWithThreshold). checkSignatures recovers threshold-many ECDSA signatures and requires each signer to be an owner (a changed hash reverts with 0xc928a8db, InvalidRecoveredSigner). The singleton carries neither ERC-1271 selector, so a contract owner could never sign: moving owners to post-quantum signers needs a new wallet. It has no owner-only direct path either: approveHash's selector is absent, a v==1 signature goes through ecrecover like any other (reverts with 0xc928a8db, InvalidRecoveredSigner(0)), and a contract-signature blob fails its 65-byte length check (reverts with 0x2c33b568, InvalidSignatureLength).

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a contract owner already in place: all three owners have no code.
- Ruled out: an unused wallet: nonce 2; the owners' signatures of 2026-11-25 still pass checkSignatures at the block.
- Ruled out: an approved-hash or contract-signature route in the singleton (checks no-approve and v1-hash).
- Whose money: read from Etherscan's full lists up to block 26,590,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Owner 0x2cf459c6, which deployed and ran the wallet, paid in 1.5 USDT. 0x4e2f99bd paid in the ETH; it had sent that owner ETH before the owner ran the wallet. So the money is read as the owners' own.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and on-chain calls (task #557, row 90 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; the approved-hash question answered from the singleton's bytecode and probe calls (task #849).
- 2026-12-31: whose users to operator, from the first reading of who paid in (#6921). The name is filled: Etherscan now has the wallet's verified source.
