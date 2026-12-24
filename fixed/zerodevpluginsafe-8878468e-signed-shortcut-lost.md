---
id: zerodevpluginsafe-8878468e-signed-shortcut-lost
format: 2
title: ZeroDev Safe owner with real code loses signing but can still send directly
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  name: ZeroDevPluginSafe
  code: verified
  code_url: https://etherscan.io/address/0xc43f418db35a15a5b4f33b4acd489649f09712f7#code
  proxy_of: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner send its Safe transactions itself, or approve them with approveHash, before its account takes
  real code.
evidence_level: source
checks:
- id: code
  code: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  is: contract
  bytes: 171
  says: the address is a 171-byte contract at the block
  for:
  - notes
- id: slot0
  storage: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  slot: '0x0'
  is: '0x000000000000000000000000c43f418db35a15a5b4f33b4acd489649f09712f7'
  says: slot 0 holds the singleton 0xc43f418db35a15a5b4f33b4acd489649f09712f7
  for:
  - notes
- id: version
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code that runs here answers Safe version 1.3.0
  for:
  - notes
- id: owners
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: getOwners()(address[])
  is:
  - '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  says: the Safe has one owner, 0x521dd6aad58bb72c3752fb344dc0c45fcc1d46d5
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: getThreshold()(uint256)
  is: 1
  says: the threshold is one owner
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: nonce()(uint256)
  is: 1
  says: the Safe's nonce, shared by Safe transactions and user operations, is 1
  for:
  - notes
- id: ocode
  code: '0x521dd6aad58bb72c3752fb344dc0c45fcc1d46d5'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: ononce
  nonce: '0x521dd6aad58bb72c3752fb344dc0c45fcc1d46d5'
  is: 0
  says: the owner's account has sent no transaction
  for:
  - notes
- id: entrypoint
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: entryPoint()(address)
  is: '0x0576a174D229E3cFA37253523E645A78A0C91B57'
  says: the account's EntryPoint is 0x0576a174d229e3cfa37253523e645a78a0c91b57
  for:
  - what
  - justification

- id: modules
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled
  for:
  - notes
- id: guard
  storage: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  is: '0'
  says: the Safe holds no ETH at the block
  for:
  - notes
- id: exec
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: '@gnosis.pm/safe-contracts/contracts/GnosisSafe.sol'
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before executing
  for:
  - what
- id: ecdsa
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: '@gnosis.pm/safe-contracts/contracts/GnosisSafe.sol'
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ECDSA owner signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: gs026
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: '@gnosis.pm/safe-contracts/contracts/GnosisSafe.sol'
  line: 301
  has: owners[currentOwner] != address(0)
  says: the recovered address must be a stored owner, or the check reverts GS026
  for:
  - evidence-1
  - what
- id: v1
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: '@gnosis.pm/safe-contracts/contracts/GnosisSafe.sol'
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: '@gnosis.pm/safe-contracts/contracts/GnosisSafe.sol'
  lines:
  - 333
  - 336
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by its own call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zd-ep-gate
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: contracts/zerodev/ZeroDevPluginSafe.sol
  line: 65
  has: 'require(msg.sender == entryPoint, "account: not from entryPoint");'
  says: validateUserOp is called by the EntryPoint alone
  for:
  - what
  - justification

- id: zd-userop
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: contracts/zerodev/ZeroDevPluginSafe.sol
  lines:
  - 105
  - 107
  has: if (threshold != 1 || !isOwner(recovered)) {
  says: a user operation fails validation unless ECDSA recovers an owner of a threshold-one Safe
  for:
  - evidence-1
  - justification
  - what
- id: zd-1271
  source: '0xc43f418db35a15a5b4f33b4acd489649f09712f7'
  file: contracts/zerodev/ZeroDevPluginSafe.sol
  lines:
  - 155
  - 160
  has: address recovered = ECDSA.recover(hash, _signature);
  says: isValidSignature answers ERC-1271 by recovering the signer with ECDSA and checking it is an owner
  for:
  - what
- id: approve-call
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  is: ''
  says: the owner can approve a hash by a direct call at the block
  for:
  - action
  - what
- id: approve-other
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: GS030
  says: an address that is not an owner is refused GS030
  for:
  - notes
- id: v1-owner
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000521dd6aad58bb72c3752fb344dc0c45fcc1d46d5000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  is: true
  says: a v=1 entry sent by the owner itself executes, with no ECDSA signature
  for:
  - evidence-2
  - justification
  - what
- id: v1-other
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000521dd6aad58bb72c3752fb344dc0c45fcc1d46d5000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: GS025
  says: the same v=1 entry sent by anyone else is refused GS025
  for:
  - evidence-2
- id: own-call
  call: '0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000521dd6aad58bb72c3752fb344dc0c45fcc1d46d5000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x521dD6AAd58bb72c3752fb344dC0C45FCc1D46D5'
  override:
    '0x521dd6aad58bb72c3752fb344dc0c45fcc1d46d5':
      code: '0x00'
  is: true
  says: the owner's own call executes while its account holds a stub of real code
  for:
  - action
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the transaction
  for:
  - what
- id: handleops-open
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: the 0x0576 EntryPoint handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8878468e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe proxy on ZeroDev''s plugin singleton; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch.
    The owner''s signed user operations are recovered in ERC-4337 validation; it still acts by execTransaction or
    approveHash. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp is EntryPoint-only and recovers the owner with ECDSA; execTransaction (v=1) and approveHash take the owner's direct call."
  claims: "06a48bebef7fd3dc29126a73cca250da72509b76d3ca6e19eeeae2804fc20348"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send the 0x0576 EntryPoint handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "28dc7642a9674605c4c7ce2cf0dca7cae22a695ef7f5fbdb95b02c995fe6758e"

related: []
---

## What happens

This Safe's single owner signs Safe transactions, user operations and messages with ECDSA. The holder can bundle its own operation on EntryPoint the 0x0576 EntryPoint, so its wallet vouches. It can still send or approve Safe transactions itself.

## Evidence

- The [verified code](https://etherscan.io/address/0xc43f418db35a15a5b4f33b4acd489649f09712f7#code) counts an owner when ecrecover returns it, or when the owner sends the transaction or approved its hash.
- [This Safe](https://etherscan.io/address/0x8878468e8f465d5fa57f9bff2c4c75b7626e8be8) has one owner with no code and a threshold of one; that owner's own execTransaction succeeds at the block.

## Reviewer notes

### Mechanism

The proxy delegates to ZeroDevPluginSafe, a Safe 1.3.0 with ERC-4337 validation. execTransaction (GnosisSafe.sol line 145) calls checkSignatures: an ECDSA entry is recovered with ecrecover (lines 295, 299) and must be a stored owner (GS026, line 301); a v=1 entry counts an owner that sends the transaction or approved the hash with approveHash (lines 291, 333-336); a v=0 entry asks a contract owner through the legacy isValidSignature(bytes,bytes) (line 285). validateUserOp (ZeroDevPluginSafe.sol lines 63-100) is callable only by the EntryPoint 0x0576a174 and accepts a user operation, or a plugin authorisation, only when OpenZeppelin ECDSA.recover returns an owner and the threshold is 1 (lines 85-86, 105-106). isValidSignature(bytes32,bytes) answers ERC-1271 by the same ECDSA comparison (lines 151-164). The holder can send EntryPoint the 0x0576 EntryPoint handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151. The owner keeps execTransaction with a v=1 entry it sends itself, which a stubbed-code eth_call shows, and approveHash. At the block: one owner 0x521dd6aa (no code, nonce 0), threshold 1, Safe nonce 1, no modules, no guard, fallback handler 0x9f6a47e3, no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock: the owner's direct execTransaction (v=1) and approveHash stay open, shown by eth_call at the block, also with code stubbed at the owner.
- Ruled out: a fixed gas amount: Safe uses the ecrecover builtin and OpenZeppelin's ECDSA calls ecrecover with all gas (ECDSA.sol line 157).
- Ruled out: an ERC-1271 path on the user-operation route: validateUserOp only compares ECDSA recoveries (lines 85-86, 105-106); the Safe's own v=0 entry asks a contract owner through the legacy isValidSignature(bytes,bytes) only on execTransaction.
- Ruled out: an unused implementation: this address is a proxy with its own owner, threshold and nonce 1.
- Ruled out: funds at stake: the Safe holds no ETH at the block; unpriced token balances were not listed (no log access), so the card says nothing about them.
- Covered by the amended text: The holder can send EntryPoint the 0x0576 EntryPoint handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
