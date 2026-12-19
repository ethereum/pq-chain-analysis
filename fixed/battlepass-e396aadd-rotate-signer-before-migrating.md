---
id: battlepass-e396aadd-rotate-signer-before-migrating
format: 2
title: BattlePass mints stop if its mint signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the mint signer moves to real code; the storage owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe396aaddc4d7f344fce3a88c90a631fb8807940d'
  name: BattlePass
  code: verified
  code_url: https://etherscan.io/address/0x25249b7b178b8725a509377438d76e3d754cf48f#code
  proxy_of: '0x25249b7b178b8725a509377438d76e3d754cf48f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x350fdc0b84296e5dcdef8406177b37111d0e726b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSignerAddress on BattlePassStorage before moving the signer's account to
  real code.
evidence_level: source
checks:
- id: recover1
  source: '0x25249b7b178b8725a509377438d76e3d754cf48f'
  file: contracts/BattlePass.sol
  line: 129
  has: if (hash.recover(signature) != battlePassStorage.signerAddress())
  says: mintSignature accepts only an ECDSA signature by the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x25249b7b178b8725a509377438d76e3d754cf48f'
  file: contracts/BattlePass.sol
  line: 195
  has: if (hash.recover(signature) != battlePassStorage.signerAddress())
  says: batchMintSignature accepts only an ECDSA signature by the stored signer
  for:
  - evidence-1
  - what
- id: mint
  source: '0x25249b7b178b8725a509377438d76e3d754cf48f'
  file: contracts/BattlePass.sol
  line: 137
  has: _mint(requester, tokenId, amount, "");
  says: a signed mint creates passes for the requesting user
  for:
  - whose
- id: setter
  source: '0x25249b7b178b8725a509377438d76e3d754cf48f'
  file: contracts/BattlePassStorage.sol
  line: 116
  has: function setSignerAddress(address signerAddress_) external onlyOwner {
  says: the storage owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: storage
  call: '0xe396aaddc4d7f344fce3a88c90a631fb8807940d'
  fn: battlePassStorage()(address)
  is: '0x6da11e91d0f358509a090484167ed68980188271'
  says: the proxy reads its signer from this storage contract
  for:
  - what
- id: linked
  call: '0x6da11e91d0f358509a090484167ed68980188271'
  fn: battlePassAddress()(address)
  is: '0xe396aaddc4d7f344fce3a88c90a631fb8807940d'
  says: the storage accepts writes from this proxy
  for:
  - what
- id: signer
  call: '0x6da11e91d0f358509a090484167ed68980188271'
  fn: signerAddress()(address)
  is: '0xdf4163d2ee763ac32b8cb9996cabf0c3ee14332e'
  says: the mint signer at the block
  for:
  - what
- id: signercode
  code: '0xdf4163d2ee763ac32b8cb9996cabf0c3ee14332e'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x6da11e91d0f358509a090484167ed68980188271'
  fn: owner()(address)
  is: '0x350fdc0b84296e5dcdef8406177b37111d0e726b'
  says: the storage owner who can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x350fdc0b84296e5dcdef8406177b37111d0e726b'
  is: 72
  says: the owner account has sent 72 transactions
  for:
  - evidence-2
- id: selector
  selector: '0x6da11e91d0f358509a090484167ed68980188271'
  fn: setSignerAddress(address)
  says: the deployed storage contract has setSignerAddress
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e396aadd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BattlePass proxy: both mint functions require a signature from the one signer key kept in the storage
    contract, with no ERC-1271 path and no unsigned mint; the storage owner (a live account with no code, also the
    proxy admin) can replace it with setSignerAddress. Moved to rotate-signer-before-migrating, INFORMATIONAL: the
    user never signs. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both mint functions require an ECDSA signature from the one signer key in the storage contract, the signer has no code, and the storage owner, a live account, alone can call setSignerAddress (selector present in the deployed storage). INFORMATIONAL under rotate-signer-before-migrating fits."
  claims: "dc8cb32159e378d80407e83e710be0870aa4618f7e90cd5835330a9452aca06c"
related: []
---

## What happens

BattlePass mints its passes only against an ECDSA signature from one signer key stored in its storage contract. If that key's account moves to real code, both mint functions refuse every request until the storage owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mintSignature and batchMintSignature](https://etherscan.io/address/0x25249b7b178b8725a509377438d76e3d754cf48f#code) recover the signature with ECDSA and compare it with the stored signer.
- The [storage contract's owner](https://etherscan.io/address/0x350fdc0b84296e5dcdef8406177b37111d0e726b), an account that has sent 72 transactions, can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

The proxy delegates to BattlePass. mintSignature (BattlePass.sol lines 87-147) and batchMintSignature (lines 157-233) hash the request with the requester (the caller, or a vault that delegated to it through delegate.cash), recover the signature with ECDSAUpgradeable.recover and revert InvalidSignature unless it equals battlePassStorage.signerAddress(). These are the only functions that call _mint. The storage contract 0x6da11e91 returns signer 0xdf41...332e (no code, nonce 0) and owner 0x350f...726b (no code, nonce 72); setSignerAddress (BattlePassStorage.sol line 116) is onlyOwner. The same EOA is the proxy's EIP-1967 admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both mint functions call only ECDSA recover (lines 129, 195).
- Ruled out: a direct mint without a signature: no other function of BattlePass calls _mint (lines 137, 223 are the only calls).
- Ruled out: an unset or contract signer: signerAddress() returns an account with no code at the block.
- Ruled out: an unused address: the storage contract's battlePassAddress() is this proxy, and the proxy's battlePassStorage() is that storage.
- Ruled out: a dead owner: the storage owner is an EOA with nonce 72 at the block.
- Ruled out: the old root issue (signed shortcut): the user never signs; the signature comes from the project's signer key, so a stored-signer notice fits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
