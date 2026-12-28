---
id: ca22characters-80105a87-fixed-signer
format: 2
title: CA22 signed mints stop for good if their fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the presale or free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  name: CA22Characters
  code: verified
  code_url: https://etherscan.io/address/0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f08a927ba4ae8b862452f626b13a829381d85cb'
value:
  usd: 2454
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Check that the signer's account has no real code before reopening the presale or free mint.
evidence_level: source
checks:
- id: signerline
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  line: 17
  has: address public verifyAddress = 0xd329159BbF6247Da4f365bc1e6e90cBE06d4748B;
  says: the signer is set at its declaration; no function in the contract writes it
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: verifyAddress()(address)
  is: '0xd329159BbF6247Da4f365bc1e6e90cBE06d4748B'
  says: the signer at the block
  for:
  - notes
- id: signercode
  code: '0xd329159bbf6247da4f365bc1e6e90cbe06d4748b'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xd329159bbf6247da4f365bc1e6e90cbe06d4748b'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: verify
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  lines:
  - 97
  - 100
  has: return recoverSigner(messageHash, signature) == _signer;
  says: verify accepts only a signature whose recovered address equals the signer passed in
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  line: 108
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  line: 79
  has: require(verify(verifyAddress, msg.sender, _count, _nonce, Presale, signature), "Signature verification failed");
  says: mintPreSale requires a signature from verifyAddress
  for:
  - evidence-1
  - evidence-2
  - what
- id: free
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  line: 90
  has: require(verify(verifyAddress, msg.sender, _count, _nonce, Free, signature), "Signature verification failed");
  says: freeMint requires a signature from verifyAddress
  for:
  - evidence-1
  - what
- id: pubopen
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: isPublicSaleOpen()(bool)
  is: 'true'
  says: the public sale timestamp is past at the block
  for:
  - what
- id: preopen
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: isPreSaleOpen()(bool)
  is: 'false'
  says: the presale and free mint are closed at the block
  for:
  - what
- id: prelock
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: presalelocked()(bool)
  is: 'false'
  says: the presale is not locked
  for:
  - notes
- id: wllock
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: wllocked()(bool)
  is: 'false'
  says: the free mint is not locked
  for:
  - notes
- id: reopen
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  lines:
  - 125
  - 131
  has: function setPublicSaleTimestamp(uint256 timestamp) external onlyOwner {
  says: isPreSaleOpen is false while the public sale is open, and the owner can reset the public sale timestamp
  for:
  - action
  - what
- id: owner
  call: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  fn: owner()(address)
  is: '0x6F08A927Ba4AE8b862452F626b13A829381d85CB'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x6f08a927ba4ae8b862452f626b13a829381d85cb'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x6f08a927ba4ae8b862452f626b13a829381d85cb'
  is: 12
  says: the owner has sent transactions
  for:
  - notes
- id: withdraw
  source: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  file: contracts/ca22.sol
  lines:
  - 150
  - 153
  has: '(bool success,) = msg.sender.call{value : address(this).balance}('''');'
  says: the owner withdraws the whole ETH balance without a signature
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  is: '1360000000000000000'
  says: the contract holds 1.36 ETH
  for:
  - whose
- id: mint
  tx: '0x850c483f42305445a6c83385691401a8bcbdf0b5814257b8e2c36e5327c3a0e6'
  to: '0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5'
  ok: true
  says: a call of mintPreSale (selector 0x90044e28) to this contract succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5"
  file: "contracts/ca22.sol"
  line: 80
  has: "_safeMint(msg.sender, _count);"
  says: "mintPreSale acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80105a87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CA22 (verified): the presale and free mint accept signatures only from verifyAddress, set at its
    declaration (line 17) with no setter, so the issue is fixed-signer, not rotate-signer: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Both mints are dormant (public sale open and locked) but the live owner
    can reopen them with setPublicSaleTimestamp(0); the 1.36 ETH is the owner''s (whose: operator). The refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale and free mint compare ecrecover with verifyAddress set only at line 17; owner (nonce 12, no code) can reopen via setPublicSaleTimestamp; locks false"
  claims: "4bc4965c70c940a104845d18527849eb50a1a14eb36c87905207b58cb2f9d078"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; presale and free mint are dormant, the owner can reopen them, and the 1.36 ETH is the owner's own with a signature-free withdraw; buyers cannot make the signer vouch."
  claims: "9eab7c33f0b08bb21b305059189ca79cc6f3d8711f3e80afe74e4d274365ecf1"
related: []
---

## What happens

This NFT runs its presale and free mint only on a signature from one signer set at deployment. If that account takes real code, both refuse its signatures and nothing can replace it. Buyers cannot make it vouch. Both are dormant since the public sale opened; the owner can reopen them.

## Evidence

- [mintPreSale and freeMint](https://etherscan.io/address/0x80105a874f82c09e1959db6d6cf919ac9e6ba1e5#code) recover the signature with ecrecover and compare it with verifyAddress, set once at deployment.
- [An earlier presale mint](https://etherscan.io/tx/0x850c483f42305445a6c83385691401a8bcbdf0b5814257b8e2c36e5327c3a0e6) succeeded with a signature from this signer.

## Reviewer notes

### Mechanism

mintPreSale (lines 72-83) and freeMint (lines 85-94) call verify(verifyAddress, msg.sender, count, nonce, step, signature). verify (lines 97-100) hashes the arguments and compares recoverSigner's result, a plain ecrecover (line 108), with verifyAddress. verifyAddress is initialised at line 17 to 0xd329159bbf6247da4f365bc1e6e90cbe06d4748b and is written nowhere else; the contract is not upgradeable. Both mints need isPreSaleOpen, which is false while isPublicSaleOpen is true (lines 120-127). At the block the public sale timestamp is past, so the signed mints are dormant; the owner, a live account without code (nonce 12), can call setPublicSaleTimestamp(0) (lines 129-131), which reopens them since presalelocked and wllocked are false. The public sale itself is locked (salelocked true, no unlock). The 1.36 ETH held is sale proceeds the owner withdraws without a signature (lines 150-153). Amended text: buyers need the key's signature and lose the presale or free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (lines 97-100) has none.
- Ruled out: a setter for the signer: verifyAddress is assigned only at its declaration (line 17); no function writes it, and the contract is not a proxy.
- Ruled out: path closed for good: the signed mints are dormant only because the public sale timestamp is past; the live owner can reset it, and presalelocked and wllocked are false.
- Ruled out: key already unusable: the signer account has no code at the block and has sent no transaction (nonce 0), so it is presumed live.
- Ruled out: a break with nobody migrating: the recovery uses Solidity's ecrecover with all gas forwarded, and the dossier lists no failing replay.
- Ruled out: the two transactions in the last 90 days call an account's own batch function, not a mint of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
