---
id: hypernativeguard-d43a70d5-signed-shortcut-lost
format: 2
title: The guard's keeper loses its signed approval once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A keeper with real code still approves the same hash by a direct call; only its off-chain signature
  stops working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  name: HypernativeGuard
  code: verified
  code_url: https://etherscan.io/address/0xd43a70d54e907b339bf77a31da25d30af4b4c73c#code
  copies: 4
  family: 1f6e24cac284b94fd09470d64e4c0f7c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve Safe transactions with approveHash from the keeper account once it has real code, or have the Safe
  grant a new keeper.
evidence_level: source
checks:
- id: ct-return
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 275
  has: if (isPassThroughMode || msg.sender != safeAddress) {
  says: the check returns at once in pass-through mode or when the caller is not the Safe
  for:
  - what
- id: ecdsa
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 401
  has: (address signer, ECDSA.RecoverError err, ) = ECDSA.tryRecover(txHash, keeperSignature);
  says: the keeper signature is recovered with ECDSA over the transaction hash
  for:
  - what
- id: keeper-role
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 402
  has: isValidKeeperSignature = hasRole(KEEPER_ROLE, signer) && err == ECDSA.RecoverError.NoError;
  says: the recovered address must hold the keeper role for the signature to count
  for:
  - what
- id: approved-hash
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 380
  has: approvedTxHashes[txHash] || approvedNonceFreeTxHashes[nonceFreeTxHash]
  says: a hash a keeper approved in storage passes the check with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unapproved
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 386
  has: revert UnapprovedHash();
  says: with neither a keeper signature nor an approved hash the check reverts
  for:
  - evidence-1
  - what
- id: approve-hash
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 427
  has: function approveHash(bytes32 txHash) public onlyKeeper {
  says: a keeper approves a transaction hash by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: disable
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 512
  has: function disablePassThroughMode() public onlyKeeperOrSafe {
  says: the keeper or the Safe turns pass-through mode off, which reopens the check
  for:
  - notes
- id: grant
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 572
  has: function grantKeeperRole(address _keeper) public onlyGuardedSafe {
  says: the Safe can give the keeper role to a new account
  for:
  - action
- id: name
  source: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  file: src/HypernativeGuard.sol
  line: 17
  has: contract HypernativeGuard is AccessControlEnumerable, BaseTransactionGuard {
  says: the verified source names the contract HypernativeGuard
  for:
  - name
- id: guard-slot
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/GuardManager.sol
  line: 30
  has: bytes32 internal constant GUARD_STORAGE_SLOT = 0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8;
  says: Safe 1.3.0 keeps its transaction guard in that storage slot
  for:
  - evidence-2
  - what
- id: set-guard
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/GuardManager.sol
  line: 34
  has: function setGuard(address guard) external authorized {
  says: the Safe's owners can set the guard again through the Safe itself
  for:
  - evidence-2
- id: pass
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: isPassThroughMode()(bool)
  is: true
  says: the guard is in pass-through mode at the block, so its check returns at once
  for:
  - evidence-2
  - what
- id: keeper
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xfc8737ab85eb45125971625a9ebdb75cc78e01d5c1fa80c4c6e5203f47bc4fab'
  - 0
  is: '0xc664b5be2f72bbeb23d1eed6bbd884a2f2d736b0'
  says: the one account with the keeper role
  for:
  - evidence-3
- id: keepers
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xfc8737ab85eb45125971625a9ebdb75cc78e01d5c1fa80c4c6e5203f47bc4fab'
  is: 1
  says: exactly one keeper account holds the role
  for:
  - evidence-3
- id: nocode
  code: '0xc664b5be2f72bbeb23d1eed6bbd884a2f2d736b0'
  is: empty
  says: the keeper account has no code at the block, so it can sign today
  for:
  - evidence-3
  - what
- id: safe
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: safeAddress()(address)
  is: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  says: the guard is bound to one Safe, its immutable safeAddress
  for:
  - evidence-3
- id: guardslot
  storage: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: 'the Safe''s guard slot is empty: no guard is installed at the block'
  for:
  - evidence-2
  - what
- id: sigrevert
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0x75f0bb5200000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000613199570e8bb5723a35629348fd5160dacb2bcaa30a4ea5faae0d582c19102659586c2996ad90f4b267db0ac976d04b38ba74fb6615e20e2439d5bf7a6f4768591a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd43a70d54e907b339bf77a31da25d30af4b4c73c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x70cc6907'
  says: with pass-through off and no keeper signature or approved hash, the check reverts UnapprovedHash
  from: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  for:
  - evidence-1
- id: signed
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0x75f0bb5200000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000613199570e8bb5723a35629348fd5160dacb2bcaa30a4ea5faae0d582c19102659586c2996ad90f4b267db0ac976d04b38ba74fb6615e20e2439d5bf7a6f4768591b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd43a70d54e907b339bf77a31da25d30af4b4c73c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x2df5b3346ae606473dcdfbc10689bd107005e7e10a73bd8a5a6d36ca9c21bcb7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with pass-through off, a 65-byte signature by an account holding the keeper role passes the check
  from: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  for:
  - evidence-1
- id: approved
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0x75f0bb5200000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000087d93d9b2c672bf9c9642d853a8682546a5012b5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000613199570e8bb5723a35629348fd5160dacb2bcaa30a4ea5faae0d582c19102659586c2996ad90f4b267db0ac976d04b38ba74fb6615e20e2439d5bf7a6f4768591a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd43a70d54e907b339bf77a31da25d30af4b4c73c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x21685cc9eeaa608808932169231bc358856f81ec9855c9c2b75a6a738be0726d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with pass-through off, a garbage signature passes when that transaction hash is marked approved
  from: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  for:
  - notes
- id: approvekeeper
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0xd4d9bdcd9963e98924e371f99482a32f95284244fd8d8d8c712a57d4c06dce9117a85f5d'
  from: '0xc664b5be2f72bbeb23d1eed6bbd884a2f2d736b0'
  is: 0x
  says: the keeper approves a transaction hash by a direct call, with no signature
  for:
  - notes
- id: approveother
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0xd4d9bdcd9963e98924e371f99482a32f95284244fd8d8d8c712a57d4c06dce9117a85f5d'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xc60eb335'
  says: 'an account without the keeper role cannot approve a hash: onlyKeeper reverts'
  for:
  - notes
- id: reopen
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  data: '0x395c91fe'
  from: '0xc664b5be2f72bbeb23d1eed6bbd884a2f2d736b0'
  is: 0x
  says: the keeper account can turn pass-through mode off by itself, which reopens the check
  for:
  - notes
- id: safeeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  is: 741233952788825024
  says: the Safe behind the guard holds 0.741 ether at the block
  for:
  - evidence-3
  - what
- id: erc1271
  selector: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point, so a keeper with real code is not asked another way
  for:
  - notes
- id: version
  call: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe behind the guard runs Safe 1.3.0, whose guard hook this function is
  for:
  - notes
- id: threshold
  call: '0x87d93d9b2c672bf9c9642d853a8682546a5012b5'
  fn: getThreshold()(uint256)
  is: 5
  says: five of the Safe's owners must sign a Safe transaction
  for:
  - notes
- id: policies
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: getPolicyExtensions()(address[])
  is: []
  says: no policy extension is configured, so the check rests on the keeper signature or an approved hash
  for:
  - notes
- id: revoke-timelock
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: isRevokeTimelockTriggered()(bool)
  is: false
  says: the revoke timelock is untriggered at the block, so its branch of the check reverts
  for:
  - notes
- id: passthrough-timelock
  call: '0xd43a70d54e907b339bf77a31da25d30af4b4c73c'
  fn: isPassThroughTimelockTriggered()(bool)
  is: false
  says: the pass-through timelock is untriggered at the block, so its branch of the check reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d43a70d5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from the row''s rotate-signer-before-migrating to a signed-shortcut-loss notice (PQ-19): the
    guard''s keeper keeps the same act through approveHash by direct call, so only its off-chain ECDSA approval
    stops once its account takes real code. Verified source at the block: the ECDSA check is the only signed path,
    approveHash is onlyKeeper and the one keeper is an EOA holding the role. The guard is in pass-through mode and
    its Safe''s guard slot is empty, so the path is dormant, and the Safe can set a guard or the owner can disable
    the check (setters named in the notes). The refuter re-read the source, the role, the dormancy and the Safe''s
    state and agreed with no objection, with one non-blocking note that the constructor pre-approves the two timelock
    hashes. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source shows the ECDSA approval as the only signed path, approveHash is the same act by direct call for the one keeper, and the guard is dormant in pass-through mode with its Safe's guard slot empty."
  claims: "0024f38fbb43c0958b2f84f39db4652011c26eff175cb23eb35abd56cb1900df"
related: []
---

## What happens

This guard stops a Safe's transactions until a keeper signs the hash with ECDSA or approves it by direct call. A keeper account that takes real code loses only the signed way; an EIP-7702 delegation keeps it. The guard is in pass-through mode and its Safe, which holds ether, has no guard set.

## Evidence

- The guard's [checkTransaction](https://etherscan.io/address/0xd43a70d54e907b339bf77a31da25d30af4b4c73c#code) reverts unless a keeper signed the hash or a keeper approved it.
- The guard is in [pass-through mode](https://etherscan.io/address/0xd43a70d54e907b339bf77a31da25d30af4b4c73c#readContract) and its Safe's guard slot is empty.
- The one [keeper](https://etherscan.io/address/0xc664b5be2f72bbeb23d1eed6bbd884a2f2d736b0) has no code, and the Safe the guard is bound to holds ether.

## Reviewer notes

### Mechanism

checkTransaction (HypernativeGuard.sol 262-303) returns at once when isPassThroughMode is set or the caller is not the immutable safeAddress (275-277). Otherwise it runs the policy extensions (none configured) and _validateTransactionApproval (344-388): it takes the 65-byte keeper signature from the tail of the signatures blob, recovers it with ECDSA.tryRecover (401) and requires the recovered address to hold KEEPER_ROLE (402). When that fails, the call returns only if approvedTxHashes, approvedNonceFreeTxHashes or approvedFunctionCallHashes holds the matching hash (379-383), and reverts UnapprovedHash otherwise (386). approveHash, approveNonceFreeHash and approveFunctionCallHash are onlyKeeper (427-450), so the keeper approves the same transaction by a direct call. At the block: pass-through true, no policy extension, one keeper 0xc664b5be with no code, and the Safe 0x87d93d9b (Safe 1.3.0, threshold five) holds 0.741 ether with no guard in its GuardManager slot. enablePassThroughMode is onlyGuardedSafe (521); reopen: disablePassThroughMode is onlyKeeperOrSafe (512) and the keeper's call succeeds, and the Safe's owners can set the guard again (setGuard on the singleton).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for a keeper with code: the runtime code has no isValidSignature selector and _checkKeeperSignature uses ECDSA.tryRecover alone (396-403).
- Ruled out: A fixed gas amount on the recovery: the precompile is called with the GAS opcode, all gas that is left, so no constant is fixed in the code.
- Ruled out: A closed path: the live keeper account alone can turn pass-through off (its call succeeds) and the Safe's owners can set the guard again with setGuard, so the path is dormant, not closed.
- Ruled out: The row's own issue, a key its holder must rotate: the keeper keeps the same act through approveHash, approveNonceFreeHash and approveFunctionCallHash by direct call, so what is lost is the signed shortcut, not the key.
- Ruled out: An unused implementation: the address is a guard instance bound to one Safe by an immutable, with a keeper granted.
- Ruled out: A gas finding: the family's one replay succeeded both as it ran and under the change; no replay of this address's own calls is in the dossier.
- Ruled out: The two timelocked branches of the check (a revoke-timelock call and an enable-pass-through call) pass with no keeper signature: both timelocks are untriggered at the block, so those transactions revert as well.
- Ruled out: The signed-path check is a simulation: it grants the keeper role to a throwaway account in the call's state override and passes that account's signature, since the real keeper's key is not available; every other check reads the chain as it is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
