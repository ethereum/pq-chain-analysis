---
id: samuraisagalandminter-73bdc1b9-rotate-signer-before-migrating
format: 2
title: Land sale stops minting if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer key takes real code, and the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  name: SamuraiSagaLandMinter
  project: samurai-saga
  code: verified
  code_url: https://etherscan.io/address/0x73bdc1b99cd978135acda9ab34a1767c910ecf6b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant AUTHORIZER_ROLE to a new key and revoke the old one before moving the authorizer's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: contracts/libraries/NftMintingStation.sol
  lines:
  - 88
  - 89
  has: if (error == ECDSA.RecoverError.NoError && hasRole(AUTHORIZER_ROLE, recovered)) {
  says: the signature is recovered with ECDSA and accepted only if the recovered address holds AUTHORIZER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: mintreq
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: contracts/SamuraiSagaLandMinter.sol
  line: 63
  has: require(isAuthorized(_hashMintPayload(to, quantity, value), signature), "Not signed by authorizer");
  says: mint requires the authorizer's signature over buyer, quantity and value
  for:
  - evidence-1
  - what
- id: airdrop
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: contracts/SamuraiSagaLandMinter.sol
  line: 73
  has: function mintAirdrop(address[] calldata destinations, uint256[] calldata quantities) external onlyOwnerOrOperator
    {
  says: the admin or an operator can mint to any address without a signature
  for:
  - what
- id: proceeds
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: contracts/SamuraiSagaLandMinter.sol
  line: 87
  has: payable(creator).transfer(amount);
  says: 'the ETH the sale collects is paid out only to the fixed creator address: it is the operator''s'
  for:
  - whose
- id: grant
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the holder of a role's admin role can grant it
  for:
  - action
  - justification
- id: revoke
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the holder of a role's admin role can revoke it
  for:
  - action
- id: roleadmin
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: AUTHORIZER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe1917c2ae334640589d7593502a3a9b3615358c3'
  is: true
  says: 0xe1917c2a holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  nonce: '0xe1917c2ae334640589d7593502a3a9b3615358c3'
  is: 569
  says: the admin account has sent 569 transactions
  for:
  - notes
- id: authorizer
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  - '0xa0483f56d384551eff49d8cf8f90e7b838736f51'
  is: true
  says: 0xa0483f56 holds AUTHORIZER_ROLE at the block
  for:
  - evidence-2
- id: authorizer-code
  code: '0xa0483f56d384551eff49d8cf8f90e7b838736f51'
  is: empty
  says: the authorizer key has no code at the block
  for:
  - notes
- id: granted
  logs: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 16781264
  to: 16783263
  count: 2
  has: a0483f56d384551eff49d8cf8f90e7b838736f51
  says: in its first 2,000 blocks the contract granted the admin role to 0xe1917c2a and AUTHORIZER_ROLE to 0xa0483f56
  for:
  - notes
- id: rotate-sim
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  data: '0x2f2ff15d14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe1917c2ae334640589d7593502a3a9b3615358c3'
  is: 0x
  says: grantRole(AUTHORIZER_ROLE, new key) from the admin succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: revoke-sim
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  data: '0xd547741f14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0000000000000000000000000a0483f56d384551eff49d8cf8f90e7b838736f51'
  from: '0xe1917c2ae334640589d7593502a3a9b3615358c3'
  is: 0x
  says: revokeRole(AUTHORIZER_ROLE, current key) from the admin succeeds at the block
  for:
  - action
  - evidence-2
- id: open
  call: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  data: '0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not signed by authorizer
  says: 'mint(1, dummy signature) passes the timing, supply and quantity checks and fails only at the signature:
    the sale is open'
  for:
  - what
- id: isminter
  call: '0x4ac7e7d7fed637210e6681f4c2f0d4ad7614ce32'
  fn: isMinter(address)(bool)
  args:
  - '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  is: true
  says: the NFT collection still lets this contract mint
  for:
  - what
- id: collection-name
  call: '0x4ac7e7d7fed637210e6681f4c2f0d4ad7614ce32'
  fn: name()(string)
  is: Samurai Saga Land
  says: the collection it mints is named Samurai Saga Land
  for:
  - what
- id: team
  source: '0x73bdc1b99cd978135acda9ab34a1767c910ecf6b'
  file: contracts/SamuraiSagaLandMinter.sol
  lines:
  - 12
  - 14
  has: https://www.samuraisaga.com
  says: the verified source names Samurai Saga and its site
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-73bdc1b9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Samurai Saga land minter''s paid mints need an ECDSA signature
    from the authorizer-role key; the live admin can grant and revoke the role (calls pass at the block). Withdrawals
    use a 2,300-gas transfer to a fixed creator address; no pattern covers that alone, so no row. The refuter agrees;
    no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "726533065821560f988912c18fb23800ed48207d2046331b9b14c5adf7568485"
related: []
---

## What happens

This minter sells Samurai Saga Land NFTs; a buyer mints only with a signature from a key holding the authorizer role. The sale is open at the block. If that key moves to real code, signed mints fail; an EIP-7702 delegation keeps working, and the operators can still airdrop.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x73bdc1b99cd978135acda9ab34a1767c910ecf6b#code) recovers the mint signature with ECDSA and accepts it only if the recovered address holds the authorizer role.
- The [admin](https://etherscan.io/address/0xe1917c2ae334640589d7593502a3a9b3615358c3) holds the admin role and can grant and revoke the [authorizer](https://etherscan.io/address/0xa0483f56d384551eff49d8cf8f90e7b838736f51) role.

## Reviewer notes

### Mechanism

mint (SamuraiSagaLandMinter.sol, lines 55-68) requires isAuthorized over an EIP-712 hash of (buyer, quantity, value). isAuthorized (NftMintingStation.sol, lines 86-94) calls ECDSA.tryRecover and returns true only when there is no error and the recovered address holds AUTHORIZER_ROLE. Under EIP-8151 an authorizer whose account has real code recovers nothing, so every signed mint reverts with 'Not signed by authorizer'. AUTHORIZER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin), held at the block by 0xe1917c2a..., an account with nonce 569 and no code; grantRole and revokeRole from it succeed in an eth_call at the block. The role was granted to 0xa0483f56... at block 16,781,267 by the admin; that key still holds it, has no code and has never sent a transaction (nonce 0), consistent with the source's comment that the signature comes from the backend. At the block the mint is configured (start 1678251196, no end, max 10 per wallet, price 3 ETH), 2,798 of 3,333 lands remain, the collection still lists this contract as a minter, and a mint call with a dummy signature passes every opening check and reverts only at the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: isAuthorized has none (NftMintingStation.sol, lines 86-94).
- Ruled out: the sale being closed: a mint call at the block reverts only with 'Not signed by authorizer', after the timing and supply checks.
- Ruled out: the key being unset: 0xa0483f56... holds AUTHORIZER_ROLE at the block.
- Ruled out: an effect without anyone migrating: no fixed gas amount is given to the recovery (OpenZeppelin ECDSA uses the plain ecrecover).
- Ruled out: withdrawals pay the fixed creator address 0x3FADe707... with a 2,300-gas transfer; that account has no code at the block and the contract holds 0 ETH. A move of that account to real code is a separate matter, not this card's.
- Ruled out: a direct path: the admin or an operator can mint without a signature through mintAirdrop, but buyers cannot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
