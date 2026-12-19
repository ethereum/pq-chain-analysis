---
id: dmgtoken-ed918799-signed-shortcut-lost
format: 2
title: DMG token holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  name: DMGToken
  code: verified
  code_url: https://etherscan.io/address/0xed91879919b71bb6905f23af0a68d231ecf87b14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1130
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Tell holders that signed transfers, approvals and delegation stop once their account takes real code; direct
  calls keep working.
evidence_level: source
checks:
- id: ec-transfer
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 341
  has: address signatory = ecrecover(digest, v, r, s);
  says: transferBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ec-approve
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 363
  has: address signatory = ecrecover(digest, v, r, s);
  says: approveBySig recovers the signer with ECDSA
  for:
  - what
- id: ec-delegate
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 321
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - what
- id: direct-transfer
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 257
  has: function transfer(address dst, uint rawAmount) external returns (bool) {
  says: transfer acts for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 230
  has: function approve(address spender, uint rawAmount) external returns (bool) {
  says: approve acts for the caller without a signature
  for:
  - action
  - justification
  - what
- id: direct-delegate
  source: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  file: DMGToken.sol
  line: 302
  has: return _delegate(msg.sender, delegatee);
  says: delegate acts for the caller without a signature
  for:
  - action
  - justification
  - what
- id: fn-transferbysig
  selector: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  fn: transferBySig(address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has transferBySig
  for:
  - what
- id: fn-approvebysig
  selector: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  fn: approveBySig(address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has approveBySig
  for:
  - what
- id: fn-delegatebysig
  selector: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - what
- id: no-1271
  bytecode: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-matches
  call: '0xed91879919b71bb6905f23af0a68d231ecf87b14'
  fn: name()(string)
  is: 'DMM: Governance'
  says: the deployed code's name matches the verified source
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed918799, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMG token holders whose accounts take real code lose signed transfers. DMG lets a holder transfer,
    approve or delegate votes by an ECDSA signature. A holder whose account takes real code loses that signed path;
    an EIP-7702 delegation keeps working. The direct transfer, approve and delegate calls still work. Filed INFORMATIONAL
    PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferBySig/approveBySig/delegateBySig recover via ecrecover (DMGToken.sol:341,363,321), no ERC-1271, direct transfer/approve/delegate exist; all checks ok."
  claims: "caf8c02b5beffab0e618516a16212572693e16478b915dd9783c4decebc22edf"
related: []
---

## What happens

DMG lets a holder transfer, approve or delegate votes by an ECDSA signature. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working. The direct transfer, approve and delegate calls still work.

## Evidence

- [transferBySig](https://etherscan.io/address/0xed91879919b71bb6905f23af0a68d231ecf87b14#code) recovers the signer with ECDSA, with no ERC-1271 path.
- [transfer](https://etherscan.io/address/0xed91879919b71bb6905f23af0a68d231ecf87b14#code) does the same act with a direct call from the holder.

## Reviewer notes

### Mechanism

transferBySig (DMGToken.sol 338-348), approveBySig (360-375) and delegateBySig (318-327) each recover the signer with ecrecover over an EIP-712 digest, require the signer's own nonce, and act for that recovered address. No ERC-1271 call exists in the code. transfer (257), approve (230) and delegate (301) do the same acts for msg.sender. No owner, admin or upgrade function exists; the supply is set in the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with real code: neither isValidSignature selector is in the code.
- Ruled out: A direct path for each signed act: transfer, approve and delegate act for msg.sender (lines 257, 230, 301-302).
- Ruled out: Another code at this address: name() reads 'DMM: Governance', the constant of this source; the tool reads no proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
