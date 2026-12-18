---
id: narratorshut-27048865-rotate-signer-before-migrating
format: 2
title: NarratorsHut mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop counting if the narrator's account takes real code; the owner can set a new
  narrator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x270488657c6724172372615ea8eb2802b233d41c'
  name: NarratorsHut
  code: verified
  code_url: https://etherscan.io/address/0x270488657c6724172372615ea8eb2802b233d41c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac9d54ca08740a608b6c474e5ca07d51ca8117fa'
value:
  usd: 1083
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Have the owner call setNarratorAddress with a new key before the narrator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x270488657c6724172372615ea8eb2802b233d41c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 25
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is first recovered with ECDSA (OpenZeppelin 4.x, available since v4.1)
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x270488657c6724172372615ea8eb2802b233d41c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: signer.staticcall(
  says: if ECDSA does not match, the signer is asked through ERC-1271 afterwards
  for:
  - justification
  - what
- id: modifier
  source: '0x270488657c6724172372615ea8eb2802b233d41c'
  file: contracts/NarratorsHut.sol
  lines:
  - 148
  - 154
  has: SignatureChecker.isValidSignatureNow(
  says: a mint reverts unless the narrator's signature checks
  for:
  - evidence-1
  - what
- id: setter
  source: '0x270488657c6724172372615ea8eb2802b233d41c'
  file: contracts/NarratorsHut.sol
  lines:
  - 257
  - 259
  has: function setNarratorAddress(address _narratorAddress) external onlyOwner {
  says: the owner replaces the narrator address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x270488657c6724172372615ea8eb2802b233d41c'
  file: contracts/NarratorsHut.sol
  lines:
  - 265
  - 271
  has: 'owner().call{value: balance}'
  says: the ETH balance is withdrawn to the owner
  for:
  - whose
- id: narrator
  call: '0x270488657c6724172372615ea8eb2802b233d41c'
  fn: narratorAddress()(address)
  is: '0x1cca4e4dd174750dff60670da08f410665d49a1f'
  says: the stored narrator is 0x1cca4e4d...
  for:
  - what
- id: narrator-code
  code: '0x1cca4e4dd174750dff60670da08f410665d49a1f'
  is: empty
  says: the narrator is a plain account without code
  for:
  - what
- id: owner
  call: '0x270488657c6724172372615ea8eb2802b233d41c'
  fn: owner()(address)
  is: '0xac9d54ca08740a608b6c474e5ca07d51ca8117fa'
  says: the owner is 0xac9d54ca...
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xac9d54ca08740a608b6c474e5ca07d51ca8117fa'
  is: empty
  says: the owner is a plain account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-old
  call: '0x270488657c6724172372615ea8eb2802b233d41c'
  fn: totalSupply()(uint256)
  is: 2958
  at: 16628363
  says: supply was 2,958 at block 16,628,363
  for:
  - what
- id: supply-mid
  call: '0x270488657c6724172372615ea8eb2802b233d41c'
  fn: totalSupply()(uint256)
  is: 2958
  at: 24700000
  says: supply was 2,958 at block 24,700,000
  for:
  - what
- id: supply-now
  call: '0x270488657c6724172372615ea8eb2802b233d41c'
  fn: totalSupply()(uint256)
  is: 2958
  says: supply is 2,958 at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27048865, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NarratorsHut mint signer must be replaced before its account takes real code. NarratorsHut mints
    only against a signature from its narrator address, checked with ECDSA first and then ERC-1271. The narrator
    is a plain account; if it takes real code, its signatures stop counting until the owner sets a new narrator.
    Supply has stayed at 2,958 since block 16,628,363. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness, whose operator. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires SignatureChecker on narratorAddress (NarratorsHut.sol:148-154); narrator is a no-code account; owner setNarratorAddress (257) rotates it; checks ok."
  claims: "e433c01b2fd8bc6315bbbf60e58f7d92cb8111f3294856966c528c474dfff85d"
related: []
---

## What happens

NarratorsHut mints only against a signature from its narrator address, checked with ECDSA first and then ERC-1271. The narrator is a plain account; if it takes real code, its signatures stop counting until the owner sets a new narrator. Supply has stayed at 2,958 since block 16,628,363.

## Evidence

- [mint](https://etherscan.io/address/0x270488657c6724172372615ea8eb2802b233d41c#code) is accepted only if SignatureChecker confirms the narrator's signature.
- [setNarratorAddress](https://etherscan.io/address/0x270488657c6724172372615ea8eb2802b233d41c#code) lets the owner replace the narrator; the owner is a plain account.

## Reviewer notes

### Mechanism

mint runs isValidMintSignature (NarratorsHut.sol 148-156), which calls OpenZeppelin 4.x SignatureChecker.isValidSignatureNow (marked 'Available since v4.1'): ECDSA.tryRecover and compare with narratorAddress (line 25-26), else staticcall isValidSignature on the narrator (30-33). The narrator is a plain account with nonce 0 at the block, so after an EIP-8151 migration to real code ecrecover returns nothing and the ERC-1271 fallback asks the new code. setNarratorAddress is onlyOwner (257-259); the owner has code size 0 and 140 transactions, so it can act. The sale flag is on, but total supply has not moved since 16,628,363 (2,958), so the mint path is dormant yet restartable by the narrator. The owner has no direct mint function, so this is not a signed-shortcut case. The ETH balance is withdrawable only to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner shortcut: no owner function mints or bypasses the signature (NarratorsHut.sol 235-283 lists only setters and withdraw).
- Ruled out: proxy or implementation: the contract is not a proxy and has no upgrade path (facts: upgradeable no).
- Ruled out: narrator is an EOA with no code, so no ERC-1271 path answers for it today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
