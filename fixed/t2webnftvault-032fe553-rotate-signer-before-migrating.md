---
id: t2webnftvault-032fe553-rotate-signer-before-migrating
format: 2
title: Signing key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account moves to real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x032fe5530694afd2015e0c123bf8cd2d9265fdb2'
  name: T2WebNFTVault
  code: verified
  code_url: https://etherscan.io/address/0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283#code
  proxy_of: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  copies: 6
  family: b9816bf6d73a65d6c852275824e3a111
  upgradeable: 'yes'
  admin: '0x8880a88c61c0b25ceda83d9ac8b04aee5ee81fd1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key from an admin-role account before the signer account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  line: 1089
  has: contract T2WebNFTVault is
  says: the implementation's contract declaration
  for:
  - notes
- id: imp
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  line: 1177
  has: messageHash.verifySignature(signature_, _signer);
  says: importERC721Tokens verifies the signature against the stored signer
  for:
  - what
- id: ecrec
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  line: 1055
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  line: 1067
  has: require(recoverSigner(message, signature) == signer, "INVALID_SIGNATURE");
  says: the recovered address is compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  line: 1163
  has: function setSigner(address signer_) external onlyAdmin {
  says: setSigner replaces the signer and is limited by onlyAdmin
  for:
  - action
  - justification
  - what
- id: modif
  source: '0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283'
  file: T2WebNFTVault.sol
  lines:
  - 1137
  - 1142
  has: hasRole(DEFAULT_ADMIN_ROLE, _msgSender())
  says: onlyAdmin requires the admin role
  for:
  - action
  - justification
  - what
- id: sslot
  storage: '0x032fe5530694afd2015e0c123bf8cd2d9265fdb2'
  slot: '0x97'
  is: '0x000000000000000000000000f77e9f4f6b89690c8cfe990f04e2d0a816ec0f5c'
  says: the signer slot holds this address
  for:
  - what
- id: scode
  code: '0xf77e9f4f6b89690c8cfe990f04e2d0a816ec0f5c'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: snonce
  nonce: '0xf77e9f4f6b89690c8cfe990f04e2d0a816ec0f5c'
  is: 0
  says: the stored signer has sent no transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer account moves to real code; an admin can replace
    the key first.; the refuter was unsure, with these remarks the reader accepted as wording or stated limits:
    action/what-2: no holder of DEFAULT_ADMIN_ROLE was shown (proxy admin 0x8880 lacks it); setter liveness could
    not be checked.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner (T2WebNFTVault.sol:1163) is onlyAdmin (hasRole DEFAULT_ADMIN_ROLE); importERC721Tokens:1177 verifies via ecrecover against _signer; signer has no code, nonce 0."
  claims: "760348935a7c52f46b5120743d4322d7ded0a2089fbfbeb4feafd9de1091fed9"
related: []
---

## What happens

importERC721Tokens accepts a call only if the signature recovers, with ecrecover, to the stored signer. The stored signer has no code and has sent no transactions; setSigner, for admin-role accounts, replaces it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x9a87cdd66beb9a57eebe5e4aac3773a45cd0a283#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

imp: importERC721Tokens checks the signature against the stored signer. ecrec and cmp: the recovery is ecrecover and a plain address comparison. sslot, scode, snonce: the signer read, its code and its nonce. setter and modif: setSigner is restricted to an admin-role account.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271: cmp shows an address comparison only, with no call to the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
