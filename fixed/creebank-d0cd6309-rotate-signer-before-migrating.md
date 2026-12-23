---
id: creebank-d0cd6309-rotate-signer-before-migrating
format: 2
title: CREEBank's signed claims stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  name: CREEBank
  project: creebank
  code: verified
  code_url: https://etherscan.io/address/0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd915637086d392cc9bfd2bdfc0018dc94aed71d3'
value:
  usd: 234
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa-withdraw
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 254
  has: return signingAddress == ECDSA.recover(
  says: signed withdrawals and transfers are accepted only when ECDSA recovers the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-flip
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 311
  has: return signingAddress == ECDSA.recover(
  says: a safe-mode switch is accepted only when ECDSA recovers the stored signing key
  for:
  - evidence-1
  - what
- id: ecdsa-claim
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 447
  has: return signingAddress == ECDSA.recover(
  says: a reward claim is accepted only when ECDSA recovers the stored signing key
  for:
  - evidence-1
  - what
- id: claim-verify
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 463
  has: require(verifySignatureForClaim(
  says: claimRewardsFromCREEBank requires the signature check
  for:
  - what
- id: withdraw-verify
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 207
  has: require(verifySignatureForWithdraw(msg.sender, msg.sender, _amount, _timestamp, _dynamicFee, signature)
  says: withdrawFromCREEBank requires the signature check
  for:
  - what
- id: safemode-block
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 181
  has: require( !accounts[msg.sender].safeMode , "Account in safeMode!");
  says: the unsigned withdraw refuses an account in safe mode
  for:
  - what
- id: flip-line
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  lines:
  - 268
  - 276
  has: accounts[_recipient].safeMode = !accounts[_recipient].safeMode;
  says: flipSafeMode switches safe mode after the signature check
  for:
  - what
- id: oz-recover
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  lines:
  - 114
  - 116
  has: signingAddress = newSigningAddress;
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  fn: owner()(address)
  is: '0xd915637086d392cc9bfd2bdfc0018dc94aed71d3'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd915637086d392cc9bfd2bdfc0018dc94aed71d3'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xd915637086d392cc9bfd2bdfc0018dc94aed71d3'
  is: 10
  says: the owner has sent transactions
  for:
  - evidence-2
- id: signer
  call: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  fn: getSigningAddress()(address)
  from: '0xd915637086d392cc9bfd2bdfc0018dc94aed71d3'
  is: '0x8a36df0d23511b45bfce80f3a08d0fe285ea07c7'
  says: the stored signing key
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x8a36df0d23511b45bfce80f3a08d0fe285ea07c7'
  is: empty
  says: the signing key's account has no code
  for:
  - evidence-2
- id: open
  call: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  fn: isBankOpen()(bool)
  is: true
  says: the bank is open, so claims and transfers are not switched off
  for:
  - what
- id: checkin
  call: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  fn: lastServerCheckin()(uint256)
  is: 23134554
  says: the last block at which a signed call or an owner check-in ran
  for:
  - evidence-3
  - what
- id: checkin-withdraw
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 213
  has: lastServerCheckin = block.number;
  says: a signed withdrawal records its block
  for:
  - what
- id: checkin-flip
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 274
  has: lastServerCheckin = block.number;
  says: a safe-mode switch records its block
  for:
  - what
- id: checkin-transfer
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 356
  has: lastServerCheckin = block.number;
  says: a signed transfer records its block
  for:
  - what
- id: checkin-claim
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 469
  has: lastServerCheckin = block.number;
  says: a reward claim records its block
  for:
  - evidence-3
  - what
- id: checkin-update
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 525
  has: lastServerCheckin = block.number;
  says: a signed reward record update records its block
  for:
  - what
- id: checkin-owner
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  lines:
  - 122
  - 124
  has: lastServerCheckin = block.number;
  says: the owner's check-in is the only other writer of that record
  for:
  - what
- id: claim-tx
  tx: '0x39c0413588594e06473db82640de9c4724e17af98c7bd1373777f033341d678d'
  to: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  ok: true
  says: a successful claimRewardsFromCREEBank call at block 23,134,554
  for:
  - evidence-3
- id: deposits
  call: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  fn: totalDeposited()(uint256)
  is: 358434622039544880906862
  says: users' CREE deposits recorded in the contract
  for:
  - whose
- id: deposit-line
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 148
  has: accounts[_recipient].totalAmount += _amount;
  says: deposits are credited to the depositor's account
  for:
  - whose
- id: eth-owner
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  lines:
  - 612
  - 615
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner alone can take the ETH the contract holds
  for:
  - whose
- id: team
  source: '0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017'
  file: contracts/CREEBank.sol
  line: 15
  has: /// @custom:security-contact security@creebank.org
  says: the verified source names CREEBank as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0cd6309, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CREEBank: reward claims and signed safe-mode exits need an ECDSA signature from one stored key,
    0x8a36…07c7 (no code), with no ERC-1271 path; the owner 0xd915…71d3 (no code, nonce 10) can replace it with
    setSigningAddress. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue: those paths stop only if
    the key''s account takes real code. The bank is open; the last signed call was at block 23,134,554. Holds users''
    deposits (about 358k of 545k CREE, unpriced) and 0.13 ETH only the owner withdraws, so whose is mixed. The refuter
    agreed; which accounts sit in safe mode is not read.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All five signed paths compare ECDSA.recover with stored signingAddress (CREEBank.sol:254,311,447), owner EOA can reset it via setSigningAddress (114-116); node checks all ok"
  claims: "3ebcb44fb78e32121111f01421e269fa1f13df84eee5271e23b7782c262ace1b"
related: []
---

## What happens

CREEBank pays reward claims, and lets accounts in safe mode withdraw or leave it, only with a signature from one stored key. If that key's account takes real code, these calls fail until the owner sets a new key. The bank is open, but no signed call has run since block 23,134,554.

## Evidence

- The [verified source](https://etherscan.io/address/0xd0cd6309e8750b4eddc1023a66e42f5caa9c0017#code) compares the stored signing key with the address ECDSA recovers; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xd915637086d392cc9bfd2bdfc0018dc94aed71d3), an account without code, can replace the key with setSigningAddress; the key in use has no code either.
- The last signed call was a [reward claim](https://etherscan.io/tx/0x39c0413588594e06473db82640de9c4724e17af98c7bd1373777f033341d678d) at block 23,134,554, the block the contract still records as its last check-in.

## Reviewer notes

### Mechanism

Five functions take a signature: withdrawFromCREEBank, flipSafeMode, transferToFromCREEBank, claimRewardsFromCREEBank and addClaimedRewardsFromCREEBank. Each builds an Ethereum-signed-message hash of the call's fields (sender, amounts, a block number at most 240 blocks old, a fee) and accepts it only if ECDSA.recover returns the stored signingAddress; the signature hash is then marked used and lastServerCheckin is set to the current block. setSigningAddress (onlyOwner) replaces signingAddress. An account in safe mode cannot use withdraw or transferTo (both require safeMode false), and safe mode is flipped only by flipSafeMode, so such an account leaves only through a signature. Reward claims have no unsigned path. At block 26,438,999: owner 0xd915...71d3 has no code and nonce 10; signingAddress (read through getSigningAddress from the owner, and slot 17) is 0x8a36...07c7, no code, nonce 0, the address recovered in the claim of block 23,134,554; isBankOpen is true; claimMilestone 10,000 CREE against 510.49 claimed; 14 depositors with 358,434.6 CREE recorded as deposits; lastServerCheckin 23,134,554.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the five verify functions call only ECDSA.recover (lines 254, 311, 447, 580), and the library calls ecrecover alone (ECDSA.sol line 142).
- Ruled out: A direct path for the same acts: withdraw and transferTo need no signature but refuse accounts in safe mode (lines 181, 328); claims and leaving safe mode have none.
- Ruled out: A fixed gas amount: the library uses the Solidity ecrecover call, which forwards the gas it needs; the dossier lists no replays and no fixed recovery gas.
- Ruled out: A signature another party already relies on: each signature is checked in the same call that uses it and expires after about 240 blocks, so it is not checked later on chain.
- Ruled out: Not an implementation behind proxies: the address has its own owner, signer, deposits and a real claim transaction; the dossier lists no copies or proxies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
