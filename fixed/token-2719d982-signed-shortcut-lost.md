---
id: token-2719d982-signed-shortcut-lost
format: 2
title: Permit and delegateBySig stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Two signed paths recover with ECDSA only; the holder's direct approve and delegate calls need no
  signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xa1937ae7b8078b100728daffed25c04591e0416b#code
  proxy_of: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  copies: 2
  family: edee9c3d3c94fd9926760ec55b269e89
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve and delegate directly, not permit or delegateBySig, once your account takes real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: function permit(
  says: the signed approval function is permit
  line: 49
  for:
  - what
- id: permit-body
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers its signer with ECDSA and calls no ERC-1271 function
  lines:
  - 49
  - 72
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  line: 67
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: _approve(owner, spender, value);
  says: a matching signature sets the owner's approval for the spender
  line: 71
  for:
  - evidence-1
  - what
- id: recover-lib
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  line: 142
  for:
  - what
- id: recover-call
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: = tryRecover(hash, v, r, s);
  says: ECDSA.recover goes through tryRecover, which calls ecrecover
  line: 155
  for:
  - what
- id: approve-fn
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: function approve(address spender, uint256 value)
  says: the direct approval function is approve
  line: 155
  for:
  - what
- id: approve-caller
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: address owner = _msgSender();
  says: approve acts for the caller
  line: 156
  for:
  - evidence-3
- id: approve-act
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: _approve(owner, spender, value);
  says: approve sets the caller's approval with no signature
  line: 157
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sig-fn
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: function delegateBySig(
  says: the signed delegation function is delegateBySig
  line: 165
  for:
  - what
- id: sig-body
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: address signer = ECDSA.recover(
  says: the whole delegateBySig body recovers its signer with ECDSA and calls no ERC-1271 function
  lines:
  - 165
  - 184
  for:
  - evidence-2
  - justification
  - what
- id: sig-act
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  line: 183
  for:
  - evidence-2
  - what
- id: delegate-fn
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: function delegate(address delegatee)
  says: the direct delegation function is delegate
  line: 157
  for:
  - what
- id: delegate-caller
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: address account = _msgSender();
  says: delegate acts for the caller
  line: 158
  for:
  - evidence-3
- id: delegate-act
  source: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes with no signature
  line: 159
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0xa1937ae7b8078b100728daffed25c04591e0416b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: supply
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: total supply reads 1e28
  for:
  - what
- id: permit-ok
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xFCAEF70A78Cf91446aD466adA651277DD3f45778'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x69631b1d6d4da4fd91c162a7c837ccb2490b64eb57f13cc32dd3f213ad9a6907'
  - '0x67861f368046fd76982b70667c0c6bb8063e737d7e538e95b84462c97d1456eb'
  is: 0x
  says: a permit signed by a test key for its own address is accepted
  for:
  - what
- id: permit-bad
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x69631b1d6d4da4fd91c162a7c837ccb2490b64eb57f13cc32dd3f213ad9a6907'
  - '0x67861f368046fd76982b70667c0c6bb8063e737d7e538e95b84462c97d1456eb'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner reverts as an invalid signer
  for:
  - what
- id: permit-bad-stub
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x69631b1d6d4da4fd91c162a7c837ccb2490b64eb57f13cc32dd3f213ad9a6907'
  - '0x67861f368046fd76982b70667c0c6bb8063e737d7e538e95b84462c97d1456eb'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: with code at that owner that answers the ERC-1271 magic value the same call reverts the same way
  for:
  - what
- id: sig-ok
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 0
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x221d1438e4f80689b4693014f1a1a60a4d4900e0f29fa3679e05b300ca085e2a'
  - '0x4c1264583e62c66eb0e14df684d7fe96c78ab2fa93cda00e8efd5c4d0d787589'
  is: 0x
  says: a delegateBySig signed by a test key is accepted
  for:
  - what
- id: approve-direct
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0xFCAEF70A78Cf91446aD466adA651277DD3f45778'
  is: true
  says: the holder's own approve call returns true
  for:
  - notes
- id: delegate-direct
  call: '0x2719d9821c416ee1ccd090e83bde299c2ecc5657'
  fn: delegate(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0xFCAEF70A78Cf91446aD466adA651277DD3f45778'
  is: 0x
  says: the holder's own delegate call succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x2719d982, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Two signed paths recover with ECDSA only; the holder''s direct approve and
    delegate calls need no signature.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:49-72, signer != owner at 67) and delegateBySig (VotesUpgradeable.sol:165-184) recover via ECDSA/ecrecover; no isValidSignature; direct approve/delegate at 157/159."
  claims: "9a3ef645e38bb204d036a53dcf263b1795083eb4c7b8425db7fa01590f375e06"
related: []
---

## What happens

permit recovers its signer with ECDSA, requires the owner to match, then approves. delegateBySig recovers with ECDSA and delegates that signer's votes. Neither asks ERC-1271; approve and delegate by the holder need no signature. A valid signature is accepted; total supply reads 1e28.

## Evidence

- [permit](https://etherscan.io/address/0xa1937ae7b8078b100728daffed25c04591e0416b#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [delegateBySig](https://etherscan.io/address/0xa1937ae7b8078b100728daffed25c04591e0416b#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve](https://etherscan.io/address/0xa1937ae7b8078b100728daffed25c04591e0416b#code) and delegate act for the caller with no signature.

## Reviewer notes

### Mechanism

permit-body and sig-body recover the signer through the ECDSA library (recover-lib, recover-call); permit-cmp compares it with the owner and permit-approve approves; sig-act delegates the recovered signer's votes. approve-act and delegate-act do the same acts for the caller. no-1271 and the permit-bad / permit-bad-stub pair (same call, with and without answering code at the owner) show no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: no-1271 reads no isValidSignature function, and permit-bad and permit-bad-stub revert the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
