---
id: feralfilevaultv2-cbfaf4bd-rotate-signer-before-migrating
format: 2
title: Feralfile vault signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed sale payments stop counting if the signer's account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  name: FeralfileVaultV2
  code: verified
  code_url: https://etherscan.io/address/0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f#code
  copies: 1
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 976
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  file: contracts/ECDSASigner.sol
  line: 27
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA only, no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  file: contracts/ECDSASigner.sol
  line: 33
  has: return reqSigner == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  file: contracts/FeralfileVaultV2.sol
  lines:
  - 40
  - 43
  has: isValidSignature(message, r_, s_, v_)
  says: payForSaleV2 requires the signature to be valid before it pays
  for:
  - evidence-2
  - what
- id: setsigner
  source: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  file: contracts/ECDSASigner.sol
  lines:
  - 38
  - 38
  has: function setSigner(address signer_) external onlyOwner
  says: the owner replaces the signer with setSigner
  for:
  - action
  - justification
  - what
- id: deployed
  selector: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  fn: setSigner(address)
  says: the deployed code has the setSigner function of the verified source
  for:
  - notes
- id: signer
  call: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored signer
  for:
  - action
- id: signer-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer's account has no code now
  for:
  - what
- id: owner
  call: '0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the owner, a live nonzero address that can call setSigner
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cbfaf4bd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Feralfile vault signer must be replaced before its account takes real code. The vault pays a sale''s
    price to its caller when the stored signer signs the sale with ECDSA. A signer whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner. Filed
    INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payForSaleV2 requires isValidSignature (ECDSASigner.sol 27,33) ECDSA-only against stored signer; setSigner onlyOwner; checks ok"
  claims: "0236c169015dc60afabdaae4a44d2f1a51662741d01d494692425a20c4729eea"
related: []
---

## What happens

The vault pays a sale's price to its caller when the stored signer signs the sale with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f#code) recovers the signer with ECDSA and compares it with the stored signer.
- [payForSaleV2](https://etherscan.io/address/0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f#code) requires that valid signature before it pays.

## Reviewer notes

### Mechanism

payForSaleV2 (FeralfileVaultV2.sol 19-46) requires isValidSignature(message, r, s, v) and then sends saleData.price to the caller with transfer. isValidSignature (ECDSASigner.sol 20-34) calls OpenZeppelin 4.9.0 ECDSA.recover on the eth-signed hash and returns reqSigner == _signer. There is no ERC-1271 path: a signer account that takes real code makes ecrecover return nothing and the sale cannot be paid. setSigner (line 38, onlyOwner) replaces _signer. At the block both signer and owner are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignature uses ECDSA.recover only (ECDSASigner.sol 27-33), OpenZeppelin 4.9.0 ECDSA has none.
- Ruled out: a direct owner call that does the same act: withdrawFund (FeralfileVaultV2.sol 48-54) moves ETH to the owner, it does not pay a sale to a buyer, so this is not a signed-shortcut case.
- Ruled out: owner's own account taking real code: withdrawFund sends with a 2,300-gas transfer; that is the owner's own notice, not this one.
- Ruled out: state: the dossier lists no calls in the last 90 days and 62 recoveries of the signer up to block 21,491,633; not stated on the card because no check re-runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
