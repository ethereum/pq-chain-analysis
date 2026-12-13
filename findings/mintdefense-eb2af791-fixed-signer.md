---
id: mintdefense-eb2af791-fixed-signer
format: 2
title: MintDefense's fixed mint signer must keep a key that still signs after code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code that does not answer ERC-1271; no function replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb2af791580b832a3febff6640649a9b55467644'
  name: MintDefense
  code: verified
  code_url: https://etherscan.io/address/0xeb2af791580b832a3febff6640649a9b55467644#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9365fd28b7121135f490bbe527933d7e3cfb4f69'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Keep the mint signer's account free of real code, or give it code that answers ERC-1271, while minting goes
  on.
evidence_level: source
checks:
- id: mint-sc
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: contracts/MintDefense.sol
  line: 96
  has: SignatureChecker.isValidSignatureNow(signer, signedHash, signature)
  says: mint checks the signature with SignatureChecker against the stored signer
  for:
  - evidence-1
  - what
- id: allow-sc
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: contracts/MintDefense.sol
  line: 124
  has: SignatureChecker.isValidSignatureNow(signer, signedHash, signature)
  says: allowlistMint checks the signature with SignatureChecker against the stored signer
  for:
  - evidence-1
  - what
- id: sc-version
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.9.0
  says: the library is OpenZeppelin SignatureChecker v4.9.0
  for:
  - evidence-2
- id: sc-order
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 24
  - 29
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: ECDSA recovery is tried first; ERC-1271 is asked only when it does not return the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sc-1271
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 43
  - 48
  has: IERC1271.isValidSignature.selector
  says: the fallback is a staticcall of isValidSignature on the signer, accepted on the magic value
  for:
  - action
  - what
- id: signer-ctor
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: contracts/MintDefense.sol
  line: 57
  has: signer = signer_;
  says: the signer is written in the constructor, the only write in the source
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xeb2af791580b832a3febff6640649a9b55467644'
  slot: 11
  is: '0x0000000000000000000000009365fd28b7121135f490bbe527933d7e3cfb4f69'
  says: the stored signer is 0x9365fd28b7121135f490bbe527933d7e3cfb4f69
  for:
  - justification
  - what
- id: signer-code
  code: '0x9365fd28b7121135f490bbe527933d7e3cfb4f69'
  is: delegation
  says: the signer is an EOA with an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - action
  - what
- id: owner
  call: '0xeb2af791580b832a3febff6640649a9b55467644'
  fn: owner()(address)
  is: '0x9365fd28b7121135f490bbe527933d7e3cfb4f69'
  says: the owner is the same account as the signer
  for:
  - action
- id: not-paused
  call: '0xeb2af791580b832a3febff6640649a9b55467644'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: flags
  storage: '0xeb2af791580b832a3febff6640649a9b55467644'
  slot: 15
  is: '0x0000000000000000000000000016c4abbebea010000003bd913e6c1df4000004'
  says: 'the flags byte is 0x04: the prepaid mint is open, the public and private mints are closed'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb2af791580b832a3febff6640649a9b55467644'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: withdraw
  source: '0xeb2af791580b832a3febff6640649a9b55467644'
  file: contracts/MintDefense.sol
  lines:
  - 203
  - 206
  has: function withdraw() external onlyOwner {
  says: only the owner withdraws the contract's ETH, to the payout wallet
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-eb2af791, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: should be operator, not users; any ETH held is mint revenue withdrawable only by the owner
    to payoutWallet, which is the owner/signer itself (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to fixed-signer (PQ-17): MintDefense uses OZ SignatureChecker 4.9
    (ECDSA first) with a constructor-only signer; live prepaid mint. First author''s not-affected redone. Reader
    corrected whose to operator per the refuter''s one objection (withdraw is owner-only, lines 203-206).'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ SignatureChecker 4.9 ECDSA first; signer set only in constructor (line 57); state stated: prepaid mint open; whose backed by owner-only withdraw"
  claims: "ce9ca286dc8c5598612b7d21d21216f8e9738c22bebb0aa89462c55fc484fe72"
related: []
---

## What happens

MintDefense mints its licence NFTs only with a signature from a signer fixed at deployment. It tries ECDSA first and asks the signer by ERC-1271 only on a mismatch. The prepaid mint is open; if the signer moves to real code that does not answer ERC-1271, minting stops. A 7702 delegation still works.

## Evidence

- [allowlistMint and mint](https://etherscan.io/address/0xeb2af791580b832a3febff6640649a9b55467644#code) check each signature against the signer written only in the constructor.
- [SignatureChecker v4.9.0](https://etherscan.io/address/0xeb2af791580b832a3febff6640649a9b55467644#code) tries ECDSA recovery before it asks the signer through ERC-1271.

## Reviewer notes

### Mechanism

mint (line 96) and allowlistMint (line 124) call OpenZeppelin SignatureChecker.isValidSignatureNow(signer, hash, signature). The library is v4.9.0: lines 24-29 accept when ECDSA.tryRecover returns the signer, and otherwise staticcall isValidSignature on the signer (lines 43-48). Under EIP-8151 recovery returns nothing for an account with real code, so such a signer counts only if its code answers ERC-1271. The signer is a private variable (slot 11) written only in the constructor (line 57); no function writes it, and the contract is not upgradeable. At the block the signer is also the owner and payout wallet, an EOA with an EIP-7702 delegation, which still recovers. The contract is not paused and only the prepaid flag (0x04) is set in slot 15, so allowlistMint with prepaidMint is live; the owner can open the public and private mints again. 873 of 2,000 licences are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected through the ERC-1271 fallback: SignatureChecker is v4.9.0, which tries ECDSA first (lines 24-29), so a signer whose new code does not answer ERC-1271 loses the path; that is a migration notice, not a removal.
- Ruled out: a setter for the signer: none; line 57 in the constructor is the only write, and transferOwnership changes the owner, not the signer.
- Ruled out: a closed path: paused() is false and the prepaid flag is set at the block.
- Ruled out: no copies, proxies or dependents are listed in the dossier; the address is used directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
