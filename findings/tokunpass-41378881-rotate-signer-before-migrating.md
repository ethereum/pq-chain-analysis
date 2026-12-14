---
id: tokunpass-41378881-rotate-signer-before-migrating
format: 2
title: Tokun Pass mint signer key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  name: TokunPass
  code: verified
  code_url: https://etherscan.io/address/0x413788815307ce10428c624ed20998e2c35bbf2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code or a signed sale reopens.
evidence_level: source
checks:
- id: wl
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  line: 66
  has: if (!_verifySignature('WHITELIST', signature)) revert InvalidSignature();
  says: whitelistMint reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: rs
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  line: 78
  has: if (!_verifySignature('RESERVE', signature)) revert InvalidSignature();
  says: reserveMint reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: verify
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  lines:
  - 136
  - 139
  has: return _signer == keccak256(abi.encodePacked(
  says: the recovered address over the caller and phase must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - what
- id: no1271-legacy
  bytecode: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - what
- id: signer
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  fn: signer()(address)
  is: '0xfd500aa64d22a6419005048c6276d4ac34069c77'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xfd500aa64d22a6419005048c6276d4ac34069c77'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: setter
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  lines:
  - 94
  - 96
  has: function setSigner(address newSigner) external onlyOwner {
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - justification
  - what
- id: only-owner
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - what
- id: owner
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  fn: owner()(address)
  is: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
  is: 47
  says: the owner has sent 47 transactions
  for:
  - action
  - evidence-3
- id: setter-live
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-3
  - justification
- id: state
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  fn: saleState()(uint8)
  is: '0'
  says: the sale is CLOSED at the block
  for:
  - what
- id: set-state
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  lines:
  - 101
  - 104
  has: function setSaleState(uint256 newSaleState) external onlyOwner {
  says: the owner can set any sale state
  for:
  - what
- id: state-live
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  from: '0x734079d3b649d3e4fe6b610b9c2dde463a828b48'
  is: 0x
  says: the owner can reopen the whitelist phase at the block
  for:
  - evidence-3
  - what
- id: state-refused
  call: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  data: '0x084c40880000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - what
- id: public
  source: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  file: src/TokunPass.sol
  lines:
  - 84
  - 90
  has: stateCheck(SaleStates.PUBLIC)
  says: publicMint takes no signature
  for:
  - what
- id: wl-tx
  tx: '0xc6828c8a0b82c0943e44f1e3770c40e51047398e6044429832eaffcc7a99e6e8'
  to: '0x413788815307ce10428c624ed20998e2c35bbf2d'
  ok: true
  says: a whitelistMint with a signature succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-41378881, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; TokunPass whitelist and reserve mints accept only the stored signer''s
    ECDSA signature, owner setSigner. Dormant: saleState 0, live owner can reopen, 669 of 3,333. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist and reserve mints check the stored signer, owner setSigner; state stated: sale closed, owner can reopen"
  claims: "2a55f3a3dbb24412ea978810755622256398f98411c54e07045e5721c4d1eacd"
related: []
---

## What happens

Tokun Pass whitelist and reserve mints need an ECDSA signature from one stored signer key, which the owner can replace. If that key's account takes real code, these mints fail; an EIP-7702 delegation keeps working. The sale is closed; the owner can reopen it, and the public phase needs no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x413788815307ce10428c624ed20998e2c35bbf2d#code) recovers the signature over the buyer and phase and compares it with the stored signer.
- [A whitelist mint](https://etherscan.io/tx/0xc6828c8a0b82c0943e44f1e3770c40e51047398e6044429832eaffcc7a99e6e8) succeeded with a signature in 2022.
- The [owner](https://etherscan.io/address/0x734079d3b649d3e4fe6b610b9c2dde463a828b48), an account with no code that has sent 47 transactions, can replace the signer and reopen the sale.

## Reviewer notes

### Mechanism

whitelistMint (TokunPass.sol 61-69) and reserveMint (73-81) run stateCheck (41-49: caller is tx.origin, saleState matches, 0.35 ETH, one mint per address, supply cap 3,333) and then _verifySignature (132-140), which hashes the caller and the phase name with the EIP-191 prefix, recovers through OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol 171, all gas forwarded) and requires the result to equal _signer; a mismatch reverts InvalidSignature. Under EIP-8151 a signer with real code recovers nothing, so both mints revert. setSigner (94-96) and setSaleState (101-104) are onlyOwner. At block 26,438,999: saleState is 0 (CLOSED), totalSupply is 669 of 3,333, signer() is 0xfd500aa64d22a6419005048c6276d4ac34069c77 (no code, nonce 0: signs off chain, presumed live), owner is 0x734079d3...8b48 (no code, nonce 47); eth_calls of setSigner and setSaleState(1) from the owner succeed and from another address revert. publicMint (84-90) needs no signature. The contract's ETH balance is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA (line 171), which forwards all gas; the dossier lists no replays, so nothing breaks with nobody migrating.
- Ruled out: Path closed for good: saleState is CLOSED, but the owner is a live account and setSaleState(1) succeeds from it at the block; 669 of 3,333 are minted and the contract exposes no burn, so the cap is not reached.
- Ruled out: A rechecked signature: the signature is checked once, in the buyer's own mint call; nothing holds it for a later check.
- Ruled out: Recent use: the three latest traced transactions (selectors 0xe9ae5c53, 0xcef6d209) recovered nothing here; the dossier's 370 recoveries, all of the one signer, fall in blocks 15,193,075 to 15,193,362, the 2022 sale.
- Ruled out: Copies, proxies, dependents: the dossier lists none; the address is called directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
