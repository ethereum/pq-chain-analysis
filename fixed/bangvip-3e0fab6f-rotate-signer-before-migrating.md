---
id: bangvip-3e0fab6f-rotate-signer-before-migrating
format: 2
title: Whitelist signer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are checked with ECDSA against one stored address; its key must rotate before its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  name: BangVIP
  code: verified
  code_url: https://etherscan.io/address/0x3e0fab6f544b968f0db51c20ac8093e4445e7879#code
  copies: 3
  family: 55fcb7dab70c569b890883449d4ea41d
  upgradeable: 'no'
  admin: '0x708ef2443e61424fdf514c85fc677feef9b20da4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  says: the contract is declared BangVIP
  line: 11
  has: contract BangVIP is ERC721, Ownable, ReentrancyGuard {
  for:
  - name
- id: verify
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  says: the whole signature check compares the stored signing address with the ECDSA-recovered signer
  lines:
  - 81
  - 83
  has: function verifyAddressSigner(bytes32 messageHash, bytes memory signature) private view returns (bool) { return
    signingAdd == messageHash.toEthSignedMessageHash().recover(signature); }
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: ECDSA.sol
  says: the library's recover calls the ecrecover precompile
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  says: the mint function verifies the signature, and requires the result only when the whitelist flag is set
  lines:
  - 194
  - 197
  has: bool isWhitelisted = verifyAddressSigner(messageHash, signature); if (isWhitelistRequired) { require(isWhitelisted,
    "Whitelisting still required");
  for:
  - what
- id: sethead
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  says: transferOwnership is owner-only
  line: 290
  has: function transferOwnership(address newOwner) public override onlyOwner {
  for:
  - evidence-2
- id: setbody
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  says: transferOwnership sets the signing address to the new owner
  line: 293
  has: signingAdd = newOwner;
  for:
  - evidence-2
- id: signer
  call: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  fn: signingAdd()(address)
  is: '0x708ef2443e61424fdf514c85fc677feef9b20da4'
  says: the stored signing address reads this account
  for:
  - what
- id: owner
  call: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  fn: owner()(address)
  is: '0x708ef2443e61424fdf514c85fc677feef9b20da4'
  says: the owner reads the same account
  for:
  - what
- id: scode
  code: '0x708ef2443e61424fdf514c85fc677feef9b20da4'
  is: empty
  says: the signing account holds no code
  for:
  - what
- id: snonce
  nonce: '0x708ef2443e61424fdf514c85fc677feef9b20da4'
  is: 13
  says: the signing account has sent 13 transactions
  for:
  - what
- id: dnow
  call: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  data: '0x648bed80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e3241611b93e56d7541ddc4f517e7a90b631e6cd29740617682f9877de601ba14cd4d57592bc58253b01b279506488a84ddfa5a23da68c08b3c54a6943e384401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a zero-token mint with a signature from a throwaway key returns with the stored settings
  for:
  - what
- id: don
  call: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  data: '0x648bed80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e3241611b93e56d7541ddc4f517e7a90b631e6cd29740617682f9877de601ba14cd4d57592bc58253b01b279506488a84ddfa5a23da68c08b3c54a6943e384401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x3e0fab6f544b968f0db51c20ac8093e4445e7879':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000010101'
  reverts_with: Whitelisting still required
  says: the same call reverts once one storage slot is changed to require the whitelist
  for:
  - justification
  - what
- id: donsigner
  call: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  data: '0x648bed80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e3241611b93e56d7541ddc4f517e7a90b631e6cd29740617682f9877de601ba14cd4d57592bc58253b01b279506488a84ddfa5a23da68c08b3c54a6943e384401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x3e0fab6f544b968f0db51c20ac8093e4445e7879':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000010101'
        '0x0000000000000000000000000000000000000000000000000000000000000014': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with that slot changed and the signing address set to the throwaway key's account, the same call returns
  for:
  - notes
- id: flags
  storage: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  slot: 11
  is: '0x101'
  says: storage slot 0xb reads 0x101 at the block
  for:
  - what
- id: wlsrc
  source: '0x3e0fab6f544b968f0db51c20ac8093e4445e7879'
  file: BangVIP.sol
  lines:
  - 173
  - 174
  has: function setWhitelist(bool _isWhitelistRequired) external onlyOwner { isWhitelistRequired = _isWhitelistRequired;
  says: setWhitelist is owner-only and sets isWhitelistRequired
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
- who: r-0x3e0fab6f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are checked with ECDSA against one stored address; its key must
    rotate before its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verifyAddressSigner (BangVIP.sol:81-83), signingAdd = owner with no code and nonce 13, slot 0xb 0x101 returns and 0x10101 reverts, setWhitelist and transferOwnership owner-only."
  claims: "4ccfc30fe7e122f99afc2921a737884712fa9e0fdb31209b20db2ea3e968bd58"
related: []
---

## What happens

A mint checks an ECDSA signature against the stored signing address, which reads the owner's account (no code, 13 transactions sent). Slot 0xb reads 0x101 and a zero-token mint with a throwaway key's signature returns; with 0x10101 it reverts. The owner can call setWhitelist.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x3e0fab6f544b968f0db51c20ac8093e4445e7879#code) compares the stored signing address with the ECDSA-recovered signer.
- [transferOwnership](https://etherscan.io/address/0x3e0fab6f544b968f0db51c20ac8093e4445e7879#code) is owner-only and sets the signing address to the new owner.

## Reviewer notes

### Mechanism

verify: one comparison of the stored signing address with the recovered signer; ecrecover: the recovery is the precompile; mintcheck: the result is required only when the whitelist flag is set; flags, dnow, don, donsigner: slot 0xb reads 0x101, the call returns, and returns no more once the slot is changed to 0x10101; wlsrc, sethead, setbody: the owner-only setters; signer, owner, scode, snonce: the reads.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: the whole of verifyAddressSigner (verify) has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
