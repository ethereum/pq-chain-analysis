---
id: mintererc1155-0aeaea7e-rotate-signer-before-migrating
format: 2
title: A future mint signer here must prepare before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints break only if the signer moves to real code without ERC-1271; an admin can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aeaea7ec7f6469914667bbe4fb6ab207f5fd1af'
  name: MinterERC1155
  code: verified
  code_url: https://etherscan.io/address/0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18#code
  proxy_of: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  copies: 2
  family: 6e6a7ea4bef81ee8696a059da79230cb
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a mint signer's account takes real code, give that code ERC-1271 or replace the signer with setMintSigner.
evidence_level: source
checks:
- id: sigcheck-call
  source: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  file: contracts/MinterERC1155.sol
  lines:
  - 183
  - 188
  has: SignatureCheckerUpgradeable.isValidSignatureNow(
  says: signedMint accepts a signature only if it is valid for the stored mintSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-first
  source: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  lines:
  - 26
  - 34
  has: ECDSAUpgradeable.tryRecover(hash, signature)
  says: ECDSA recovery is tried first; ERC-1271 on the signer is asked only when it does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-version
  source: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  line: 2
  has: OpenZeppelin Contracts v4.4.1
  says: the library is OpenZeppelin 4.4.1
  for:
  - evidence-1
- id: setter
  source: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  file: contracts/MinterERC1155.sol
  lines:
  - 89
  - 91
  has: function setMintSigner(address signer) public onlyAdmin {
  says: an ADMIN_ROLE holder replaces the mint signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-unset
  call: '0x0aeaea7ec7f6469914667bbe4fb6ab207f5fd1af'
  fn: mintSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no mint signer is set at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0x0aeaea7ec7f6469914667bbe4fb6ab207f5fd1af'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - 0
  is: '0x5e0c88236f7944b20F94b562B2e5C351a17014a5'
  says: ADMIN_ROLE is held by this account
  for:
  - action
  - justification
  - what
- id: admin-eoa
  code: '0x5e0c88236f7944b20f94b562b2e5c351a17014a5'
  is: empty
  says: the admin is an account without code
  for:
  - what
- id: admin-nonce
  nonce: '0x5e0c88236f7944b20f94b562b2e5c351a17014a5'
  is: 152
  says: the admin account has sent 152 transactions
  for:
  - what
- id: release
  source: '0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18'
  file: '@openzeppelin/contracts-upgradeable/finance/PaymentSplitterUpgradeable.sol'
  lines:
  - 133
  - 144
  has: AddressUpgradeable.sendValue(account, payment);
  says: the ETH the minter holds is paid out to its payees
  for:
  - whose
- id: payee
  call: '0x0aeaea7ec7f6469914667bbe4fb6ab207f5fd1af'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x810B989A295147809EC6Ec74828dA4AaCB364F78'
  says: the minter's payee is one set at initialization
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0aeaea7e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A clone of the verified MinterERC1155: signed mints use OpenZeppelin 4.4.1 SignatureChecker,
    ECDSA first and ERC-1271 second, so a future signer with real code but no ERC-1271 would be refused until an
    admin replaces it with setMintSigner. No signer is set at the block, but the single live ADMIN_ROLE holder can
    set one. Migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter agreed. Reader: no
    correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedMint/signedByServerMint check mintSigner via OZ 4.4.1 SignatureChecker (ECDSA then ERC-1271); setMintSigner is onlyAdmin; mintSigner is zero and the admin is a live EOA at the block"
  claims: "32de42d39a461e22b10ece8568744193e691d0e4ddb0f03bfe75ad473b5e0578"
related: []
---

## What happens

This minter accepts signed mint passes from one stored mint signer, trying ECDSA first and ERC-1271 second. No mint signer is set, so signed mints are off; an admin can set one. A signer whose account takes real code without ERC-1271 is refused; an EIP-7702 delegation keeps working.

## Evidence

- [signedMint](https://etherscan.io/address/0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18#code) checks mintSigner with OpenZeppelin 4.4.1 SignatureChecker, which tries ECDSA before ERC-1271.
- [setMintSigner](https://etherscan.io/address/0x8bf8f1384a58cb97b8dcedab7187a4031b4a5c18#code) lets an admin replace the signer, which is currently unset.

## Reviewer notes

### Mechanism

The address is a minimal clone of MinterERC1155 (0x8bf8...5c18). signedMint (lines 166-194, open only while the registry's project status is Whitelist) and signedByServerMint (lines 134-161, no status gate) call SignatureCheckerUpgradeable.isValidSignatureNow(mintSigner, hash, signature). That library (OpenZeppelin 4.4.1, lines 21-35) first runs ECDSA tryRecover and accepts if the result equals mintSigner, else staticcalls isValidSignature on mintSigner. Under EIP-8151 ecrecover returns nothing for a signer with real code, so only the ERC-1271 branch is left. setMintSigner (lines 89-91, onlyAdmin) replaces the key. At block 26,438,999 mintSigner is zero, so both signed paths reject everything (the zero address returns no ERC-1271 answer); ADMIN_ROLE has one member, an account without code with nonce 152, which can set a signer. The registry reports status Active, so public mint() is open without signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path that makes it not affected: OpenZeppelin 4.4.1 tries ECDSA first and asks ERC-1271 only when it fails, so a signer whose new code does not answer ERC-1271 loses the path (SignatureChecker lines 26-34).
- Ruled out: a path closed for good: mintSigner is unset, but an ADMIN_ROLE member without code (nonce 152) can call setMintSigner.
- Ruled out: a direct path for the same act: mintTo needs SERVER_MINTER_ROLE, which has no member at this block, and mints without payment, so it is not the signed mint.
- Ruled out: a rated issue: no fixed gas amount to the precompile in this code, no replays in the dossier, and no other party holds a signature checked later.
- Ruled out: the other address running this code (the family has two): not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
