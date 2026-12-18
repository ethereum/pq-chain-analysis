---
id: otsea-6e8b67b3-rotate-signer-before-migrating
format: 2
title: OTSea fee signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  name: OTSea
  project: otsea
  code: verified
  code_url: https://etherscan.io/address/0x6e8b67b315b44519f8c2befdbbe11097c45353b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0adedc7487c59ece60178cf69b8df7e3c4730d90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: fee
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: contracts/otc/OTSea.sol
  line: 1142
  has: if (_feeDetailsSignature.signature.length == 0) {
  says: with no signature the caller gets the default fee type; otherwise the signature is checked
  for:
  - what
- id: rate
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: contracts/otc/OTSea.sol
  line: 1105
  has: '(_amount * (_feeType == OTSeaLibrary.FeeType.Fish ? _fishFee : _whaleFee)) /'
  says: the fee type picks the fish or the whale fee on a seller's proceeds
  for:
  - what
- id: signer
  call: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  fn: signer()(address)
  is: '0x84cf61259efb32244258c0ab910ab4f11e13842b'
  says: the stored signer is set
  for:
  - what
- id: checksig
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: contracts/helpers/SignatureHelper.sol
  lines:
  - 68
  - 74
  has: SignatureChecker.isValidSignatureNow(
  says: the fee signature is checked against the stored signer with isValidSignatureNow
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 26
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: when ECDSA does not match, the signer is asked through ERC-1271
  for:
  - evidence-1
  - what
- id: zero
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 143
  has: address signer = ecrecover(hash, v, r, s);
  says: an ecrecover that returns address 0 is an invalid ECDSA result
  for:
  - what
- id: setter
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: contracts/helpers/SignatureHelper.sol
  lines:
  - 51
  - 55
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  fn: owner()(address)
  is: '0x0adedc7487c59ece60178cf69b8df7e3c4730d90'
  says: the owner is a Safe contract
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x0adedc7487c59ece60178cf69b8df7e3c4730d90'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - action
  - evidence-2
- id: paused
  call: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: signer-code
  code: '0x84cf61259efb32244258c0ab910ab4f11e13842b'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x84cf61259efb32244258c0ab910ab4f11e13842b'
  is: 0
  says: the signer has sent no transaction, so it is presumed live
  for:
  - notes
- id: team
  source: '0x6e8b67b315b44519f8c2befdbbe11097c45353b4'
  file: contracts/otc/OTSea.sol
  line: 12
  has: https://otsea.io
  says: the source's header links the OTSea website
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6e8b67b3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 (nit, not a defect): the signed feeType picks the tier, so whale only if the signer signed
    Whale (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OTSea fee signer must rotate its key before its account takes real code. OTSea charges the whale
    fee to a seller who presents a signature from its stored signer, and the fish fee to a seller with none. If
    that signer''s account takes real code that does not answer ERC-1271, signed calls revert; an EIP-7702 delegation
    keeps working. Have the owner replace the signer with setSigner before the signer''s account moves to real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: lines 10-12 of contracts/otc/OTSea.sol in the verified source read \"OTSea Platform.\" and \"https://otsea.io\"."
  claims: "cc2dfd447f7c8e9a482c4783b97b0666d4f58f258e29d0837b6c043ef7248c2f"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: otsea: OTSea.sol:12 reads \"https://otsea.io\"; all 13 checks and the header facts hold on the node"
  claims: "2a451c63106a793a5ca115abb0892c651f2d687abbb687098948c1369a2d5287"
related: []
---

## What happens

OTSea charges the whale fee to a seller who presents a signature from its stored signer, and the fish fee to a seller with none. If that signer's account takes real code that does not answer ERC-1271, signed calls revert; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x6e8b67b315b44519f8c2befdbbe11097c45353b4#code) accepts a fee signature from the stored signer by ECDSA, or else by asking the signer through ERC-1271.
- [setSigner](https://etherscan.io/address/0x6e8b67b315b44519f8c2befdbbe11097c45353b4#code) lets the owner replace the signer; the owner is a Safe with two owners and threshold 2.

## Reviewer notes

### Mechanism

createSellOrder and swapTokensForETH call _retrieveFeeDetails (OTSea.sol 1142-1154): with an empty signature the caller is a fish; otherwise _checkSignature (SignatureHelper.sol 62-75) runs SignatureChecker.isValidSignatureNow against the stored signer. That tries ECDSA.tryRecover, which returns an error when ecrecover gives address 0 (ECDSA.sol 142-143), then asks the signer through ERC-1271 (SignatureChecker.sol 22-27). The fee type then selects _fishFee or _whaleFee (OTSea.sol 1105). Under EIP-8151 a signer account with real code recovers nothing; the signature counts only if that code answers ERC-1271 with the magic value. setSigner (SignatureHelper.sol 51-55) is onlyOwner; the owner is a 2-of-2 Safe. At the block the signer is an account with no code that has sent no transaction, and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: there is one, but it answers only if the signer's new real code implements it; the card says so.
- Ruled out: a direct path: a seller can call with no signature and pay the fish fee, so trading itself stays open; only the whale-fee signature fails.
- Ruled out: closed path or unset key: the signer is set (not zero) and the contract is not paused at the block.
- Ruled out: the dossier's one call in 90 days (block 26332016) is a helper that reads orders; it recovers nothing and is not cited.
- Ruled out: other copies: the code has no other address.
- Team: lines 10-12 of contracts/otc/OTSea.sol in the verified source read "OTSea Platform." and "https://otsea.io".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
