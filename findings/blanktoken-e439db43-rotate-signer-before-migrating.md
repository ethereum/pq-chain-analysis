---
id: blanktoken-e439db43-rotate-signer-before-migrating
format: 2
title: Blank Token signed mints stop if the allowance signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the signer key's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  name: BlankToken
  code: verified
  code_url: https://etherscan.io/address/0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Set a new allowance signer with setAllowancesSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/BlankToken.sol
  line: 18
  has: contract BlankToken is ERC721, Ownable, SignedAllowance
  says: the verified contract is BlankToken
  for:
  - name
- id: mint
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/BlankToken.sol
  lines:
  - 51
  - 62
  has: _useAllowance(to, nonce, signature);
  says: mint checks a signed allowance and then mints the token to the user named in it
  for:
  - what
  - whose
- id: sale
  call: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  fn: saleState()(bool)
  is: true
  says: the sale is on at the block
  for:
  - what
- id: supply
  call: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  fn: totalSupply()(uint256)
  is: 1051
  says: 1,051 tokens count against the cap
  for:
  - what
- id: max
  call: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  fn: MAX_ITEMS()(uint256)
  is: 1400
  says: the mint cap is 1,400
  for:
  - what
- id: stored
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/SignedAllowance.sol
  line: 70
  has: _validateSignature(account, nonce, signature, allowancesSigner());
  says: the allowance is checked against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/SignedAllowance.sol
  line: 90
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the signature is recovered with ECDSA and must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: ozecdsa
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signer
  call: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  fn: allowancesSigner()(address)
  is: '0x447ecf100a442a9f759507296631d89495c546be'
  says: the stored allowance signer at the block
  for:
  - notes
- id: signercode
  code: '0x447ecf100a442a9f759507296631d89495c546be'
  is: empty
  says: the signer's account has no code, so it signs today
  for:
  - notes
- id: setter
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/BlankToken.sol
  lines:
  - 188
  - 190
  has: function setAllowancesSigner(address newSigner) external onlyOwner
  says: the owner can replace the allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminmint
  source: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  file: contracts/BlankToken.sol
  line: 67
  has: function adminMint(address to, uint256 qty) public onlyOwner
  says: the owner can mint without a signature
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  fn: owner()(address)
  is: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
  is: 114
  says: the owner has sent 114 transactions
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e439db43, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlankToken: signed mint is live and needs the stored signer (OZ ECDSA 4.7.3, no ERC-1271); the
    owner can replace it or mint directly. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BlankToken: signed mint live (sale on, cap not reached) to a stored ECDSA signer, no ERC-1271; owner can replace it or adminMint. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "a3a4e9737517073790c87f7dfb4fc7d162298f3a19cd553bd2ff8351c077dde8"
related: []
---

## What happens

Blank Token mints a token to a user when the allowance signer stored by the owner signs it with ECDSA; the path is live, with the sale on and 1,051 of 1,400 tokens out. If the signer's account takes real code, signed mints stop; the owner can set a new signer or mint directly.

## Evidence

- The [verified source](https://etherscan.io/address/0xe439db43ac8145fdfb74fa16cdda0a3ccfc36fbb#code) requires each mint allowance to recover to the stored signer with ECDSA, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x206795e06cb6d4fe633f5eed0449a36edf7aba16), an account without code, can replace the signer with setAllowancesSigner and mint with adminMint.

## Reviewer notes

### Mechanism

mint(to, nonce, signature) (BlankToken.sol 51-64) requires saleState and totalSupply()+1 <= MAX_ITEMS, then _useAllowance (SignedAllowance.sol 103-110) calls validateSignature, which passes allowancesSigner() to _validateSignature (line 70). That recovers keccak(account, nonce, this) as an eth-signed message with OpenZeppelin ECDSA 4.7.3 (ecrecover, line 157 of ECDSA.sol) and requires equality with the stored signer (line 90); there is no ERC-1271 branch. Under EIP-8151 a signer account with real code recovers nothing, so every signed mint reverts. setAllowancesSigner (BlankToken.sol 188-190, onlyOwner) replaces the signer; adminMint (line 67, onlyOwner) mints without a signature. At block 26,438,999: saleState true, mergingActive true, totalSupply 1,051 (1,749 minted, 698 burned), MAX_ITEMS 1,400, allowancesSigner 0x447ecf100a442a9f759507296631d89495c546be (no code, nonce 0), owner 0x206795e06cb6d4fe633f5eed0449a36edf7aba16 (no code, nonce 114). The contract holds no ETH; mint is free.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: SignedAllowance has none, and ECDSA 4.7.3 only calls ecrecover (line 157).
- Ruled out: a closed path: saleState is true and 349 tokens remain under the cap at the block.
- Ruled out: a rechecked voucher (PQ-15): mint is free, allowances are checked in the same call that mints, and the owner can already revoke them all by setting a new signer.
- Ruled out: a failure with nobody migrating: the recovery goes through the precompile with all gas forwarded, and the dossier lists no replay or fixed gas.
- Ruled out: the signer key never sent a transaction (nonce 0) and is presumed live; it was recovered 1,003 times in October 2022.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
