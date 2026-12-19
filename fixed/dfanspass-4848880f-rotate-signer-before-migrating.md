---
id: dfanspass-4848880f-rotate-signer-before-migrating
format: 2
title: dFans pass mint signatures stop when a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves its account to real code; the owner can add a new signer, so the holder
  must act first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  name: DfansPass
  project: dfans
  code: verified
  code_url: https://etherscan.io/address/0xd101833040949ca1818f59712ea3f2bca1bedb9f#code
  proxy_of: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  copies: 8
  family: 2f55b2a2d9a2bf2a34e0ad528a0566cd
  upgradeable: 'no'
  admin: '0x146ad414e19744e98c0135a1816121a7db04db9c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Add a new signer with addSigner before moving a signer's account to real code; an EIP-7702 delegation keeps
  signing.
evidence_level: source
checks:
- id: mint-sig
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  lines:
  - 140
  - 146
  has: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers,
  says: publicMint validates the signature against the stored signer set, and only when the fixed price is zero
  for:
  - evidence-1
  - what
- id: mint-sig2
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  lines:
  - 198
  - 204
  has: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers,
  says: publicRandomMint validates the signature the same way, and only when the fixed price is zero
  for:
  - what
- id: recover
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/utils/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the recovered address must be in the stored signer set; the recovery is a plain ECDSA call
  for:
  - evidence-2
  - justification
  - what
- id: fixed-price
  call: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  fn: fixedPrice()(uint256)
  is: '2000000000000000'
  says: the fixed price at the block is nonzero, so both mint functions skip the signature check
  for:
  - what
- id: set-fixed-price
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  lines:
  - 267
  - 268
  has: function setFixedPrice(uint256 newPrice) external onlyOwner { fixedPrice = newPrice;
  says: the owner sets the fixed price, so the owner can turn the signature check back on
  for:
  - what
- id: paused-call
  call: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  fn: paused()(bool)
  is: 'false'
  says: minting was not paused at the block
  for:
  - what
- id: signers-len
  storage: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  slot: '0xf'
  is: 1
  says: the signer set holds exactly one address
  for:
  - what
- id: signer0
  storage: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac802'
  is: '0x000000000000000000000000146ad414e19744e98c0135a1816121a7db04db9c'
  says: the one stored signer is the owner's address
  for:
  - what
- id: owner-call
  call: '0x4848880f5310369b35edb8441ec3c1fc7a8aaa22'
  fn: owner()(address)
  is: '0x146ad414e19744e98c0135a1816121a7db04db9c'
  says: the contract's owner at the block; only the owner can add signers or set the price
  for:
  - what
- id: owner-code
  code: '0x146ad414e19744e98c0135a1816121a7db04db9c'
  is: empty
  says: the owner and only signer is an externally owned account today
  for:
  - what
- id: add-signer
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  lines:
  - 283
  - 284
  has: function addSigner(address signer) external onlyOwner { signers.add(signer);
  says: the owner can add a signer to the set
  for:
  - action
  - justification
  - what
- id: owner-is-signer
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  lines:
  - 276
  - 278
  has: function _transferOwnership(address newOwner) internal override { super._transferOwnership(newOwner); signers.add(newOwner);
  says: every owner is added to the signer set when ownership moves
  for:
  - notes
- id: project-src
  source: '0xd101833040949ca1818f59712ea3f2bca1bedb9f'
  file: contracts/DfansPass.sol
  line: 74
  has: https://dfans.xyz/api/nft/commodity/v1/query/
  says: the contract's own code points at the dFans API
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4848880f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DFansPass (verified source): mints check a plain-ECDSA signature against a stored signer set
    whose only member is the owner (an EOA with empty code), so a signer whose account takes real code stops verifying
    until the owner adds a new signer with addSigner - no function removes a signer, so rotation means adding. Dormant
    at the block and the card says so: fixedPrice() reads 2e15 wei, so mints needed no signature; the owner-only
    setFixedPrice(0) re-arms the signed path, so the dormancy is stated, not closed. PQ-17, INFORMATIONAL (the row
    was LOW): the migration-notice shape. The study''s family lists seven other addresses running this code, none
    covered by this card (listed on the task for the lead''s copy hunt); no ERC-1271 fallback exists and no replays
    or recoveries are recorded for the family. Refuter agreed with no objections (19 attempts, 8 tried-holds with
    14 re-run checks on the signer set, price, setters and selector absence); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both mints check signers.contains(ECDSA.recover) only when fixedPrice==0 (2e15 at block); sole signer is the live owner EOA; addSigner rotates it; no ERC-1271 or removal; all checks re-ran ok."
  claims: "e5b2ae39a9ef3f195a2d59caae2bbbce8be8398c7d20396bbcb2f007006d7aa2"
related: []
---

## What happens

Mints pay ETH and, when the fixed price is zero, need a signature from a stored signer. At the block a fixed price was set, so mints needed none; the owner can re-arm it. The set holds only the owner's address; if that account takes real code, mints it signs revert until a new signer is added.

## Evidence

- [publicMint](https://etherscan.io/address/0xd101833040949ca1818f59712ea3f2bca1bedb9f#code) checks a signature from the stored signer set only while the fixed price is zero.
- [validSignature](https://etherscan.io/address/0xd101833040949ca1818f59712ea3f2bca1bedb9f#code) recovers each signature with plain ECDSA and requires the recovered address to be in the stored set.

## Reviewer notes

### Mechanism

publicMint and publicRandomMint sell published pass tokens for ETH. Each takes a signature over the recipient, a nonce, the price, the collection id and the count. When the fixed price is zero, both call the same validator: hash the payload with Ethereum's signed-message prefix, recover with the ECDSA precompile, and require the recovered address to be in a stored address set. At block 26,438,999 the fixed price was 2e15 wei, so both mints skipped the signature entirely; setFixedPrice(0) by the owner re-arms it. The owner is live and is an externally owned account (empty code), and it is also the only member of the signer set: the set's array holds one address and that address is owner(). The set is written only by ownership changes (every owner is added) and by addSigner, which only the owner may call; no function removes an address, so rotation means adding a fresh key and minting through it. Under the change, ecrecover returns nothing for an account with real code, the ECDSA helper reverts on the zero address, and the mint call reverts; an EIP-7702 delegation still recovers. The study's trace windows recorded no recoveries by this code, and the address's two calls in the last 90 days matched owner-only selectors, not the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the validator only calls ECDSA.recover and compares the result with the stored set; it never asks the signer's contract.
- Ruled out: the signature path being closed: at the block the owner had set a fixed price, so the check was skipped; the owner-only setter keeps it reopenable, so the row keeps its finding with the dormancy stated.
- Ruled out: other copies: seven more addresses run this code; their state can differ, and this card reads only this address's owner, fixed price and signer set.
- Ruled out: a fixed-gas or sender-gas finding: the recovery is a plain ECDSA.recover call with no gas constant in the code, and the study lists no replay for this family.
- Ruled out: the two calls of this address in 90 days matched owner-only selectors (setBeneficiary, withdrawForBeneficiary), not the signature check; the study's windows recorded no recoveries by this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
