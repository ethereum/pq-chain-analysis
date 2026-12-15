---
id: marketmakerproxy-26fa4d86-rotate-signer-before-migrating
format: 2
title: 'MarketMakerProxy: replace the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  name: MarketMakerProxy
  code: verified
  code_url: https://etherscan.io/address/0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSigner before the signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  file: contracts/MarketMakerProxy.sol
  line: 89
  has: 'require(signer == ECDSA.recover(dataHash, signature), "MarketMakerProxy: invalid signature");'
  says: isValidSignature compares the ECDSA-recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  file: lib/openzeppelin-contracts/contracts/cryptography/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  file: lib/openzeppelin-contracts/contracts/cryptography/ECDSA.sol
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts the call
  for:
  - justification
  - what
- id: setter
  source: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  file: contracts/MarketMakerProxy.sol
  lines:
  - 41
  - 45
  has: function setSigner(address _signer) external onlyOwner
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  fn: owner()(address)
  is: '0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f'
  says: the owner that can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - action
  - what
- id: signer
  call: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  fn: signer()(address)
  is: '0xd40295f280650117bb8630042c70de94ce09b7e7'
  says: the stored signer at the block
  for:
  - notes
- id: signer-code
  code: '0xd40295f280650117bb8630042c70de94ce09b7e7'
  is: empty
  says: the signer account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xd40295f280650117bb8630042c70de94ce09b7e7'
  min: 1
  says: the signer account has sent transactions, so its key is live
  for:
  - notes
- id: nominated
  call: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  fn: nominatedOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: isvalid-selector
  selector: '0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3'
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code exposes isValidSignature
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-26fa4d86, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarketMakerProxy''s ERC-1271 validator accepts only the stored ECDSA signer, and its owner can
    replace that key with setSigner. The study filed the row LOW; a notice that breaks only when that key holder
    moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: the signer
    is an account with no code, the recovery forwards all gas so there is no fixed-gas issue, and the contract holds
    no ETH or priced token. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: isValidSignature recovers with ECDSA and accepts only the stored signer, and the owner can replace that key with setSigner."
  claims: "a5c072ab1b11c513b3ab96ff21ae19dec93e392a0e5d55d8d7d4b02194bfca2e"
related: []
---

## What happens

MarketMakerProxy validates ERC-1271 signatures: isValidSignature accepts a signature only when ECDSA recovers the signer stored in the contract. If that signer account takes real code its signatures are refused; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3#code) recovers the signature with ECDSA and accepts it only for the signer kept in the contract.
- [setSigner](https://etherscan.io/address/0x26fa4d866f26eac1c17f03f4a3e1a98b775930a3#code) replaces the stored signer, and only the owner can call it.

## Reviewer notes

### Mechanism

MarketMakerProxy.isValidSignature (contracts/MarketMakerProxy.sol, lines 88-91) calls ECDSA.recover(dataHash, signature) and requires the result to equal the signer state variable (slot 2). ECDSA.recover (lib/openzeppelin-contracts/contracts/cryptography/ECDSA.sol, lines 53-71) calls ecrecover at line 67 and reverts at line 68 if it returns address(0). Under EIP-8151 the precompile returns nothing when the recovered account has real code, so a signer account that takes real code makes every isValidSignature call revert; an EIP-7702 delegation still recovers. setSigner (MarketMakerProxy.sol, lines 41-45) writes signer and is onlyOwner; Ownable.onlyOwner compares msg.sender with owner (slot 0). At block 26,438,999 owner is 0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f (EOA, nonce 38) and signer is 0xd40295f280650117bb8630042c70de94ce09b7e7 (EOA, nonce 16). No other function calls recover.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path that asks the signer's own code: isValidSignature is this contract's ERC-1271 answer and compares ECDSA.recover directly with the stored signer; it never calls the signer (MarketMakerProxy.sol, lines 88-91).
- Ruled out: A signer that already has code or is unset: signer() returns 0xd40295f280650117bb8630042c70de94ce09b7e7, which has no code at block 26,438,999 and nonce 16.
- Ruled out: A dead or renounced owner: owner() returns 0xb0b12cc2caba83e59eb8d7afec8e3e4e39f73c7f, an EOA with nonce 38; nominatedOwner() is zero.
- Ruled out: A fixed gas amount on the recovery: the precompile call in the runtime code is GAS then STATICCALL, so all gas is forwarded, and ECDSA.recover takes no gas parameter.
- Ruled out: This address being an unused implementation or a retired copy: it is not a proxy (no delegatecall), its own owner and signer are set, and no other address runs its code (copies 1).
- Ruled out: A break with nobody migrating or a replay under EIP-8151: the dossier has no replays or recoveries for this row, and the signer is an EOA with no code at the block, so nothing fails until that account takes real code.
- Ruled out: Another function that validates signatures: the source has one recover call, in isValidSignature; the owner-only functions only set the signer, allowances and withdraw whitelist, or move the contract's own funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
