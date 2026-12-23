---
id: astrosaliens-fa095662-fixed-signer
format: 2
title: ASTROSALIENS public mints stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Public mints need the fixed signer's ECDSA signature; if it takes real code, mint reverts and no
  function replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  name: ASTROSALIENS
  code: verified
  code_url: https://etherscan.io/address/0xfa09566219e1cc5991af3e24656e8681b9a7a771#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9ed343a8426279255ddbcdbf57a97da66701069'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer before the signer account takes real code; no function here replaces
  the signer.
evidence_level: source
checks:
- id: signer-decl
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  line: 11
  has: address public signer = 0xF9eD343A8426279255ddbCdbf57a97DA66701069;
  says: the signer is set in the contract's own code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  lines:
  - 41
  - 64
  has: function mint(
  says: mint is the public function taking a quantity, nonce and signature
  for:
  - evidence-1
  - what
- id: sig-required
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  lines:
  - 52
  - 55
  has: matchSigner(hashTransaction(nonce), signature)
  says: mint reverts with NOT ALLOWED TO MINT unless the signature matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  line: 81
  has: return signer == ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  line: 60
  has: _safeMint(msg.sender, totalSupply + i + 1);
  says: a valid signature mints the tokens to the caller
  for:
  - what
  - whose
- id: hash
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  lines:
  - 66
  - 74
  has: keccak256(abi.encodePacked(nonce))
  says: the signed hash is the Ethereum signed message hash of the nonce
  for:
  - notes
- id: ecdsa-zero
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0)) {
  says: an empty recovery yields InvalidSignature rather than an address
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: InvalidSignature makes recover revert
  for:
  - justification
  - what
- id: sale-live
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: saleLive()(bool)
  is: true
  says: the sale is live at the block
  for:
  - what
- id: total-supply
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: totalSupply()(uint256)
  is: '7'
  says: 7 tokens are minted at the block
  for:
  - what
- id: supply-cap
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: supply()(uint256)
  is: '1000'
  says: the supply cap is 1000
  for:
  - what
- id: price
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: price()(uint256)
  is: '0'
  says: the mint price is zero at the block
  for:
  - notes
- id: signer-getter
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: signer()(address)
  is: '0xf9ed343a8426279255ddbcdbf57a97da66701069'
  says: signer() returns 0xf9ed343a8426279255ddbcdbf57a97da66701069 at the block
  for:
  - evidence-1
- id: owner
  call: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: owner()(address)
  is: '0xf9ed343a8426279255ddbcdbf57a97da66701069'
  says: owner() is the signer account at the block
  for:
  - notes
- id: sale-toggle
  source: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  file: contracts/aliens.sol
  lines:
  - 95
  - 97
  has: function switchSaleStatus() external onlyOwner {
  says: the owner has switchSaleStatus, which toggles saleLive
  for:
  - notes
- id: no-1271
  selector: '0xfa09566219e1cc5991af3e24656e8681b9a7a771'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xf9ed343a8426279255ddbcdbf57a97da66701069'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xf9ed343a8426279255ddbcdbf57a97da66701069'
  is: 5
  says: the signer account has sent 5 transactions
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa095662, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''every mint reverts'' is false: mintGiftOwner (aliens.sol lines 28-39) is onlyOwner,
    checks no signature, and still mints to the named wallet when the signer has real code; the card should say
    the public mint reverts, not every mint.; title and justification: ''ASTROSALIENS mints stop'' and ''Mints need
    the fixed signer''s ECDSA signature'' are false for the same owner-only gift mint; scope them to the public
    mint. (the card was edited after this answer)'
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ASTROSALIENS 0xfa095662 (verified, not a proxy): the public mint recovers the signer with ECDSA
    and requires the fixed signer set in code (aliens.sol 11, 81), with no setter, proxy or upgrade; no ERC-1271
    path. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed: third-party: buyers submit the signer''s
    signature and cannot make it vouch; the signer loses no funds. The owner can still gift-mint through mintGiftOwner
    (onlyOwner, no signature). saleLive is true, 7 of 1000 minted, price 0, signer has no code and nonce 5. Resolved
    the refuter''s objections: title, justification, what-1 and what-2 scoped to the public mint, naming mintGiftOwner
    in the ruled-out text.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer recovered by ECDSA in public mint with no ERC-1271 path or setter; mintGiftOwner is owner-only; no other card."
  claims: "1910750db9768ccde35d5ae6a9b1ebdceced7d8243a6ddd75732cc798d7b0182"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer recovered by ECDSA in public mint with no ERC-1271 path or setter; mintGiftOwner is owner-only; no other card."
  claims: "1910750db9768ccde35d5ae6a9b1ebdceced7d8243a6ddd75732cc798d7b0182"
related: []
---

## What happens

Its public mint sends to the caller when ECDSA recovers its signer, set in code; 7 of 1000 minted, sale live. If the signer takes real code, recovery returns nothing and the public mint reverts; no function replaces it. Buyers send the mints and cannot make it vouch; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xfa09566219e1cc5991af3e24656e8681b9a7a771#code) reverts unless ECDSA recovers the stored signer 0xf9ed343a8426279255ddbcdbf57a97da66701069, set in the code at deployment and replaced by no function.
- [The contract](https://etherscan.io/address/0xfa09566219e1cc5991af3e24656e8681b9a7a771#code) has no ERC-1271 path; its signer account has no code at the block and nonce 5.

## Reviewer notes

### Mechanism

mint (contracts/aliens.sol lines 41-64) requires saleLive, tokenQuantity <= 2, an unused nonce, price * tokenQuantity <= msg.value (price is 0) and totalSupply + tokenQuantity <= supply, then requires matchSigner(hashTransaction(nonce), signature) (lines 52-55). matchSigner (lines 76-82) returns signer == ECDSA.recover(hash, signature). signer is a public state variable initialized to 0xF9eD343A8426279255ddbCdbf57a97DA66701069 in its declaration (line 11) and assigned nowhere else in the verified source; the contract is not a proxy and has no setter or upgrade. hashTransaction (lines 66-74) is the Ethereum signed message hash of the nonce. On success the nonce is marked used and _safeMint(msg.sender, totalSupply + i + 1) mints to the caller (line 60). OpenZeppelin ECDSA.recover calls tryRecover (lines 150-179): when ecrecover returns address(0), tryRecover returns InvalidSignature (lines 173-176) and _throwError reverts (lines 26-27), so under EIP-8151 a signer account with real code makes every mint call revert. At the block signer() and owner() both return 0xf9ed343a8426279255ddbcdbf57a97da66701069, saleLive is true, totalSupply is 7, supply is 1000 and price is 0; the signer account has no code and nonce 5. The owner can still mint gifts through mintGiftOwner (onlyOwner, lines 28-39) without a signature; buyers cannot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint calls ECDSA.recover only, and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a way to replace the signer: the verified source of aliens.sol assigns signer only at its declaration (line 11) and reads it at line 81; the owner-only functions set price, URIs, sale status, revealed and mintGiftOwner, and none writes signer; there is no setter, proxy or upgrade.
- Ruled out: a closed path: saleLive is true, 7 of 1000 tokens are minted, price is 0, and mint has no pause or window; the owner can toggle saleLive with switchSaleStatus.
- Ruled out: an empty answer taken as a match: ECDSA.tryRecover returns InvalidSignature when ecrecover yields address(0) (ECDSA.sol lines 173-176), and recover reverts (lines 26-27).
- Ruled out: a rated issue that breaks by itself: recovery goes through Solidity's ecrecover with all remaining gas; no fixed gas amount.
- Ruled out: a signature another party already acted on: the signature is checked in the same call that mints; nothing is delivered against it first.
- Ruled out: a direct path for buyers: the only other mint is mintGiftOwner, onlyOwner, which mints to a wallet the owner names; buyers have no signature-free path.
- Ruled out: other copies or dependents: the dossier lists none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
