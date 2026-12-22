---
id: tokenvault-4463084c-fixed-signer
format: 2
title: Optimex vault trades stall if a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Settlement needs two fixed ECDSA keys; if either takes real code it fails; claim refunds after the
  timeout.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4463084c01ed22e8320d345b357721ae525db93f'
  name: TokenVault
  project: optimex
  code: verified
  code_url: https://etherscan.io/address/0x4463084c01ed22e8320d345b357721ae525db93f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 20
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Settle or expire trades before the MPC account takes real code, and have depositors settle before an ephemeral
  key account takes real code.
evidence_level: source
checks:
- id: detail-struct
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/interfaces/IBaseVault.sol
  lines:
  - 7
  - 13
  has: address ephemeralAssetAddress;
  says: TradeDetail records the amount, timeout, MPC key, ephemeral key and refund address
  for:
  - what
- id: deposit-hash
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 78
  - 82
  has: _tradeHashes[tradeId] = _getTradeHash(data);
  says: deposit stores the hash of the trade detail under the trade id
  for:
  - what
- id: trade-hash
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 127
  - 131
  has: return keccak256(abi.encode(data));
  says: the trade hash commits to every field of the detail, keys included
  for:
  - what
- id: presign-cmp
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 123
  - 128
  has: if (signer != detail.ephemeralAssetAddress) revert InvalidPresign();
  says: settlement requires the presign to recover to the trade's ephemeral key
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: mpc-cmp
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 131
  - 132
  has: if (signer != detail.mpc) revert InvalidMPCSign();
  says: settlement requires the MPC signature to recover to the trade's MPC key
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: presign-recover
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 133
  - 141
  has: keccak256(abi.encode(_PRESIGN, tradeId, infoHash)) ).recover(signature);
  says: the presign is recovered with ECDSA.recover over the presign digest
  for:
  - evidence-1
  - what
- id: mpc-recover
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 143
  - 151
  has: keccak256(abi.encode(_SETTLEMENT, protocolFee, keccak256(presign))) ).recover(signature);
  says: the MPC signature is recovered with ECDSA.recover over the settlement digest
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: oz-zero
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: oz-revert
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 174
  has: revert ECDSAInvalidSignature();
  says: an invalid recovery reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: settle-pay
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 142
  - 144
  has: _transfer(LOCKING_TOKEN, toAddress, settleAmount);
  says: settlement pays the remaining amount to toAddress
  for:
  - evidence-2
  - what
- id: toaddr
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  line: 98
  has: '@param toAddress The address of the selected PMM (`pmmRecvAddress`).'
  says: toAddress is the selected PMM's receive address
  for:
  - evidence-2
  - what
- id: settle-open
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 103
  - 133
  has: ) external override(BaseVault, IBaseVault) nonReentrant {
  says: settlement checks only the stored hash, timeout and two signatures, reading no msg.sender
  for:
  - notes
- id: claim-timeout
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  line: 169
  has: if (block.timestamp <= detail.timeout) revert ClaimNotAvailable();
  says: claim opens only after the trade's timeout
  for:
  - action
  - justification
  - what
- id: claim-pay
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  line: 173
  has: _transfer(LOCKING_TOKEN, detail.refundAddress, detail.amount);
  says: claim pays the deposit to the refund address
  for:
  - action
  - justification
  - what
  - whose
- id: claim-sim-a
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: claim(bytes32,(uint256,uint64,address,address,address))()
  args:
  - '0x9ac6d749871b203687e1c9fccf53a8d956f2643a7f4c418ef126b760915dd1d2'
  - - 10207359
    - 1749116243
    - '0x01707558a30601c277f0179fe6d82ba4ca099983'
    - '0x6d9290770a3fe495a0f4a0c31502e26925a48e47'
    - '0x8dc45464b72f3d8d980ac7c77e5f4da29ef270bd'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  says: claim for the first stored trade succeeds from a caller at the block
  for:
  - evidence-3
  - what
- id: claim-sim-b
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: claim(bytes32,(uint256,uint64,address,address,address))()
  args:
  - '0x2bd077955f2db480d899b4b2975371ae6a5c0ca96060b231204f06a418f3ed92'
  - - 10100521
    - 1749179743
    - '0x01707558a30601c277f0179fe6d82ba4ca099983'
    - '0x3df3ee4488e032b5c8ea20cbf483b08c286a4dda'
    - '0x8dc45464b72f3d8d980ac7c77e5f4da29ef270bd'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  says: claim for the second stored trade succeeds from a caller at the block
  for:
  - evidence-3
  - what
- id: settle-timeout
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: settlement(bytes32,uint256,address,(uint256,uint64,address,address,address),bytes,bytes)()
  args:
  - '0x9ac6d749871b203687e1c9fccf53a8d956f2643a7f4c418ef126b760915dd1d2'
  - 0
  - '0xbee0225697a311af58096ce2f03a2b65f1702f00'
  - - 10207359
    - 1749116243
    - '0x01707558a30601c277f0179fe6d82ba4ca099983'
    - '0x6d9290770a3fe495a0f4a0c31502e26925a48e47'
    - '0x8dc45464b72f3d8d980ac7c77e5f4da29ef270bd'
  - 0x
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x2af0c7f8'
  says: settlement for the first stored trade reverts with Timeout at the block
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4463084c01ed22e8320d345b357721ae525db93f'
  is: '20307880'
  says: the vault holds 20.30788 USDC at the block
  for:
  - evidence-3
  - what
  - whose
- id: locking
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: LOCKING_TOKEN()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's locking token is USDC
  for:
  - what
- id: hash-a
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: getTradeHash(bytes32)(bytes32)
  args:
  - '0x9ac6d749871b203687e1c9fccf53a8d956f2643a7f4c418ef126b760915dd1d2'
  is: '0x51fa5704aa58931dfc5986fc241961d4e68e271bb1079f6750e43bcd964c913b'
  says: the trade hash of the first deposit is stored at the block
  for:
  - evidence-3
  - what
- id: hash-b
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: getTradeHash(bytes32)(bytes32)
  args:
  - '0x2bd077955f2db480d899b4b2975371ae6a5c0ca96060b231204f06a418f3ed92'
  is: '0x641c12bea021e457eec04efeb39ff1aa9f5000836149f78e26f021b581123f14'
  says: the trade hash of the second deposit is stored at the block
  for:
  - evidence-3
  - what
- id: dep-a
  tx: '0x5269a6ad996dce7917520a7c121c7fbd53d3beae83beb8554e320fc0086f344b'
  to: '0x4463084c01ed22e8320d345b357721ae525db93f'
  ok: true
  says: the deposit at block 22,630,430 succeeded
  for:
  - what
- id: dep-b
  tx: '0x4eea4b5d96cc64b581053ee015176ba53e0d6395be226136629df08165ef7668'
  to: '0x4463084c01ed22e8320d345b357721ae525db93f'
  ok: true
  says: the deposit at block 22,635,679 succeeded
  for:
  - what
- id: logs-a
  logs: '0x4463084c01ed22e8320d345b357721ae525db93f'
  topic: '0xaa404b075ebdfc1c4da0d8398cf7dd96ab83e1ab262985ab6ad81f9f4ce81a6c'
  from: 22630430
  to: 22630430
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000009bc07f
  says: one Deposited event at block 22,630,430 carries the deposit amount
  for:
  - what
  - whose
- id: logs-b
  logs: '0x4463084c01ed22e8320d345b357721ae525db93f'
  topic: '0xaa404b075ebdfc1c4da0d8398cf7dd96ab83e1ab262985ab6ad81f9f4ce81a6c'
  from: 22635679
  to: 22635679
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000009a1f29
  says: one Deposited event at block 22,635,679 carries the deposit amount
  for:
  - what
  - whose
- id: no-1271
  selector: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: setproto
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 72
  - 79
  has: protocol = IProtocol(newProtocol);
  says: setProtocol replaces only the protocol address
  for:
  - notes
- id: deposit-open
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 50
  - 60
  has: if (block.timestamp > data.timeout) revert InvalidTimeout();
  says: deposit takes the caller as depositor and requires a timeout in the future
  for:
  - notes
- id: deposit-pull
  source: '0x4463084c01ed22e8320d345b357721ae525db93f'
  file: contracts/asset-chain/TokenVault.sol
  lines:
  - 70
  - 74
  has: IERC20(LOCKING_TOKEN).safeTransferFrom(
  says: deposit pulls the token from the depositor into the vault
  for:
  - whose
- id: proto-call
  call: '0x4463084c01ed22e8320d345b357721ae525db93f'
  fn: protocol()(address)
  is: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  says: the vault's protocol contract is 0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6
  for:
  - project
- id: proto-src
  source: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  file: contracts/asset-chain/OptimexProtocol.sol
  line: 10
  has: contract OptimexProtocol is AccessControlDefaultAdminRules, OptimexDomain {
  says: the vault's protocol contract is OptimexProtocol
  for:
  - project
- id: mpc-code
  code: '0x01707558a30601c277f0179fe6d82ba4ca099983'
  is: empty
  says: the MPC key account has no code at the block
  for:
  - notes
- id: mpc-nonce
  nonce: '0x01707558a30601c277f0179fe6d82ba4ca099983'
  is: 0
  says: the MPC key has never sent a transaction
  for:
  - notes
- id: eph-a-code
  code: '0x6d9290770a3fe495a0f4a0c31502e26925a48e47'
  is: empty
  says: the first trade's ephemeral key account has no code at the block
  for:
  - notes
- id: eph-b-code
  code: '0x3df3ee4488e032b5c8ea20cbf483b08c286a4dda'
  is: empty
  says: the second trade's ephemeral key account has no code at the block
  for:
  - notes
- id: across-user
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/AcrossAdapter.sol
  lines:
  - 167
  - 168
  has: if (signer != term.ephemeralAssetAddress) revert InvalidUserAuth();
  says: the bridge adapter checks the user's authorization signature against the ephemeral key
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4463084c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Optimex TokenVault 0x4463084c: settlement recovers the presign and settlement signatures with ECDSA
    and requires them to equal detail.ephemeralAssetAddress and detail.mpc stored per trade at deposit; no function
    replaces them and the contract is not a proxy. Passing pays the PMM the locked USDC; the vault holds 20.3 USDC
    from two expired trades (settlement reverts Timeout, claim refunds after the timeout). INFORMATIONAL PQ-17 migration
    notice, unfixed third-party: the PMM and depositors rely on the two fixed keys, the sender is neither signer,
    and a signer whose account takes real code cannot vouch in that call; settlement stalls while claim stays open.
    The team settles or expires trades before the MPC account takes real code and depositors settle before an ephemeral
    key takes real code. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settlement compares two ECDSA recoveries with the trade's stored ephemeral and MPC keys, which no function replaces; the sender is neither signer, so a signer with real code cannot vouch and the PMM goes unpaid (third-party)."
  claims: "fb947e33c72077f4de13abd54a3f093c1f115c0f3b7967934890f3979d389e8f"
related: []
---

## What happens

Settlement pays the PMM only on ECDSA signatures from the ephemeral key and MPC key fixed in the trade. If either account takes real code, settlement reverts. Claim refunds the deposit after the timeout; the PMM is unpaid and cannot make the signer vouch. The 20.3 USDC is from two expired trades.

## Evidence

- The [verified source](https://etherscan.io/address/0x4463084c01ed22e8320d345b357721ae525db93f#code) recovers the presign and MPC signatures with ECDSA and compares them with the trade's two keys.
- [A settled trade](https://etherscan.io/tx/0x47a5a426f0cf8d71ed267a2c0b04b7a9570fcb7d9ddab518604a2a5867ffa5e6) paid the selected PMM after both signatures recovered.
- The vault holds 20.3 USDC from two expired deposits; [claim](https://etherscan.io/tx/0x3d0c8c0c00663ed5e4eb990549d27c71196b103daa239439c090fc2c5746f5be) refunds one, settlement reverts.

## Reviewer notes

### Mechanism

TokenVault.deposit (TokenVault.sol 37-91) pulls USDC from the caller and stores _tradeHashes[tradeId] = keccak256(abi.encode(TradeDetail)) (78-82; BaseVault 127-131); TradeDetail holds amount, timeout, mpc, ephemeralAssetAddress and refundAddress (IBaseVault.sol 7-13). settlement (103-155) checks the stored hash and timeout, recovers the presign over Presign(tradeId, keccak256(toAddress, amount)) and the MPC signature over Settlement(totalFee, keccak256(presign)) with ECDSA.recover (BaseVault 133-151; ECDSA 148), requires them to equal detail.ephemeralAssetAddress and detail.mpc, then pays toAddress (the selected PMM) and the fee. No function writes _tradeHashes after deposit except deletes in settlement and claim; not a proxy; setProtocol changes only the protocol (BaseVault 72-79). claim (163-182) after timeout transfers detail.amount to detail.refundAddress with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so ECDSA.recover reverts (ECDSA 148-151, 172-173) and settlement fails. At the block the two stored trades (blocks 22,630,430 and 22,635,679; 10,207,359 and 10,100,521 units) are past their June 2025 timeouts: settlement reverts Timeout(), claim succeeds. Both keys have no code. Not covered: the depositor whose ephemeral key signs gains the refund and does not vouch; the unpaid PMM cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code; both recoveries use ECDSA.recover only (BaseVault.sol 133-151).
- Ruled out: a fixed gas amount or a break with nobody migrating: ECDSA.recover calls ecrecover directly (ECDSA.sol 148), which forwards all remaining gas.
- Ruled out: a rechecked signature (PQ-15): the presign and MPC signature are recovered in settlement, the call that pays the PMM; no earlier check or fallback relies on them.
- Ruled out: an upgrade or setter that replaces the keys: not a proxy (header facts); _tradeHashes is written only by deposit (82), deleted by settlement (136) and claim (172); setProtocol changes only the protocol address (BaseVault 72-79).
- Ruled out: a direct call that pays the PMM without a signature: settlement has no branch that skips the two recoveries (TokenVault.sol 117-144).
- Ruled out: a path closed for good: deposit (TokenVault.sol 37-91) is open to a caller naming itself in the trade input with a future timeout, so a new trade reopens settlement; at the block the two stored trades are past timeout (settlement reverts Timeout; claim succeeds) and the USDC balance is unchanged since block 23,104,873.
- Ruled out: an EIP-7702 delegation: it still recovers under EIP-8151 (eip ref); the finding needs real code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
