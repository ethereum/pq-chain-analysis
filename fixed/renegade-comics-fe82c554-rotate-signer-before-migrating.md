---
id: renegade-comics-fe82c554-rotate-signer-before-migrating
format: 2
title: Renegade Comics mint signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: mints need no signature today; the owner can set a signer and replace it before it takes
  real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  name: Renegade_Comics
  code: verified
  code_url: https://etherscan.io/address/0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer, or turn the check off, with setSignatureEnabled before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  line: 140
  has: if(_messageHash.toEthSignedMessageHash().recover(_signature) != signatureTrustedSigner){
  says: mint recovers the signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  line: 137
  has: if(signatureEnabled) {
  says: the signature is checked only when signatureEnabled is true
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  line: 141
  has: revert WrongSignature();
  says: a signature that does not recover the stored signer makes the mint revert
  for:
  - evidence-1
  - what
- id: layout
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  lines:
  - 38
  - 41
  has: bool public whitelistEnabled; bool private signatureEnabled; address private signatureTrustedSigner;
  says: whitelistEnabled, signatureEnabled and the signer are packed in one storage slot
  for:
  - what
- id: slot
  storage: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  slot: 11
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 11 holds whitelistEnabled true, signatureEnabled false and a zero signer
  for:
  - justification
  - what
- id: wl
  call: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  fn: whitelistEnabled()(bool)
  is: true
  says: the low byte of slot 11 is whitelistEnabled, which is true
  for:
  - what
- id: issue
  call: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  fn: issues(uint256)(string,uint256,string,uint256,uint256,bool)
  args:
  - 1
  is:
  - 'Renegade Runners #1'
  - 190
  - https://bafybeib5y5svywhygouc6b6nzyuux4bdjdsqbnkbwz2kotpsixyv3sf2bu.ipfs.dweb.link/{id}.json
  - 0
  - 35000000000000000
  - false
  says: issue 1 has 190 mints left and is not paused
  for:
  - notes
- id: setter
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  lines:
  - 118
  - 120
  has: function setSignatureEnabled(bool _signatureEnabled, address _trustedSigner) public onlyOwner
  says: setSignatureEnabled is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter2
  source: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  file: contracts/NFT.sol
  lines:
  - 122
  - 123
  has: signatureEnabled = _signatureEnabled; signatureTrustedSigner = _trustedSigner;
  says: setSignatureEnabled turns the check on or off and replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  bytecode: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  has: 7f0000000000000000000000003ddb079eae517237fd9258441e8925920d55d816
  says: the owner immutable 0x3ddb079e... is embedded in the runtime code
  for:
  - evidence-2
- id: ownercall
  call: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  data: '0x7a6792ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3ddb079eae517237fd9258441e8925920d55d816'
  is: 0x
  says: 0x3ddb079e... can call setSignatureEnabled
  for:
  - action
  - evidence-2
  - justification
- id: notowner
  call: '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  data: '0x7a6792ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x5fc483c5'
  says: another address is refused with OnlyOwner
  for:
  - evidence-2
- id: ownercode
  code: '0x3ddb079eae517237fd9258441e8925920d55d816'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x3ddb079eae517237fd9258441e8925920d55d816'
  is: 41
  says: the owner has sent 41 transactions
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fe82c554, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Renegade Comics can require an ECDSA signature from an owner-set signer on each mint; at the
    block the check is off and the signer is zero (slot 11), so the path is dormant until the owner turns it on
    with setSignatureEnabled, which also replaces the signer. No ERC-1271 path. A migration notice, PQ-17 INFORMATIONAL
    (was LOW). The owner is a live account; 0 ETH held. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks the stored signer only if signatureEnabled (NFT.sol:137-141); slot 11 reads 0x01 (check off, no signer); owner-only setSignatureEnabled (118-124) rotates it"
  claims: "62053bc2fc311a6198d7dd76893893deb5a28d5be7309797a0426d05b5595ec9"
related: []
---

## What happens

Renegade Comics can require each mint to carry an ECDSA signature from a signer the owner sets; the check is off and no signer is set today. If the owner turns it on, a signer whose account moves to real code stops counting and mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8#code) recovers the signature with ECDSA and compares it with the stored signer only when the check is on.
- [setSignatureEnabled](https://etherscan.io/address/0xfe82c554abdee9ec7b9a0a1807620b6583e3bfe8#code) lets the owner, an account without real code, turn the check on or off and replace the signer.

## Reviewer notes

### Mechanism

mint (NFT.sol lines 126-163) checks the whitelist, the issue and the price, then, only if signatureEnabled is true (line 137), builds a message from the sender's address and the issue id and requires ECDSA.recover of it to equal signatureTrustedSigner (line 140), else reverts WrongSignature (line 141). signatureEnabled and signatureTrustedSigner are packed with whitelistEnabled in storage slot 11 (lines 38-41, after the three ERC1155 slots and eight own slots); at the block slot 11 is 0x...01: whitelistEnabled true (confirmed by whitelistEnabled()), signatureEnabled false, signer zero. So mints need no signature today. Issue 1 is open (190 left, not paused). setSignatureEnabled (lines 118-124) is onlyOwner; owner is an immutable set to the deployer, 0x3ddb079eae517237fd9258441e8925920d55d816, embedded in the bytecode; a simulated call from it succeeds and one from another address reverts OnlyOwner. The owner has no code and nonce 41. If the owner enables the check with a signer that later takes real code, recover stops returning that signer under EIP-8151 and every mint reverts until the owner replaces the signer or disables the check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 140 uses ECDSA.recover only.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA over Solidity's ecrecover, which forwards the available gas.
- Ruled out: a closed path: the check is off and the signer unset at the block, but the owner is a live account without code and can turn it on with setSignatureEnabled, so the path is dormant, not closed.
- Ruled out: a proxy or copies: the dossier lists none and the address is not a proxy.
- Ruled out: holdings: the contract holds no ETH at the block; withdraw sends ETH to the owner without any signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
