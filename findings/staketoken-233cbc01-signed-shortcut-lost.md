---
id: staketoken-233cbc01-signed-shortcut-lost
format: 2
title: sTURTLE holders lose delegation by signature once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed delegation; a direct call still
  delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x233cbc0109475b5a85da23b997105fc16b73e7fc'
  name: StakeToken
  code: verified
  code_url: https://etherscan.io/address/0xe2a8cd0119426ba18da781442afd54be18375ec5#code
  proxy_of: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  copies: 2
  family: 6da3ba59b2fa1c25571299c4f6296afb
  upgradeable: 'yes'
  admin: '0x7c329f3269d47ab58ef225f9f4a1f488dfd48825'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Delegate by calling delegate directly, not by signature, once your account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: dbs
  source: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 177
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-sel
  selector: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code exposes delegateBySig
  for:
  - what
- id: symbol
  call: '0x233cbc0109475b5a85da23b997105fc16b73e7fc'
  fn: symbol()(string)
  is: sTURTLE
  says: the token's symbol is sTURTLE
  for:
  - what
- id: supply
  call: '0x233cbc0109475b5a85da23b997105fc16b73e7fc'
  fn: totalSupply()(uint256)
  is: '255937183360726505373078'
  says: the token has holders at the block
  for:
  - notes
- id: permit-bytes
  source: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  file: src/StakeToken.sol
  line: 87
  has: owner.isValidSignatureNow(hash, signature)
  says: permit(bytes) checks the signature with SignatureChecker
  for:
  - evidence-2
- id: sigchecker
  source: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 23
  - 27
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: a signer with code is asked through ERC-1271
  for:
  - evidence-2
- id: erc1271-bytes
  bytecode: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  has: 0b135d3f
  says: the code holds the ERC-1271 selector in its shifted form
  for:
  - evidence-2
- id: nontransfer
  source: '0xe2a8cd0119426ba18da781442afd54be18375ec5'
  file: src/StakeToken.sol
  lines:
  - 117
  - 119
  has: revert TokenNonTransferable();
  says: any transfer between two holders reverts
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-233cbc01, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: sTURTLE: delegateBySig checks only ECDSA, so a holder whose account takes real code loses delegation
    by signature but can still call delegate directly. Its permits move nothing, since transfers between holders
    revert. PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA.recover only (VotesUpgradeable.sol:177-184) and delegate by direct call stays open (158-161); StakeToken overrides neither"
  claims: "913acc3c0886b6a7c45537a0eaa28f0a573a7597d320e9223b0d16c205fab3b8"
related: []
---

## What happens

This staked token, sTURTLE, lets a holder delegate its voting power with an ECDSA signature or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe2a8cd0119426ba18da781442afd54be18375ec5#code) recovers the signer with ECDSA only; delegate lets the holder delegate by a direct call.
- The token's own [permit](https://etherscan.io/address/0xe2a8cd0119426ba18da781442afd54be18375ec5#code) asks a holder with code through ERC-1271, and transfers between holders revert.

## Reviewer notes

### Mechanism

The proxy runs StakeToken (OpenZeppelin 5 ERC20Votes and ERC20Permit, UUPS). delegateBySig (VotesUpgradeable lines 166-185) recovers the signer with ECDSA.recover and delegates the signer's votes; under EIP-8151 a signer with real code recovers nothing, so the call reverts. delegate (lines 158-161) delegates msg.sender's votes with no signature. The inherited permit(v,r,s) (ERC20PermitUpgradeable lines 49-72) is ECDSA only; StakeToken's own permit(bytes) (lines 78-92) uses SignatureChecker, which asks a signer with code through ERC-1271 (lines 23-27). Allowances move nothing: _update reverts any transfer between two non-zero addresses (lines 117-119), so transferFrom always reverts. Mint, burn and upgrades are owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for delegateBySig: it calls ECDSA.recover only (lines 177-184); ERC-1271 exists only in permit(bytes), whose selector 0x1626ba7e appears in the code in its shifted form 0b135d3f.
- Ruled out: a lost right: delegate keeps the same act open by a direct call, and the token cannot be transferred, so the ECDSA-only permit(v,r,s) grants allowances that move nothing.
- Ruled out: something breaking with nobody migrating: no fixed gas amount to the precompile, and the dossier lists no replays or recoveries for this code.
- Ruled out: an unused address: the token has a non-zero supply and 33 transactions in the 90 days to the block; the one other copy of the code is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
