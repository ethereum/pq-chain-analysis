---
id: artchildsinclair-99dc7adf-rotate-signer-before-migrating
format: 2
title: Artchild Sinclair mint signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the live owner can then set a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  name: ArtchildSinclair
  code: verified
  code_url: https://etherscan.io/address/0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c74d98552d8a94e946833fd4d294a4bd7e1c5bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new signer with setSystemAddress before the minting site's signer account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  file: src/ArtchildSinclair.sol
  line: 157
  has: return signedHash.recover(signature) == _systemAddress;
  says: the signature is recovered with ECDSA and compared with the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: premint
  source: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  file: src/ArtchildSinclair.sol
  line: 95
  has: if (!isValidSignature(systemAddress, keccak256(abi.encodePacked(msg.sender, _nonce, _idToMint)), _signature))
  says: the check that every mint runs compares the signer with systemAddress
  for:
  - what
- id: site
  source: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  file: src/ArtchildSinclair.sol
  line: 105
  has: Requires a valid signature from the minting site
  says: the source says the mint needs a signature from the minting site
  for:
  - what
- id: setter
  source: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  file: src/ArtchildSinclair.sol
  line: 201
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstate
  source: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  file: src/ArtchildSinclair.sol
  line: 185
  has: function setMintState(uint _mintState) external onlyOwner {
  says: the owner can change the mint state
  for:
  - what
- id: signer
  call: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  fn: systemAddress()(address)
  is: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  fn: owner()(address)
  is: '0x9c74d98552d8a94e946833fd4d294a4bd7e1c5bd'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9c74d98552d8a94e946833fd4d294a4bd7e1c5bd'
  is: empty
  says: the owner's account has no code, so it is a key that can send transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state
  call: '0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8'
  fn: mintState()(uint8)
  is: '0'
  says: mint state 0 is closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-99dc7adf, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Artchild Sinclair mint signer must rotate before moving to real code. Both mint functions need a
    signature from the minting site''s stored signer key, checked with ECDSA. Minting is closed at this block; the
    owner can reopen it. If the signer''s account takes real code, its signatures stop counting until the owner
    sets a new signer; an EIP-7702 delegation keeps working. Set a new signer with setSystemAddress before the minting
    site''s signer account moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter
    agree.'
related: []
---

## What happens

Both mint functions need a signature from the minting site's stored signer key, checked with ECDSA. Minting is closed at this block; the owner can reopen it. If the signer's account takes real code, its signatures stop counting until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8#code) recovers the signer with ECDSA and compares it with the stored system address.
- [setSystemAddress](https://etherscan.io/address/0x99dc7adf78a3f9ace8f1942f41df7e430c817ad8#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

allowlistMint and publicMint (lines 106-131) both run premintChecks (lines 87-98), which calls isValidSignature(systemAddress, ...). isValidSignature (lines 153-158) recovers the signer of the hash with ECDSA and compares it with the stored systemAddress; there is no ERC-1271 path. systemAddress is replaced by setSystemAddress (lines 201-203, onlyOwner). The owner is an account with no code. Minting is closed (mintState 0) and the owner reopens it with setMintState (line 185).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignature (lines 153-158) has none.
- Ruled out: a path closed for good: the owner is an account with no code and can call setMintState and setSystemAddress; the sale is only closed at the block.
- Ruled out: a mint without a signature: mint (line 134) is internal and only the two signed functions call it.
- Ruled out: a gas amount fixed in the code: the contract makes no call to the precompile with a set gas amount; it uses OpenZeppelin ECDSA.recover.
- Ruled out: funds at stake: the contract holds no ETH at the block, so no rated issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
