---
id: paymaster-141a05ef-rotate-signer-before-migrating
format: 2
title: Paymaster signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant, with no entry point deposit; once funded, it stops if the signer key takes real code. The
  owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  name: Paymaster
  code: verified
  code_url: https://etherscan.io/address/0x141a05efc8e2fd76adcba43cec83ec82c6f90203#code
  copies: 2
  family: 275f4a9b3e0f409ccd926c6f1bbe6f9a
  upgradeable: 'no'
  admin: '0xec4a97ba3a94c47a80e6decf1cd0aa8dba7606e0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/Paymaster.sol
  line: 103
  has: if (signer != ECDSA.recover(hash, signature)) {
  says: the paymaster signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/Paymaster.sol
  line: 131
  has: bool success = SafeTransferLib.trySafeTransferFrom(token, sender, treasury, amount);
  says: after the operation the signed token amount is pulled from the sender to the treasury
  for:
  - notes
- id: ecdsa-zero
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: recover reverts on an invalid signature, so a zero recovery reverts the validation
  for:
  - justification
  - what
- id: setter
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/Paymaster.sol
  lines:
  - 145
  - 149
  has: function updateSigner(address newSigner) external onlyOwner { if (newSigner == address(0)) revert ZeroAddressSigner();
    signer = newSigner;
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: owner()(address)
  is: '0xec4a97Ba3A94c47A80e6decf1cd0AA8dbA7606E0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: safe-version
  call: '0xec4a97ba3a94c47a80e6decf1cd0aa8dba7606e0'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0xec4a97ba3a94c47a80e6decf1cd0aa8dba7606e0'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two owners to act
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0xec4a97ba3a94c47a80e6decf1cd0aa8dba7606e0'
  fn: getOwners()(address[])
  is:
  - '0x9331F44a9e76ca4637b78265771Dc811fd89bCA6'
  - '0x7bf1271c03cc7366A556d97f8d16246c8F90499E'
  - '0xD4F0396B3625f5594573b053d36701Db86953EB1'
  - '0x1570D22b8A87B8931F4c2dD8D4B5fe7B386FE06D'
  says: the owner Safe has four owners
  for:
  - evidence-2
- id: signer
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: signer()(address)
  is: '0x5437edBb73bCBbAd2c7fE2cca23969E3b8E5baA4'
  says: the stored signer at the block
  for:
  - what
- id: eoa
  code: '0x5437edbb73bcbbad2c7fe2cca23969e3b8e5baa4'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: deposit
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's deposit at the entry point is 0
  for:
  - justification
  - what
- id: ep
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the entry point is EntryPoint v0.6
  for:
  - notes
- id: ep-deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  is: 0
  says: the entry point holds no deposit for this paymaster
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  is: 0
  says: the paymaster holds no ETH
  for:
  - notes
- id: only-ep
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/core/BasePaymaster.sol
  line: 114
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the entry point may call validation
  for:
  - notes
- id: sel
  selector: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code answers EntryPoint v0.6's validatePaymasterUserOp selector 0xf465c77e
  for:
  - notes
- id: no-upgrade
  selector: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall
  for:
  - notes
- id: no-upgrade2
  selector: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo
  for:
  - notes
- id: ep-deposits
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: deposits(address)(uint112,bool,uint112,uint32,uint48)
  args:
  - '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  is:
  - '0'
  - 'false'
  - '0'
  - '0'
  - '0'
  says: the entry point records no deposit and no stake for this paymaster (deposit, staked, stake, unstakeDelaySec,
    withdrawTime)
  for:
  - justification
  - what
- id: fund
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/core/BasePaymaster.sol
  lines:
  - 66
  - 67
  has: 'function deposit() public payable { entryPoint.depositTo{value: msg.value}(address(this));'
  says: anyone can fund the paymaster's entry point deposit
  for:
  - justification
  - what
- id: stake
  source: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  file: src/v0.6/core/BasePaymaster.sol
  lines:
  - 84
  - 85
  has: 'function addStake(uint32 unstakeDelaySec) external payable onlyOwner { entryPoint.addStake{value: msg.value}(unstakeDelaySec);'
  says: the owner can add stake at the entry point
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: updateSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xec4a97ba3a94c47a80e6decf1cd0aa8dba7606e0'
  is: []
  says: the owner Safe can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x141a05efc8e2fd76adcba43cec83ec82c6f90203'
  fn: updateSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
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
- who: r-141a05ef, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Paymaster 0x141a05ef (EntryPoint v0.6 verifying paymaster, verified source, not upgradeable).
    _validatePaymasterUserOp compares the stored signer with OZ 5.1 ECDSA.recover; a zero recovery reverts, so if
    the signer 0x5437edBb (no code at block 26438999) takes real code, every validation reverts; an EIP-7702 delegation
    keeps working. No ERC-1271 path. updateSigner is onlyOwner; owner() is a Safe 1.4.1, threshold 2 of 4, pendingOwner
    zero. Dormant at block 26438999: EntryPoint balanceOf 0 and deposits() all zero (no deposit, not staked), paymaster
    holds no ETH, so it sponsors nothing today. Anyone can fund it with public deposit(); the owner Safe can addStake.
    INFORMATIONAL, PQ-17 rotate-signer-before-migrating, migration notice: replace the signer with updateSigner
    before moving that key to real code. A refuter objected; the author corrected the card, and the refuter then
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Paymaster.sol:103 requires the stored ECDSA signer; updateSigner permits rotation, and pinned checks confirm zero deposit and stake, a live signer and Safe ownership; no duplicate exists."
  claims: "5b241e7d54f40f27897e75be96cfa21fee285e2ab5d38ee6c9c4729d9dae427a"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "252cb2f69f1130b43f6c48820af33423c7d6e510bf20f900de33fcd28145533f"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: covered holds: updateSigner is onlyOwner and the owner Safe replaces the signer (owner call ok, stranger reverts 0x118cdaa7), so a missing unfixed is correct."
  claims: "29e1ca570ca090ef8420936ce7adf5e76d4af9f680642b068495be5ba0b15b91"
related: []
---

## What happens

The paymaster pays gas for user operations one stored key signs with ECDSA; it is dormant, with no deposit or stake at the entry point. If that key's account takes real code, validation reverts once it is funded: the recovery runs before any code of the signer.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x141a05efc8e2fd76adcba43cec83ec82c6f90203#code) recovers the signature with ECDSA and requires the stored signer.
- [updateSigner](https://etherscan.io/address/0x141a05efc8e2fd76adcba43cec83ec82c6f90203#code) lets the owner, a Safe needing 2 of 4 owners, replace the signer.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster.sol, lines 25-32) accepts calls from the entry point 0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789 only (line 114). _validatePaymasterUserOp (Paymaster.sol, lines 88-112) hashes the operation, chain, this address, the sender's nonce, the validity window, token and amount, and compares the stored signer with ECDSA.recover of the 65-byte signature (line 103). OpenZeppelin 5.1 ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol lines 148-151, 172-173), so under EIP-8151 a signer with real code makes every validation revert. _postOp then pulls the signed token amount from the sender to the treasury (line 131). updateSigner (lines 145-149) is onlyOwner; the owner is a Safe 1.4.1 with threshold 2 of 4 owners, and pendingOwner is zero. At the block the signer is an account without code, the paymaster holds no ETH and its deposit at the entry point is 0; deposit() is public (BasePaymaster.sol lines 66-68).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _validatePaymasterUserOp has none (Paymaster.sol lines 88-112).
- Ruled out: a path without the signer: _validatePaymasterUserOp is the only validation, and every sponsored operation needs the signature.
- Ruled out: key unset: signer() is 0x5437edBb73bCBbAd2c7fE2cca23969E3b8E5baA4, non-zero and without code at the block.
- Ruled out: owner unable to act: owner() is a Safe 1.4.1 with threshold 2 and 4 owners; updateSigner has no delay.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover through ECDSA.recover with all gas forwarded; no gas amount is fixed.
- Ruled out: upgrade: the contract is not a proxy and has no upgradeTo or upgradeToAndCall.
- Ruled out: sponsoring today: entry point balanceOf and deposits() for this paymaster are all zero at the block, so it pays for nothing until someone calls deposit(); the owner can also addStake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered by the census session ruling of 2026-12-27 (#5704), from AGENTS.md ruling 1 of 2026-12-23: the owner Safe replaces the signer with updateSigner behind onlyOwner, so unfixed: no-vouch is removed.
