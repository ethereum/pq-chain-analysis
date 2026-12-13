---
id: contract-259144fb-rotate-signer-before-migrating
format: 2
title: Safe guard's signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Both signers are needed to approve, so a signer that takes real code stops the guard; the Safe can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  code: bytecode
  code_url: https://etherscan.io/address/0x259144fba30da78075d07ecbbc3e36de5c6fd992#code
  copies: 5
  family: 7c63fe0664c797238d483dcb3dc8a5bb
  upgradeable: 'no'
  admin: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace any signer's weight with setSignerWeight before that signer's account takes real code, while the
  guard is not installed.
evidence_level: bytecode
checks:
- id: ethsign
  bytecode: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the eth_sign prefix before recovering
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  has: 60019060a0016020604051602081039080840390855afa
  says: it calls the ecrecover precompile at address 1 with all gas forwarded
  for:
  - evidence-1
  - what
- id: weighted
  bytecode: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  has: 5369676e657220686173206e6f20766f74696e6720776569676874
  says: a recovered address without a stored weight is rejected
  for:
  - evidence-1
  - what
- id: weight-a
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: signerWeights(address)(uint256)
  args:
  - '0x3C0b400fd4dDc5d2221454C35c1f29d91483A859'
  is: 4
  says: the Safe's first owner holds weight 4
  for:
  - what
- id: weights
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: signerWeights(address)(uint256)
  args:
  - '0xA20204857a4e17211526215A1a8b08Bd51D1843c'
  is: 2
  says: the Safe's second owner holds weight 2
  for:
  - justification
  - what
- id: threshold
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: weightThreshold()(uint256)
  is: 6
  says: an approval needs weight 6
  for:
  - justification
  - what
- id: owner
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: owner()(address)
  is: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  says: the guard's owner, the only account that can set a weight, is the Safe
  for:
  - evidence-2
- id: safe
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: safeAddress()(address)
  is: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  says: the guard names that Safe as the only account it will check
  for:
  - notes
- id: is-owner-a
  call: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  fn: isOwner(address)(bool)
  args:
  - '0x3C0b400fd4dDc5d2221454C35c1f29d91483A859'
  is: true
  says: the weight-4 signer is an owner of the Safe
  for:
  - notes
- id: is-owner-b
  call: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  fn: isOwner(address)(bool)
  args:
  - '0xA20204857a4e17211526215A1a8b08Bd51D1843c'
  is: true
  says: the weight-2 signer is an owner of the Safe
  for:
  - notes
- id: setter
  selector: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: setSignerWeight(address,uint256)
  says: the code has a function that sets a signer's weight
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: setSignerWeight(address,uint256)
  args:
  - '0x3C0b400fd4dDc5d2221454C35c1f29d91483A859'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only owner can call
  says: only the owner can change a signer's weight
  for:
  - action
  - evidence-2
  - what
- id: lone-approve
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: approveHash(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x3C0b400fd4dDc5d2221454C35c1f29d91483A859'
  reverts_with: Caller weight below threshold
  says: the weight-4 signer alone cannot record an approval
  for:
  - evidence-2
  - justification
  - what
- id: guard-interface
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0xe6d7a83a'
  is: true
  says: the contract answers the Safe transaction guard interface
  for:
  - what
- id: guard-only-safe
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: checkTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes,address)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 0x
  - '0x1111111111111111111111111111111111111111'
  reverts_with: Guard only callable by target Safe
  says: only the Safe it names can ask it to check a transaction
  for:
  - notes
- id: no-guard
  storage: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: the Safe's guard slot holds no address, so it has no guard installed
  for:
  - action
  - evidence-3
  - what
- id: safe-nonce
  call: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  fn: nonce()(uint256)
  is: 1
  says: the Safe has executed exactly one transaction
  for:
  - what
- id: exec-hash
  call: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  fn: getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)(bytes32)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 0
  - '0xa9059cbb0000000000000000000000005af551df1e1354fc3285d75a2ce227756c53701000000000000000000000000000000000000000000000000000000000001a0428'
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  is: '0x5ca84821043e34dcc2df1eb814b6e5c130da2eb5f5a1f145faf1ea63cab48a14'
  says: the hash of the one transaction the Safe executed is the hash the guard approved
  for:
  - evidence-3
- id: exec-tx
  tx: '0xcdf18467d345b131288dd32ea9791dee13c3079692563a18cbeb7b2c3d3d2588'
  to: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  ok: true
  says: the Safe's one transaction executed successfully
  for:
  - notes
- id: exec-log
  logs: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  topic: '0x442e715f626346e8c54381002da614f62bee8d27386535b2521ec8540898556e'
  from: 26329021
  to: 26329136
  count: 1
  has: 5ca84821043e34dcc2df1eb814b6e5c130da2eb5f5a1f145faf1ea63cab48a14
  says: the Safe emitted one execution, for that hash
  for:
  - what
- id: approval
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: approvedHashes(bytes32)(uint8)
  args:
  - '0x5ca84821043e34dcc2df1eb814b6e5c130da2eb5f5a1f145faf1ea63cab48a14'
  is: 1
  says: the approval for that hash is still recorded, never consumed by a guard check
  for:
  - evidence-3
  - what
- id: approve-tx
  tx: '0xe18affd9f5e6996587886f636ea86dd58f8aeffe5c7feccd568c303b2cd59a89'
  to: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  ok: true
  says: a real call to the guard recorded an approval
  for:
  - notes
- id: no-1271
  bytecode: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 path for a signer whose account has code
  for:
  - what
- id: safe-threshold
  call: '0xa773a1764da8117dbd09c15c5245fd514be5b0d5'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner of the Safe can execute a transaction, so its owners can install the guard
  for:
  - what
- id: singleton-setguard
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: setGuard(address)
  says: the Safe's code has setGuard, which installs a guard
  for:
  - what
- id: lone-approve-b
  call: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  fn: approveHash(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xA20204857a4e17211526215A1a8b08Bd51D1843c'
  reverts_with: Caller weight below threshold
  says: the weight-2 signer alone cannot record an approval either
  for:
  - what
- id: signer-a-code
  code: '0x3c0b400fd4ddc5d2221454c35c1f29d91483a859'
  is: empty
  says: the weight-4 signer's account has no code at the block
  for:
  - what
- id: signer-b-code
  code: '0xa20204857a4e17211526215a1a8b08bd51d1843c'
  is: empty
  says: the weight-2 signer's account has no code at the block
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x259144fba30da78075d07ecbbc3e36de5c6fd992'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector isValidSignature(bytes,bytes) is not in the code either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-259144fb-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x259144fb, unverified code read from its bytecode at the block: a Safe transaction guard. It approves
    a Safe transaction only when signers whose stored weights add to the 6-weight threshold sign its hash with ECDSA;
    the two signers hold 4 and 2 and both are owners of the Safe 0xa773a176, so neither alone reaches 6 by signature,
    and a lone approveHash call reverts ''Caller weight below threshold''. Only the Safe can replace a weight (setSignerWeight,
    ''Only owner can call'' for anyone else), and the Safe can lower the threshold with setWeightThreshold, which
    reopens the direct path. The guard is not installed: the Safe''s guard slot is 0 and the approval it recorded
    is still set, but the Safe''s threshold is 1, so its owners can install the guard with setGuard through an ordinary
    transaction, so the card states the dormancy and names the reopener. INFORMATIONAL, PQ-17, impact liveness.
    Filed as a candidate because no verified source exists; one fresh refuter read the card and agreed, and after
    a model check rejected the first text for not covering the legacy ERC-1271 selector I added that bytecode check
    and a second model check accepted it. The old LOW rating is kept in the history.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode reads settle it: ECDSA-only weighted approval (4 and 2 of 6), the Safe owns the setter and its guard slot is empty, so the signers must rotate before their accounts take code."
  claims: "ffc0ea45332b17492176cd9085d78a316948555c0511cd71da3d3f600a6ec447"
related: []
---

## What happens

The guard approves a Safe transaction when signers holding all 6 weight sign its hash. Both signers hold 4 and 2, so neither alone can approve, and one that takes real code is not counted. The Safe has not installed it, so it gates nothing; its owners can install it with setGuard.

## Evidence

- The [guard](https://etherscan.io/address/0x259144fba30da78075d07ecbbc3e36de5c6fd992#code) recovers each signature with ECDSA and rejects a recovered address with no stored weight.
- [setSignerWeight](https://etherscan.io/address/0x259144fba30da78075d07ecbbc3e36de5c6fd992) lets only the Safe replace a weight, and a lone signer's approve call is refused.
- The [Safe](https://etherscan.io/address/0xa773a1764da8117dbd09c15c5245fd514be5b0d5) stores no guard in its guard slot, and the approval this guard recorded is still set.

## Reviewer notes

### Mechanism

The contract is a Safe transaction guard: supportsInterface answers 0xe6d7a83a, and checkTransaction (0x75f0bb52) reverts unless msg.sender is the Safe named in its code (0xa773a1764da8117dbd09c15c5245fd514be5b0d5). checkTransaction asks that Safe for the transaction hash (getTransactionHash, 0xd8d11f78), requires approvedHashes[hash] in slot 3 to be set and clears it; the Safe's own source keeps its guard in slot 0x4a204f62... (keccak256("guard_manager.guard.address")); checkAfterExecution does nothing. An approval is recorded by the function at selector 0x4d6191d1(bytes32,bytes): it hashes the hash under the eth_sign prefix, recovers every 65-byte signature with ecrecover (all gas forwarded), requires each recovered address to hold a weight in signerWeights (slot 1), requires the signers strictly ordered by address, and needs their sum to reach weightThreshold (slot 2). setSignerWeight and setWeightThreshold are owner-only (owner = the Safe); a caller whose own weight reaches the threshold can record an approval with approveHash instead, and a signer or the owner can clear one with revokeApproval. The creation transaction 0x78796e46d34e39fd354c5585162ef44a9074f96c71dee6a8bd2d16b345d73473 gives the Safe as both safe and owner and its two owners as signers with weights 4 and 2 and threshold 6; only the owner can change a weight, and the Safe has executed a single transaction, a USDT transfer, so no weight has changed since.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the code recovers with ecrecover only and has neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b), so a signer with real code recovers nothing and the call reverts with Invalid signer signature.
- Ruled out: a direct call for the same act: approveHash needs the caller's own weight to reach the threshold, and 4 and 2 are below 6 (a call from the weight-4 signer reverts with Caller weight below threshold); the owner could lower the threshold with setWeightThreshold, which reopens that path.
- Ruled out: a closed path: the Safe keeps no guard in its guard slot at the block, but its owners (threshold 1) can install this guard with setGuard through an ordinary Safe transaction, so the guard is dormant, not closed.
- Ruled out: a break with nobody migrating: the recovery forwards all gas, so no gas amount is fixed in the code, and no signature is checked again after another party relied on it, since the approval is recorded by the same call that recovers the signatures.
- Ruled out: the 4 other addresses running this code and the Safe's own signature check: not read here; each is its own row.
- Ruled out: an executed replay: the dossier lists none, and the only real call recorded an approval that succeeded, so the effect is read from the code, not replayed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
