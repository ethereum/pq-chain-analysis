---
id: mooar-41fc5635-rotate-signer-before-migrating
format: 2
title: Mooar direct mints stop if its mint signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless every mint signer moves to real code, and the admin can grant the role to a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41fc5635fc878d13934dc576134c139941b854f9'
  name: Mooar
  code: verified
  code_url: https://etherscan.io/address/0x41fc5635fc878d13934dc576134c139941b854f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the mint-signer role to a new key with grantRole before moving a mint signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41fc5635fc878d13934dc576134c139941b854f9'
  file: contracts/Mooar.sol
  line: 281
  has: address signManager = messageHash.toEthSignedMessageHash().recover(signature);
  says: directMint recovers the signer of the buyer's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x41fc5635fc878d13934dc576134c139941b854f9'
  file: contracts/Mooar.sol
  line: 282
  has: require(hasRole(MINT_SIGNER, signManager), "Invalid signature");
  says: the recovered address must hold the mint-signer role
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x41fc5635fc878d13934dc576134c139941b854f9'
  file: contracts/Mooar.sol
  lines:
  - 284
  - 285
  has: directMintTime > 0 && block.timestamp >= NFTs[nftAddress].directMintTime
  says: direct minting needs the collection's direct mint time set and passed, and supply left
  for:
  - evidence-3
- id: grant
  source: '0x41fc5635fc878d13934dc576134c139941b854f9'
  file: contracts/Mooar.sol
  lines:
  - 77
  - 83
  has: function grantRole(bytes32 role, address account) public override onlyRole(DEFAULT_ADMIN_ROLE)
  says: grantRole and revokeRole are open to holders of the admin role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x41fc5635fc878d13934dc576134c139941b854f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: true
  says: 0xcb25...ed23 holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: adminnonce
  nonce: '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: 0
  says: the admin has never sent a transaction, so it is presumed live
  for:
  - action
- id: oldadmin
  call: '0x41fc5635fc878d13934dc576134c139941b854f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: false
  says: the deployer no longer holds the admin role
  for:
  - evidence-2
- id: granttx
  tx: '0xc67d4bc9ee5b6f440bae57558578030d68a81016a0e6c4c6fb1924bdd4f956cd'
  to: '0x41fc5635fc878d13934dc576134c139941b854f9'
  ok: true
  says: the deployer's grantRole of the admin role to 0xcb25...ed23 succeeded
  for:
  - evidence-2
- id: revoketx
  tx: '0xc1c62aee141d628909ee58e6159880a614d3f0a79d74236867662d29bcc53e19'
  to: '0x41fc5635fc878d13934dc576134c139941b854f9'
  ok: true
  says: the deployer's revokeRole of its own admin role succeeded
  for:
  - evidence-2
- id: signer1
  call: '0x41fc5635fc878d13934dc576134c139941b854f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: true
  says: the deployer holds the mint-signer role
  for:
  - notes
- id: signer2
  call: '0x41fc5635fc878d13934dc576134c139941b854f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e'
  is: true
  says: 0x5475...ee2e holds the mint-signer role
  for:
  - notes
- id: signer1code
  code: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: empty
  says: the deployer's account has no code
  for:
  - notes
- id: signer2code
  code: '0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e'
  is: empty
  says: 0x5475...ee2e has no code
  for:
  - notes
- id: nft10
  call: '0x41fc5635fc878d13934dc576134c139941b854f9'
  fn: NFTs(address)(address,bytes32,uint32,uint32,uint32,uint32,uint256,uint256)
  args:
  - '0x7b0d32971a4f453ab4fe42f1222632803daca49b'
  is:
  - '0x8f2eb78f0895bc4f93b6e65462cb2458035ee817'
  - '0x645b062d007be5004b822de7e3734f50e087e869e1df0b0637d1aaa1e60c24ee'
  - 5555
  - 1677542400
  - 552
  - 5555
  - 10000000000
  - 0
  says: this collection has its direct mint time set and its next mint index, 552, below its current supply of 5,555
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41fc5635fc878d13934dc576134c139941b854f9'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: supply10
  call: '0x7b0d32971a4f453ab4fe42f1222632803daca49b'
  fn: totalSupply()(uint256)
  is: 182
  says: the collection has 182 tokens
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-41fc5635, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: 552 is the next mint index, not tokens minted; the collection has 182 tokens at the
    block. It should say direct minting is open from index 552 of a current supply of 5,555. (the card was edited
    after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Mooar directMint takes ECDSA signatures from mint-signer role holders; admin can
    grant the role. Corrected after a refuter: the collection has 182 tokens (552 is a mint index). LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "fac612e5db018d7e2f6111cc8e195e02afbd9d11baec0962bb55e81f5819f4da"
related: []
---

## What happens

Mooar's directMint sells NFTs only to buyers holding an ECDSA signature from an account with its mint-signer role. If every such account moves to real code, direct mints stop; an EIP-7702 delegation keeps working. Its admin can grant the role to a new key.

## Evidence

- [directMint](https://etherscan.io/address/0x41fc5635fc878d13934dc576134c139941b854f9#code) recovers the signature with ECDSA and requires the mint-signer role; only the admin role can grant it.
- The deployer [granted the admin role](https://etherscan.io/tx/0xc67d4bc9ee5b6f440bae57558578030d68a81016a0e6c4c6fb1924bdd4f956cd) to another account, which holds it, then revoked its own.
- Direct minting is open for [one collection](https://etherscan.io/address/0x7b0d32971a4f453ab4fe42f1222632803daca49b), which has 182 tokens.

## Reviewer notes

### Mechanism

directMint (Mooar.sol, lines 271-301) hashes the caller and validBefore, recovers the signer with OpenZeppelin ECDSA (line 281, the ecrecover precompile with all gas) and requires hasRole(MINT_SIGNER) (line 282). Then it requires the collection's directMintTime to be set and passed and supply left (lines 284-285), pulls the price from the buyer to the collection's owner and mints. Guards: nonReentrant and 1 to 10 tokens; there is no pause. grantRole and revokeRole (lines 77-83) need DEFAULT_ADMIN_ROLE, which is the admin of MINT_SIGNER. At the block the deployer 0xedd5...c61b and 0x5475...ee2e hold MINT_SIGNER, both accounts without code; 0xcb25...ed23 holds the admin role (granted by the deployer at block 24,045,129, an account without code that has never sent a transaction, presumed live); the deployer revoked its own admin role at block 24,045,130. Collection 0x7b0d...a49b has directMintTime set, next mint index 552 (set by the manager at reveal, line 201) below currentSupply 5,555, and a totalSupply of 182; 0x3aaf...0d82 has next mint index 121 below 333.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: directMint has none (lines 280-282).
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: a signature another party already acted on: the buyer pays in the same call that checks the signature, so nothing is done on its strength before the check.
- Ruled out: a signer set nobody can change: the admin role is held by 0xcb25...ed23 at the block, an account that has never sent a transaction and is presumed live.
- Ruled out: the contract holding value: 0 ETH at the block; payments go from the buyer to the collection owner in the same call. Other token balances were not read, so the card says nothing about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
