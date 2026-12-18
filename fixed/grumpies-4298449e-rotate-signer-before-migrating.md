---
id: grumpies-4298449e-rotate-signer-before-migrating
format: 2
title: Grumpies mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowances stop counting if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4298449e248acdcb9da49bd452624b596ed56097'
  name: Grumpies
  code: verified
  code_url: https://etherscan.io/address/0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1#code
  proxy_of: '0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1'
  copies: 2
  family: 89862818a90ce022e61d6acac30f8b3e
  upgradeable: 'yes'
  admin: '0xe262aec27f9d6218c8def938faa56280f1e65b85'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the allowance signer with setAllowancesSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1'
  file: contracts/SignedAllowance.sol
  line: 86
  has: require(message.recover(signature) == signer, "!INVALID_SIGNATURE!");
  says: the recovered address must equal the signer, with no other path for a signer with real code
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1'
  file: contracts/SignedAllowance.sol
  lines:
  - 65
  - 66
  has: _validateSignature(account, nonce, signature, allowancesSigner());
  says: the signer compared with is the stored allowances signer
  for:
  - evidence-1
  - what
- id: use
  source: '0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1'
  file: contracts/Grumpies.sol
  line: 219
  has: _useAllowance(_msgSender(), tokenId, signature);
  says: publicMint spends an allowance through the signature check
  for:
  - what
- id: setter
  source: '0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1'
  file: contracts/Grumpies.sol
  line: 86
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: the owner can replace the allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4298449e248acdcb9da49bd452624b596ed56097'
  fn: allowancesSigner()(address)
  is: '0xE262aEC27F9d6218C8dEf938FAA56280F1E65b85'
  says: the stored signer is this account
  for:
  - what
- id: owner
  call: '0x4298449e248acdcb9da49bd452624b596ed56097'
  fn: owner()(address)
  is: '0xE262aEC27F9d6218C8dEf938FAA56280F1E65b85'
  says: the owner, who can call the setter, is the same account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: plain
  code: '0xe262aec27f9d6218c8def938faa56280f1e65b85'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: paused
  call: '0x4298449e248acdcb9da49bd452624b596ed56097'
  fn: saleState()(uint8)
  is: '0'
  says: the sale state is Paused (0)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4298449e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Grumpies mint signer must rotate its key before its account takes real code. Grumpies mints NFTs
    against ECDSA allowances signed by one stored key. Today that key is also the owner, a plain account. If that
    account takes real code, its allowances stop counting until a new signer is set; an EIP-7702 delegation keeps
    working. The sale is paused. Replace the allowance signer with setAllowancesSigner before its account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Grumpies mints NFTs against ECDSA allowances signed by one stored key. Today that key is also the owner, a plain account. If that account takes real code, its allowances stop counting until a new signer is set; an EIP-7702 delegation keeps working. The sale is paused.

## Evidence

- [validateSignature](https://etherscan.io/address/0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1#code) recovers each allowance's signer with ECDSA and compares it with the stored signer.
- [setAllowancesSigner](https://etherscan.io/address/0xf04c3d441f3bb880adc5a73cb4c1b4a4048cbfa1#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

SignedAllowance._validateSignature (SignedAllowance.sol line 86) requires ECDSA recover of the allowance hash to equal the stored _allowancesSigner, with no ERC-1271 path. presaleMintStep (line 202) and publicMint (line 219) call it through _useAllowance. setAllowancesSigner (Grumpies.sol line 86) is onlyOwner and sets the key. At the block the signer and the owner are the same plain account, and the sale state is Paused, so both signed paths revert with SaleNotActive until the owner calls setSaleState.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for a signer with real code: _validateSignature has none (SignedAllowance.sol lines 76-92).
- Ruled out: Setter unreachable: owner() is the signer's own account, a live plain account (nonce 17); it also keeps setSaleState and the upgrade right.
- Ruled out: Direct path: presaleMint(tokenId) mints for an account with a commit and needs no signature (Grumpies.sol lines 207-214), so mints that were committed to do not depend on the key.
- Ruled out: Another address runs the same code (the study counts 2); its state is its own and is not described here.
- Ruled out: Recoveries by this address: the dossier shows none in its two latest transactions (setApprovalForAll and another call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
