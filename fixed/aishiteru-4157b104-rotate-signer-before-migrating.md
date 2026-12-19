---
id: aishiteru-4157b104-rotate-signer-before-migrating
format: 2
title: Aishiteru lovelist mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4157b1040eed90f89f348f455582109d41bd1509'
  name: Aishiteru
  code: verified
  code_url: https://etherscan.io/address/0x4157b1040eed90f89f348f455582109d41bd1509#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa15fdb049f98916fa2251f982973473a82f1d64c'
value:
  usd: 33
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: lovelist
  source: '0x4157b1040eed90f89f348f455582109d41bd1509'
  file: src/Aishiteru.sol
  lines:
  - 137
  - 138
  has: if (!verifySignature(signature_, "Lovelist")) revert WrongSignature();
  says: lovelistMint reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x4157b1040eed90f89f348f455582109d41bd1509'
  file: src/Aishiteru.sol
  lines:
  - 336
  - 342
  has: ).recover(signature_);
  says: verifySignature recovers the signature with ECDSA and compares it with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x4157b1040eed90f89f348f455582109d41bd1509'
  file: src/Aishiteru.sol
  lines:
  - 375
  - 377
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
- id: sale-setter
  source: '0x4157b1040eed90f89f348f455582109d41bd1509'
  file: src/Aishiteru.sol
  lines:
  - 430
  - 431
  has: function setSaleState(uint256 saleState_) external onlyOwner {
  says: the owner can set the sale state, including Lovelist
  for:
  - what
- id: withdraw-link
  source: '0x4157b1040eed90f89f348f455582109d41bd1509'
  file: src/Aishiteru.sol
  lines:
  - 509
  - 513
  has: function withdrawLink() public onlyOwner {
  says: only the owner can withdraw the LINK the contract holds
  for:
  - whose
- id: state
  call: '0x4157b1040eed90f89f348f455582109d41bd1509'
  fn: saleState()(uint8)
  is: '2'
  says: the sale state is Public, so the lovelist mint is closed at the block
  for:
  - what
- id: signer
  call: '0x4157b1040eed90f89f348f455582109d41bd1509'
  fn: signerAddress()(address)
  is: '0xfe7ecc883cf8bdc0da6f258dd1f9a518660b7f4c'
  says: the stored signer key
  for:
  - notes
- id: signer-eoa
  code: '0xfe7ecc883cf8bdc0da6f258dd1f9a518660b7f4c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x4157b1040eed90f89f348f455582109d41bd1509'
  fn: owner()(address)
  is: '0xa15fdb049f98916fa2251f982973473a82f1d64c'
  says: the owner who can replace the signer and reopen the sale
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0xa15fdb049f98916fa2251f982973473a82f1d64c'
  is: 20
  says: the owner account has a nonce of 20, so its key is live
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xa15fdb049f98916fa2251f982973473a82f1d64c'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4157b1040eed90f89f348f455582109d41bd1509'
  is: '3549213351418175739'
  says: the contract holds about 3.55 LINK
  for:
  - whose
- id: tx-mint
  tx: '0x45c9ba2a77695ebdea55a2b4a007ff3c8f64b7a55cd4b90a05bcbe09cb6fa526'
  to: '0x4157b1040eed90f89f348f455582109d41bd1509'
  ok: true
  says: a real lovelistMint call that succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4157b104, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aishiteru lovelist signer: OZ 4.8 ECDSA, owner can replace; PQ-17 INFORMATIONAL, dormant. Refuter
    agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Aishiteru lovelist signer: OZ 4.8 ECDSA, owner can replace; PQ-17 INFORMATIONAL, dormant. Refuter agreed."
  claims: "cc7ce16534c597c8a5b3ab1d87af9ea584670050429471aa2d48f03c1fde7011"
related: []
---

## What happens

Aishiteru's lovelist mint accepts only a buyer pass signed with ECDSA by one stored signer key. If that signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working. The lovelist sale is closed now; the owner can reopen it.

## Evidence

- [lovelistMint](https://etherscan.io/address/0x4157b1040eed90f89f348f455582109d41bd1509#code) requires a signature that recovers to signerAddress; the owner replaces it with setSignerAddress.
- A [lovelist mint](https://etherscan.io/tx/0x45c9ba2a77695ebdea55a2b4a007ff3c8f64b7a55cd4b90a05bcbe09cb6fa526) passed this signature check.

## Reviewer notes

### Mechanism

lovelistMint (Aishiteru.sol line 137) runs under isSaleState(Lovelist), which also requires msg.sender == tx.origin, and reverts with WrongSignature unless verifySignature (lines 331-343) holds: the eth-signed hash of the buyer address and the sale name, recovered with OpenZeppelin ECDSA 4.8, must equal the stored signerAddress. setSignerAddress (lines 375-378, onlyOwner) replaces the key. At block 26,438,999 saleState is 2 (Public), so the lovelist path is dormant; setSaleState (line 430, onlyOwner) can reopen it, and the owner is an account with no code and a nonce of 20. The signer 0xfe7e...7f4c has no code and a nonce of 0. The contract holds about 3.55 LINK, which only the owner can withdraw (withdrawLink), and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature uses OpenZeppelin ECDSA 4.8 recover only (lines 336-342), which has no ERC-1271 branch.
- Ruled out: a direct path for the same act (patterns step 3): publicMint is a different sale with its own price and limits and no allowlist, so it is not the lovelist mint without a signature; the tx.origin gate is not filed on its own.
- Ruled out: something failing with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; no replays are listed for this code.
- Ruled out: proxies or copies: the dossier lists no proxy, copy or dependent of this code; the address is in use itself (a real lovelist mint, owner set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
