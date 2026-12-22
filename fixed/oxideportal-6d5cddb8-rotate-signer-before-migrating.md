---
id: oxideportal-6d5cddb8-rotate-signer-before-migrating
format: 2
title: Portal withdrawals stop if its enclave signer accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if enclave key accounts take real code; an enclave of the approved image can register
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  name: OxidePortal
  code: verified
  code_url: https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code
  copies: 7
  family: cb3cbb1929ffc47cb7ebd8bfc057c206
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a fresh enclave key with registerTee before any registered enclave key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa-w
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 794
  - 795
  has: address signer = ECDSA.recover(finalDigest, _teeSignature); _assertTeeActive(signer);
  says: the withdrawal finalization signature is recovered with ECDSA and must be a registered enclave key
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 757
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: a recovered address counts only if it has a stored enclave binding
  for:
  - evidence-1
  - justification
  - what
- id: pay-w
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 324
  - 334
  has: UNDERLYING.safeTransfer(_args.content.recipient, recipientAmount);
  says: withdraw checks the enclave signature, then pays the recipient
  for:
  - what
- id: refund-notes
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 444
  - 445
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature); _assertTeeActive(signer);
  says: the frozen-notes refund needs a registered enclave signature
  for:
  - evidence-1
  - what
- id: refund-dep
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 498
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: the frozen-deposit refund recovers an enclave signature with ECDSA
  for:
  - evidence-1
  - what
- id: refund-unproc
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 586
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: the unprocessed-deposit refund recovers an enclave signature with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: node_modules/@aztec/l1-artifacts/l1-contracts/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library asks the precompile only, with no ERC-1271 path
  for:
  - what
- id: underlying
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: UNDERLYING()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the escrowed token is DAI
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  is: 0
  says: the portal holds no DAI
  for:
  - what
- id: limit
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: GLOBAL_LIMIT()(uint256)
  is: '50000000000000000000000'
  says: the global deposit limit is 50,000 DAI
  for:
  - what
- id: cached
  storage: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  slot: 1
  is: '50000000000000000000000'
  says: the cached allowance still equals the global limit set at deployment
  for:
  - what
- id: mark
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/Caps.sol
  lines:
  - 33
  - 34
  has: $cachedAvailable = available - _amount;
  says: every usage lowers the cached allowance below the limit
  for:
  - what
- id: deposit-mark
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 279
  has: _markUsage(creditedAmount);
  says: every deposit marks usage
  for:
  - what
- id: deposit-from
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 283
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the escrow is the depositors' own DAI
  for:
  - whose
- id: owner
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - evidence-2
- id: approve
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 149
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves an enclave image
  for:
  - evidence-2
- id: register
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/lib/TEERegistrationLib.sol
  line: 288
  has: require(_approvedPcr0[pcr0Hash], Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash));
  says: a new key registers when its attestation shows an approved image
  for:
  - action
  - evidence-2
  - justification
- id: fresh
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/lib/TEERegistrationLib.sol
  line: 289
  has: require(_ptrs.timestamp + _maxAge * 1000 >= block.timestamp * 1000, Errors.TEERegistration__StaleTEEAttestation());
  says: the attestation must be fresh, so only a running enclave can register
  for:
  - evidence-2
- id: register-open
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 219
  - 227
  has: require($initialized, Errors.OxidePortal__Uninitialized());
  says: registerTee has no caller restriction, only the initialized flag
  for:
  - action
  - evidence-2
- id: pcr0
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $approvedTeePcr0(bytes32)(bool)
  args:
  - '0xc977083bec9bc0811bcfd07baab376c0ff7cb8f523460187fda31f207daba6f3'
  is: true
  says: an enclave image is approved
  for:
  - action
  - evidence-2
  - justification
- id: teeadded
  logs: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  topic: '0xe61ba07bd40d42f0e9f2baead279a2b153491c3f838d0da350df657b7c2fe46b'
  from: 25790000
  to: 25790999
  count: 2
  says: two enclave keys were registered after deployment
  for:
  - evidence-3
- id: tee1
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0x4c7bf4ce5e1aa5b120ce212ff1727bb367af9979'
  is: true
  says: the first enclave key is active
  for:
  - evidence-3
- id: tee2
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0xa0068a6cd96e50c5ade1ee018eddc79a35a6757d'
  is: true
  says: the second enclave key is active
  for:
  - evidence-3
- id: tee1-code
  code: '0x4c7bf4ce5e1aa5b120ce212ff1727bb367af9979'
  is: empty
  says: the first key's account has no code
  for:
  - evidence-3
- id: tee2-code
  code: '0xa0068a6cd96e50c5ade1ee018eddc79a35a6757d'
  is: empty
  says: the second key's account has no code
  for:
  - evidence-3
- id: frozen
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $frozen()(bool)
  is: false
  says: the portal is not frozen
  for:
  - notes
- id: init
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $initialized()(bool)
  is: true
  says: the portal is initialized
  for:
  - notes
- id: rollup
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: ROLLUP()(address)
  is: '0x91fF8bbD8Ebb07893010D50A48A1609e5EBd8E34'
  says: the rollup this portal serves
  for:
  - notes
- id: canonical
  call: '0x35b22e09ee0390539439e24f06da43d83f90e298'
  fn: getCanonicalRollup()(address)
  is: '0xE37A2663Cc9c119BA41572C40fAb0bbb23a5402f'
  says: the registry's canonical rollup is another one
  for:
  - notes
- id: freeze
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 373
  - 375
  has: require(address(canonicalRollup) != address(ROLLUP), Errors.OxidePortal__RollupStillCanonical());
  says: anyone can freeze once the rollup is no longer canonical
  for:
  - notes
- id: digest
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 791
  - 793
  has: abi.encodePacked(OxideConstants.TEE_SIG_DOMAIN_WITHDRAWAL_FINALIZED, _archiveRoot, _withdrawalId, _messageHash)
  says: the finalization digest names no particular enclave key
  for:
  - notes
- id: release
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 724
  - 727
  has: require(msg.sender == POOL, Errors.OxidePortal__NotPool());
  says: release is open to the reward pool only
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d5cddb8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OxidePortal: withdrawals and refunds pay only against an ECDSA signature from a registered enclave
    key, with no ERC-1271 path; anyone can register a new key through registerTee with a fresh attestation from
    the one image approved before ownership was renounced. Re-rated from LOW to INFORMATIONAL PQ-17 on the same
    root issue. Idle but open: no DAI or ETH, no deposit ever, its rollup no longer canonical, deposits still open.
    Two keys registered in blocks 25,790,000-25,790,999, both active and without code; later registrations were
    not read. The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and refunds pay only after ECDSA.recover of a registered enclave key (OxidePortal.sol:794-795, 444-445, 498, 586); registerTee with approved PCR0 adds keys, owner is zero"
  claims: "67adec835a80fdd8470e1181c9b2659ccb59dbb22849de4d84bdd80428988b95"
related: []
---

## What happens

Withdrawals and refunds from this portal pay out DAI only with an ECDSA signature from a registered enclave key. An enclave key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no DAI and has never taken a deposit.

## Evidence

- [withdraw and the refunds](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code) recover an enclave signature with ECDSA and require a registered key.
- The [owner](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#readContract) is the zero address, so no new image can be approved; registerTee still adds keys of the approved one.
- [Two registered enclave keys](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#events) are active, and neither account has code.

## Reviewer notes

### Mechanism

withdraw (and processWithdrawal for the reward pool) checks a proven checkpoint, then _validateWithdrawalTeeSignature hashes the finalization digest, recovers the signer with OpenZeppelin ECDSA.recover and requires $teeBindings[signer].pcr0Hash to be non-zero, then transfers DAI to the recipient. refundFrozenNotes, refundFrozenDeposit and refundUnprocessedDeposit, open once the portal is frozen, recover an enclave signature the same way. A key enters $teeBindings only through registerTee, which anyone can call with a fresh (one hour) AWS Nitro attestation whose PCR0 the owner approved; the address is the keccak of the enclave's secp256k1 public key. Approvals and bindings are append-only: no function removes a key. The owner renounced ownership, so approveTeePcr0 can no longer be called; one PCR0 approved before that stays approved. Under EIP-8151 a registered key whose account takes real code recovers nothing; withdrawals continue while another registered key signs, and an enclave running the approved image can register a new key. At the block the portal is initialized and not frozen, holds no DAI, and its cached allowance equals the global limit, which _markUsage lowers on every deposit, so it has never taken one.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an enclave key: the signed paths call ECDSA.recover, which calls ecrecover and nothing else.
- Ruled out: a second way to pay a withdrawal: release moves DAI without a signature, but only for the reward pool, which draws processor and prover tips; it pays no withdrawal.
- Ruled out: a signature another party already relied on: the finalization digest holds no enclave identity, so any registered key can sign it again, and it is checked in the same call that pays.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas forwarded.
- Ruled out: a closed path: the portal is not frozen and deposits stay open; its rollup is no longer the registry's canonical one, so anyone can freeze it, after which the refunds need an enclave signature too.
- Ruled out: the old row's mechanism (owners confirming a transaction) is a template match and is not what this code does.
- Ruled out: other enclave keys registered after block 25,790,999 were not read; the card names only the two it checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
