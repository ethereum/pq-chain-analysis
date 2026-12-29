---
id: settlement-d273533e-rotate-signer-before-migrating
format: 2
title: Vault settlement stalls if its operators move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; the vault's owner can replace that operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  name: Settlement
  code: verified
  code_url: https://etherscan.io/address/0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an operator's account moves to real code, have the vault's owner add a new operator and remove the
  old one with setOperator.
evidence_level: source
checks:
- id: cname
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  line: 22
  has: contract Settlement is ISettlement {
  says: the verified source names the contract Settlement
  for:
  - name
- id: ecdsa
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  line: 156
  has: address signer = ethHash.recover(signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  lines:
  - 158
  - 169
  has: if (!isOperator[vault][signer]) continue;
  says: duplicates and non-operators of the vault are skipped; distinct operators are counted
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  line: 172
  has: if (validSigners < threshold[vault]) revert SignatureValidationFailed(vault);
  says: the batch needs at least the vault's threshold of operators
  for:
  - evidence-1
  - what
- id: zero
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: zerorevert
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - what
- id: vowner
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  line: 55
  has: if (IVaultRoles(vault).owner() != msg.sender) revert NotVaultOwner();
  says: only the vault's owner passes the owner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  lines:
  - 217
  - 223
  has: isOperator[vault][operator] = true;
  says: setOperator, behind the vault-owner check, adds or removes an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keepthr
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  line: 235
  has: if (threshold[vault] > ops.length) revert ThresholdExceedsOperatorCount(threshold[vault], ops.length);
  says: a removal reverts if fewer operators than the threshold would remain
  for:
  - action
  - evidence-2
- id: setthr
  source: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  file: src/asset-management/settlement/Settlement.sol
  lines:
  - 242
  - 249
  has: threshold[vault] = newThreshold;
  says: setThreshold, behind the vault-owner check, sets the vault's threshold
  for:
  - evidence-2
  - what
- id: smaddr
  call: '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  fn: sm()(address)
  is: '0xc113f0e49d4d6ec3adfaa94e56db610a170c5a2b'
  says: the StateManager this contract settles against
  for:
  - notes
- id: novault
  call: '0xc113f0e49d4d6ec3adfaa94e56db610a170c5a2b'
  fn: vaultCount()(uint256)
  is: '0'
  says: no vault is registered at the StateManager
  for:
  - evidence-3
  - what
- id: smfactory
  call: '0xc113f0e49d4d6ec3adfaa94e56db610a170c5a2b'
  fn: vaultFactory()(address)
  is: '0x2b0f1f079cfc3ece856b15ca7ccdf99e02314498'
  says: the StateManager's wired vault factory
  for:
  - evidence-3
  - what
- id: deploy
  source: '0x2b0f1f079cfc3ece856b15ca7ccdf99e02314498'
  file: src/asset-management/vaults/VaultFactory.sol
  line: 17
  has: anyone may deploy a Vault
  says: the factory is permissionless
  for:
  - evidence-3
  - what
- id: sim
  call: '0x2b0f1f079cfc3ece856b15ca7ccdf99e02314498'
  data: '0xc0e97b9000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000c113f0e49d4d6ec3adfaa94e56db610a170c5a2b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f95f620b07ad2db9aeebadeb82a86f245d3612700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015400000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x00000000000000000000000033d8b68996da0399d9a4fec37a5b2966594b0612'
  says: an arbitrary caller deploys and registers a vault at zero fee
  for:
  - evidence-3
  - what
- id: wl
  call: '0x7dfc56055e76bc6f860908c8019a6286493c67ce'
  fn: settlementWhitelisted(address)(bool)
  args:
  - '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  is: 'true'
  says: the UnifiedPool whitelists this contract as a settlement
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a'
  is: '0'
  says: the contract holds no USDT
  for:
  - notes
- id: poolusdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7dfc56055e76bc6f860908c8019a6286493c67ce'
  is: '0'
  says: the UnifiedPool holds no USDT
  for:
  - notes
- id: onlyset
  source: '0x2b0f1f079cfc3ece856b15ca7ccdf99e02314498'
  file: src/asset-management/vaults/BaseVault.sol
  line: 257
  has: if (msg.sender != settlement) revert OnlySettlement(msg.sender);
  says: vault settlement steps accept only the vault's settlement contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d273533e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settlement 0xd273533e (verified on Sourcify, deployed at block 26,046,025). submitBatch recovers
    each signature with OpenZeppelin 5.1 ECDSA and needs the vault''s threshold of distinct operators. The vault''s
    owner sets the operators and the threshold with setOperator and setThreshold. A zero recovery makes ECDSA.recover
    revert, so under EIP-8151 a signature from an operator whose account has real code reverts the whole batch.
    Dormant at block 26,438,999: the StateManager reports vaultCount 0, and the UnifiedPool whitelists this contract
    and holds no USDT. The contract holds no ETH and no USDT. The wired VaultFactory deploys and registers a vault
    for any caller at zero fee (simulated). Rated INFORMATIONAL as a PQ-17 migration notice (the key holder must
    rotate the key before migrating), impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA quorum checks and owner-controlled signer rotation; pinned reads establish dormancy with no vaults and permissionless deployment; no duplicate exists."
  claims: "c71f6f22019f1bd415c8511e29178115bd38e8f996b5a85a7509562c180d1dfe"
related: []
---

## What happens

It settles a vault's cycle when that vault's threshold of distinct operators sign with ECDSA; the vault's owner sets both. A signature by an operator whose account has real code reverts the batch; an EIP-7702 delegation keeps working. No vault is registered yet; anyone can deploy one.

## Evidence

- [submitBatch](https://sourcify.dev/#/lookup/0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a) recovers each signature with ECDSA and requires the vault's threshold of distinct operators; a zero recovery reverts the whole call.
- [setOperator and setThreshold](https://sourcify.dev/#/lookup/0xd273533ee5880aa1aa46b6cab0b3ff900b99b10a) can be called only by the vault's owner; a removal is refused if fewer operators than the threshold would remain.
- The [StateManager](https://etherscan.io/address/0xc113f0e49d4d6ec3adfaa94e56db610a170c5a2b) counts no vaults, and its [factory](https://etherscan.io/address/0x2b0f1f079cfc3ece856b15ca7ccdf99e02314498#code) deploys and registers one for any caller at zero fee.

## Reviewer notes

### Mechanism

submitBatch hashes the instruction with this contract's address and the chain id, and for each vault in it calls _validateSignatures. That function reverts if the vault's threshold is zero, recovers every signature with OpenZeppelin 5.1 ECDSA.recover over the eth-signed hash, skips duplicates and addresses that are not operators of that vault, and reverts if fewer than the threshold remain. ECDSA.recover reverts ECDSAInvalidSignature when the precompile yields the zero address, so under EIP-8151 a signature by an operator whose account has real code reverts the batch rather than being skipped; the submitter must leave it out and rely on the other operators. After the checks the batch dequeues requests, distributes pool USDT to the vault, snapshots its price, settles it and completes its cycle at the StateManager. setOperator and setThreshold check IVaultRoles(vault).owner() == msg.sender; removing an operator reverts if the threshold would exceed the remaining count, so the owner adds the replacement first. At the block the StateManager wired to this contract reports vaultCount 0, the UnifiedPool whitelists this contract as a settlement, and the VaultFactory wired into the StateManager deploys and registers an EARN vault for an arbitrary caller with a zero fee (simulated).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: _validateSignatures recovers with ECDSA only (lines 155-170).
- Ruled out: the same act by a direct call: BaseVault.settle and snapshotSettlementPrice accept only the vault's settlement contract; a vault owner pointing its vault at another settlement contract is a different act.
- Ruled out: an unused implementation: this is a standalone contract with its own immutables, not a proxy target; the UnifiedPool whitelists it.
- Ruled out: a gas budget fixed in code: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: holdings: the contract holds no ETH and no USDT; USDT moves from the UnifiedPool, which holds no USDT at the block, to the vaults.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.
