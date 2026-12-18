---
id: minter-66f7e3f2-rotate-signer-before-migrating
format: 2
title: NEXIA presale mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the signer's account takes real code; the admin can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x66f7e3f266927adb09638ae5beee19f23dbacd53#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the admin Safe set a new mint signer with setMintSigner before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 26
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is first recovered with ECDSA
  for:
  - justification
  - what
- id: erc1271
  source: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 31
  - 34
  has: signer.staticcall(
  says: if ECDSA does not match, the signer is asked through ERC-1271
  for:
  - justification
  - what
- id: signedmint
  source: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  file: contracts/Minter.sol
  lines:
  - 131
  - 136
  has: mintSigner,
  says: signedMint checks the signature against the stored mintSigner and reverts if invalid
  for:
  - evidence-1
  - what
- id: setter
  source: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  file: contracts/Minter.sol
  lines:
  - 88
  - 90
  has: function setMintSigner(address signer) public onlyAdmin {
  says: an admin replaces the mint signer
  for:
  - action
  - evidence-1
  - justification
- id: publicmint
  source: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  file: contracts/Minter.sol
  lines:
  - 150
  - 154
  has: require(saleIsActive
  says: public mint needs only the sale to be active, no signature
  for:
  - what
- id: signer
  call: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  fn: mintSigner()(address)
  is: '0x7c96d3f5cfffe7a939ab900bf9521025026ec1b3'
  says: the stored mint signer
  for:
  - what
- id: signer-eoa
  code: '0x7c96d3f5cfffe7a939ab900bf9521025026ec1b3'
  is: empty
  says: the mint signer is an account without code
  for:
  - justification
  - what
- id: sale-active
  call: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - what
- id: admin-role
  call: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xd032312a94e35f52b64fb37d395bdd32b002149a'
  is: true
  says: the Safe holds ADMIN_ROLE, which setMintSigner requires
  for:
  - action
  - justification
- id: admin-safe
  call: '0xd032312a94e35f52b64fb37d395bdd32b002149a'
  fn: getThreshold()(uint256)
  is: '1'
  says: the admin is a Safe that one owner out of six can drive
  for:
  - action
  - justification
- id: buyer-tx
  tx: '0xa84e1e361011ce9fea8f17a56380043a2e5cd8854ffe5fa6f651f225543a6502'
  to: '0x66f7e3f266927adb09638ae5beee19f23dbacd53'
  ok: true
  says: a buyer called the Minter's signedMint successfully in 2021
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-66f7e3f2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NEXIA presale mint signer must be replaced before its account takes real code. Minter''s presale
    function signedMint mints for buyers who bring a signature from one stored mint signer. If that signer''s account
    takes real code, its signatures stop counting unless the new code answers ERC-1271; an EIP-7702 delegation keeps
    working. Public mint is open at the block. Have the admin Safe set a new mint signer with setMintSigner before
    the current signer''s account takes real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Minter's presale function signedMint mints for buyers who bring a signature from one stored mint signer. If that signer's account takes real code, its signatures stop counting unless the new code answers ERC-1271; an EIP-7702 delegation keeps working. Public mint is open at the block.

## Evidence

- [signedMint](https://etherscan.io/address/0x66f7e3f266927adb09638ae5beee19f23dbacd53#code) checks the signature against the stored mintSigner, which setMintSigner replaces.
- [A presale buyer](https://etherscan.io/tx/0xa84e1e361011ce9fea8f17a56380043a2e5cd8854ffe5fa6f651f225543a6502) minted with a signature in December 2021.

## Reviewer notes

### Mechanism

signedMint (Minter.sol 118-142) passes the stored mintSigner and the hash of (sender, maxPermitted, nonce) to SignatureChecker.isValidSignatureNow (OpenZeppelin 4.4.0). That tries ECDSA.tryRecover and accepts if the recovered address equals the signer; otherwise it staticcalls isValidSignature on the signer and accepts only the ERC-1271 magic value. Under EIP-8151 a signer whose account holds real code recovers nothing, so only an ERC-1271 answer from its new code can pass. setMintSigner (88-90) is onlyAdmin; ADMIN_ROLE has one member, a Safe 1.3.0 (6 owners, threshold 1).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: SignatureChecker has one, but it asks the signer's new code, which an EOA's migration does not provide.
- Ruled out: direct path: public mint (saleIsActive) is open at the block at the same price and the same per-wallet limit; the admin can switch it off separately.
- Ruled out: path closed: signedMintIsActive is true at the block; the admin can flip it.
- Ruled out: key unset: mintSigner is set, has no code and nonce 0.
- Ruled out: the two latest calls of 2026 to this address came through Multicall3 and recovered nothing here; not cited.
- Ruled out: unreadable: who holds the signer's key (a fact no read shows).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
