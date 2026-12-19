---
id: shareprotectedcollateraltoken-b928bd87-signed-shortcut-lost
format: 2
title: Silo protected deposit holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb928bd87a76decccf0ccbeefe50a327a359a86c3'
  name: ShareProtectedCollateralToken
  code: verified
  code_url: https://etherscan.io/address/0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5#code
  proxy_of: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  copies: 180
  family: 22a3700b71552db33c31566b02f87a76
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signer is recovered with ECDSA and compared with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guard
  source: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 172
  - 174
  has: NonReentrantLib.nonReentrant(_getSiloConfig());
  says: permit checks the silo config's reentrancy guard, then runs the OpenZeppelin permit
  for:
  - what
- id: guard
  call: '0x956cd4045a518ead3f0cabaabb95c74c508396c9'
  fn: reentrancyGuardEntered()(bool)
  is: 'false'
  says: the silo config's reentrancy guard is not entered at the block
  for:
  - what
- id: approve
  source: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 151
  has: function approve(address spender, uint256 value)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb928bd87a76decccf0ccbeefe50a327a359a86c3'
  fn: totalSupply()(uint256)
  is: '53251277621539082868000'
  says: protected deposit shares exist at the block
  for:
  - what
  - whose
- id: mint
  source: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  file: silo-core/contracts/utils/ShareCollateralToken.sol
  line: 14
  has: function mint(address _owner, address /* _spender */, uint256 _amount) external virtual override onlySilo
    {
  says: shares are minted by the silo to the depositor
  for:
  - whose
- id: silo-bal
  call: '0xb928bd87a76decccf0ccbeefe50a327a359a86c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b52c735a006abdaa6bcd9fe0bd30a485b5e3bc7'
  is: '0'
  says: the silo itself holds no shares
  for:
  - whose
- id: hook-bal
  call: '0xb928bd87a76decccf0ccbeefe50a327a359a86c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x62083b510e930438c591b30bfbfb939556bd9bf3'
  is: '0'
  says: the hook receiver holds no shares
  for:
  - whose
- id: name
  source: '0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5'
  file: silo-core/contracts/utils/ShareProtectedCollateralToken.sol
  line: 9
  has: contract ShareProtectedCollateralToken is ShareCollateralToken
  says: the verified contract is ShareProtectedCollateralToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b928bd87, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Permit ECDSA-only and live; a holder that takes real code keeps approve. PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Silo protected share token clone: permit ECDSA-only and live (guard not entered); approve works; whose users. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "e2cc0f7bac624a53751037efc41bf2f190f093f1aa79c81a065ec081a04da6f0"
related: []
---

## What happens

This Silo protected deposit token accepts permit signatures checked only with ECDSA, and the path is live: shares exist and the reentrancy guard is open. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Approve stays open to that holder.

## Evidence

- [permit](https://etherscan.io/address/0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5#code) recovers the signer with ECDSA and compares it with the owner; no ERC-1271 call.
- [approve](https://etherscan.io/address/0xfbc289d9e9f1cec70bb1e6eb3c6f839867fc0ce5#code) lets the holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of the ShareProtectedCollateralToken implementation 0xfbc289d9, initialized for silo 0x1b52c735 (name: Silo Finance Non-borrowable PT-USR-4SEP2025 Deposit, SiloId 135). ShareToken.permit (ShareToken.sol line 163) requires the silo config's cross-reentrancy guard to be off (line 172), then calls ERC20PermitUpgradeable.permit (OpenZeppelin 5), which checks the deadline and the owner's nonce, recovers with ECDSA.recover and reverts unless the result equals owner (lines 66-67); there is no isValidSignature fallback. Under EIP-8151 an owner whose account has real code recovers nothing. ShareToken.approve (line 151) sets the allowance by a direct call behind the same reentrancy guard. Shares are minted only by the silo (ShareCollateralToken.sol line 14) to depositors. The key is each holder's own, so nobody replaces it; the hook receiver can move shares without allowance (forwardTransferFromNoChecks) and act as the token (callOnBehalfOfShareToken), and the silo burns shares on withdrawal, so a holder also exits without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 180 addresses run this code.
- Ruled out: an ERC-1271 path: the permit code has none (ERC20PermitUpgradeable lines 49-71).
- Ruled out: a closed path: totalSupply is 53,251.28 shares and reentrancyGuardEntered() is false at the block; deadline and nonce are per signature.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all gas; the family has no replays listed.
- Ruled out: Other copies of the code (179 more addresses): this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
