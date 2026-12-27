---
id: erc1155tokencontroller-317ec937-fixed-signer
format: 2
title: NFT mint controller stops minting if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and cannot make it vouch; nothing here replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  name: ERC1155TokenController
  code: verified
  code_url: https://etherscan.io/address/0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, deploy a controller with a new signer and point the token at
  it.
evidence_level: source
checks:
- id: recover
  source: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  file: ERC1155TokenController.sol
  line: 1743
  has: address _signer = hash.toEthSignedMessageHash().recover(signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: is-signer
  source: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  file: ERC1155TokenController.sol
  line: 1753
  has: return signer == account;
  says: the recovered address must equal the stored signer
  for:
  - what
- id: set-once
  source: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  file: ERC1155TokenController.sol
  line: 1708
  has: signer = _signer;
  says: the signer is written in the constructor, the only write in the source
  for:
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  file: ERC1155TokenController.sol
  line: 1870
  has: 'require(_isValidSignatureAndData(_msgSender(), signature), "Controller: invalid signature for caller and
    data");'
  says: the signature covers the caller, so the minter sends the call
  for:
  - justification
  - what
  - whose
- id: mint
  source: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  file: ERC1155TokenController.sol
  line: 1947
  has: ERC1155Token(_token).mintNonFungible(identifier, checksum, beneficiary);
  says: a valid voucher mints the token to the beneficiary
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  fn: signer()(address)
  is: '0xd72874e0738d64c55dc40ac60428ab15bfeb5072'
  says: the signer at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xd72874e0738d64c55dc40ac60428ab15bfeb5072'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: paused
  call: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  fn: paused()(bool)
  is: 'false'
  says: signatures are not paused at the block
  for:
  - notes
- id: token-controller
  call: '0xf4f7e5b5833b41bf66d09516cbaf523c8a712b17'
  fn: controller()(address)
  is: '0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d'
  says: the token names this address as its controller
  for:
  - action
- id: token-setter
  selector: '0xf4f7e5b5833b41bf66d09516cbaf523c8a712b17'
  fn: setController(address)
  says: the token has a setController function
  for:
  - action
- id: token-setter-text
  bytecode: '0xf4f7e5b5833b41bf66d09516cbaf523c8a712b17'
  has: 436f6e74726f6c6c61626c653a20636f6e74726f6c6c6572206d757374206265
  says: 'the token holds the revert text "Controllable: controller must be" of the setter that changes its controller'
  for:
  - action
- id: token-owner
  call: '0xf4f7e5b5833b41bf66d09516cbaf523c8a712b17'
  fn: owner()(address)
  is: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  says: the token's owner, who can call setController
  for:
  - action
- id: owner-code
  code: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  is: 31
  says: the owner has sent 31 transactions
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-317ec937, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ERC-1155 controller that mints only on vouchers a key set in the constructor signed. Minters send
    them and cannot make the key vouch: third-party, INFORMATIONAL, since only the refused mint is at stake. The
    key cannot be replaced here; the token''s owner can name a new controller with another key, which is the action.
    The refuter ran that call from the owner and from a stranger, and agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidDataHash compares the recovered signer with one written only in the constructor; the caller is the minter; the token's owner can set another controller"
  claims: "02e9ec0ab6ecba1c6e2bfa7334350a26fb7be228064ba4042becbf630e96d7f1"
related: []
---

## What happens

This controller mints the token's NFTs to a caller that brings a voucher signed with ECDSA by one signer set at deployment. If that account takes real code, every voucher is refused; minters cannot make the key vouch. An EIP-7702 delegation still works.

## Evidence

- [_isValidDataHash](https://etherscan.io/address/0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d#code) recovers the voucher's signer with ECDSA and accepts only the stored signer; the code never asks that account.
- The signer is written only [in the constructor](https://etherscan.io/address/0x317ec937aacfe7f4dce675e6a45eb3565a62ec7d#code); no function writes it afterwards.
- The signer at the block is [0xd728…5072](https://etherscan.io/address/0xd72874e0738d64c55dc40ac60428ab15bfeb5072), an account without code.

## Reviewer notes

### Mechanism

mintNonFungible and mintNonFungibleBatch (lines 1944, 1955) run onlyValidSignatureAndTimestamp (lines 1867-1874): not paused, signature unused, _isValidSignatureAndData(_msgSender(), signature), and a timestamp within one hour. The signed hash covers this address, the caller and the call data (line 1734); _isValidDataHash (line 1743) recovers it with ECDSA and isSigner compares it with the stored signer (line 1753). signer is written only in the SignatureBouncer constructor (line 1708); the Controller constructor requires an address without code (line 1881). On a match the controller calls the token's mintNonFungible (line 1947), which the token allows only from its controller. Under EIP-8151 a signer with real code recovers nothing, so every voucher is refused. The minter sends the call and the contract never calls the signer's account, so the signer's vouch cannot be set by those who lose: third-party. The token 0xf4f7…2b17 names this address as its controller; its owner (the same EOA that owns this controller) can point it at a new controller through setController.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a setter for signer: the only write is the constructor (line 1708); no function assigns it.
- Ruled out: a voucher someone already relies on (PQ-15): vouchers expire within an hour of their timestamp and are used in the same call that checks them (lines 1871-1872).
- Ruled out: a closed path: paused() is false at the block, and the owner 0x0169…ca6d is an account without code that has sent 31 transactions.
- Ruled out: the token's setController: shown on the token by its selector and its revert text only; the token's own verified source was not read here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
