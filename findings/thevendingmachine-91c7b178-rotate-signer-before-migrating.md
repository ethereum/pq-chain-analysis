---
id: thevendingmachine-91c7b178-rotate-signer-before-migrating
format: 2
title: Vending Machine items stop working if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  name: TheVendingMachine
  code: verified
  code_url: https://etherscan.io/address/0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Set a new signing address with setSigningAddress before the current signing key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  file: contracts/TheVendingMachine.sol
  lines:
  - 63
  - 68
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: verifyItem recovers the signature with ECDSA and reverts unless it equals signingAddress
  for:
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  file: contracts/TheVendingMachine.sol
  lines:
  - 75
  - 80
  has: external verifyItem(itemID, signature) {
  says: useItem needs the signature and then burns the holder's item
  for:
  - what
  - whose
- id: setter
  source: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  file: contracts/TheVendingMachine.sol
  lines:
  - 148
  - 152
  has: signingAddress = newSigningAddress;
  says: setSigningAddress, owner only, replaces the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  fn: owner()(address)
  is: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
  says: the owner that can replace the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1e19f70a43f673c866e8a42397981bb67de76ae1'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: signer
  call: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  fn: signingAddress()(address)
  is: '0xdbfc2e82dc2880320553dfa8e2db71da6c9c8b41'
  says: the signing address checked at the block
  for:
  - notes
- id: signercode
  code: '0xdbfc2e82dc2880320553dfa8e2db71da6c9c8b41'
  is: empty
  says: the signing key's account has no code yet
  for:
  - notes
- id: nosig1271
  bytecode: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: nosig1271b
  bytecode: '0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91c7b178, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Vending Machine: useItem needs an ECDSA signature from one stored signing key (no ERC-1271 path);
    the key is a plain account and the owner, a plain account, can replace it with setSigningAddress. PQ-17, INFORMATIONAL.
    Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyItem compares the ECDSA recovery with signingAddress (TheVendingMachine.sol:63-68) on every useItem; the owner, an account without code, can call setSigningAddress (148-154)"
  claims: "7d1de858690989b45a00c426f03f327a8a235e8a6bf1ee455bdb80c87d185a4f"
related: []
---

## What happens

Holders use and burn their Vending Machine items only with a signature from one stored signing address, checked with ECDSA. If that key's account takes real code, every item use fails until the owner sets a new address; an EIP-7702 delegation keeps working.

## Evidence

- [verifyItem](https://etherscan.io/address/0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6#code) recovers the signature with ECDSA and reverts unless it equals signingAddress.
- [setSigningAddress](https://etherscan.io/address/0x91c7b17839e4a12d665b7c5d12230c4dd77b81e6#code) lets the owner, an account without code, replace the signing address.

## Reviewer notes

### Mechanism

The three useItem overloads run the verifyItem modifier (TheVendingMachine.sol lines 63-70): it hashes the itemID, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (ecrecover) and reverts IncorrectSignature unless the result equals the stored signingAddress. On success the item is burned with the ERC721A approval check (owner or approved caller only). setSigningAddress (lines 148-154, onlyOwner) replaces the key. At block 26,438,999 signingAddress is 0xdbfc2e82dc2880320553dfa8e2db71da6c9c8b41, an account without code and nonce 29; owner is 0x1e19f70a43f673c866e8a42397981bb67de76ae1, an account without code. The signing address equals the single address recovered in 1,829 past item uses (last at block 18,910,982); the latest traced transactions to this address in the 90 days before the block are transfers and other calls with no recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signing key with code: the runtime code holds neither 1626ba7e nor 0b135d3f, and verifyItem compares the recovered address only.
- Ruled out: A direct path that uses an item without the signature: all three useItem overloads carry verifyItem; the owner can mint (dispenseItemsManually) but has no function that uses an item for a holder.
- Ruled out: A rated issue under EIP-8151 alone: ECDSA.recover calls ecrecover through a normal staticcall with all gas, the code holds no fixed gas amount, and no replay is listed for this code.
- Ruled out: Not in use: the address had 33 calling transactions in the 90 days to the block, and the key it checks is the one recovered in its past item uses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
