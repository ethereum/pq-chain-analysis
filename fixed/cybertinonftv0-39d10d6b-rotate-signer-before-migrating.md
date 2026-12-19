---
id: cybertinonftv0-39d10d6b-rotate-signer-before-migrating
format: 2
title: 'CybertinoNFT: replace the mint signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signer's account takes real code, and the live owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  name: CybertinoNFTV0
  code: verified
  code_url: https://etherscan.io/address/0x15a81e05110d28edf0ed2f3d69a3f44b03192980#code
  proxy_of: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf657cf4f3fd674df92bc938413e28b9bb45d7ed0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  file: contracts/CybertinoNFT/CybertinoNFTV0.sol
  line: 252
  has: return ethSignedMessageHash.recover(signature) == signer;
  says: _verify recovers the signer with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-verify
  source: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  file: contracts/CybertinoNFT/CybertinoNFTV0.sol
  lines:
  - 135
  - 138
  has: _verify(messageHash, _signature),
  says: mint requires _verify to pass before it mints
  for:
  - evidence-1
  - what
- id: setter
  source: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  file: contracts/CybertinoNFT/CybertinoNFTV0.sol
  lines:
  - 221
  - 223
  has: function updateSigner(address _signer) public onlyOwner {
  says: updateSigner writes a new signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x15a81e05110d28edf0ed2f3d69a3f44b03192980'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: signer
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: signer()(address)
  is: '0x3c00f16c8ead50ea73535e41a4eb351648738f7c'
  says: the signer kept in storage at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x3c00f16c8ead50ea73535e41a4eb351648738f7c'
  is: empty
  says: the signer's account has no code, so an ECDSA key controls it
  for:
  - evidence-3
  - what
- id: owner
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: owner()(address)
  is: '0xde3b320ce9f8e8e22009a7895f5c15bda287a085'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xde3b320ce9f8e8e22009a7895f5c15bda287a085'
  min: 1
  says: the owner's account has sent transactions (270 at the block)
  for:
  - action
  - evidence-2
  - justification
- id: owner-can
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xde3b320ce9f8e8e22009a7895f5c15bda287a085'
  is: 0x
  says: a call of updateSigner from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-spent
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: CybertinoNFT_init(string,string,string,address,address)()
  args:
  - x
  - x
  - x
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer that also wrote the signer is spent, so updateSigner is the live setter
  for:
  - action
- id: paused
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: supply5
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: totalSupply(uint256)(uint256)
  args:
  - 5
  is: 41
  says: 41 NFTs of ID 5 were minted by the block
  for:
  - what
- id: max5
  call: '0x39d10d6b06312b4f92602f0d3928b64849430356'
  fn: maxSupply(uint256)(uint256)
  args:
  - 5
  is: 700
  says: ID 5 allows 700, so mints can still go through
  for:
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
- who: r-39d10d6b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CybertinoNFT proxy (added from implementation 0x15a81e05): mint and batchMint need an ECDSA signature
    of the stored signer (no code, nonce 0), no ERC-1271; the live owner (270 transactions) can replace it with
    updateSigner (simulated call succeeds). Minting open (ID 5, 41 of 700). Migration notice, PQ-17, INFORMATIONAL.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires _verify (CybertinoNFTV0.sol:135-138, 252) against stored signer; paused false, ID 5 at 41/700 (live); owner's updateSigner call succeeds"
  claims: "6a23e0188da585e87596100b296d7fcdcaf9581f1164647d2cf09a4d95b545c7"
related: []
---

## What happens

CybertinoNFT mints an NFT to a user when the signer it keeps in storage signs the mint with ECDSA. Minting is open at the block. If the signer's account takes real code its signatures are refused and mints fail; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [mint](https://etherscan.io/address/0x15a81e05110d28edf0ed2f3d69a3f44b03192980#code) requires _verify, which recovers the signature with ECDSA and compares it with the stored signer.
- [updateSigner](https://etherscan.io/address/0x15a81e05110d28edf0ed2f3d69a3f44b03192980#code) changes the signer; the owner, an account that has sent transactions, can call it.
- The signer at the block is [0x3c00…8f7c](https://etherscan.io/address/0x3c00f16c8ead50ea73535e41a4eb351648738f7c), an account without code.

## Reviewer notes

### Mechanism

mint (CybertinoNFTV0.sol, lines 119-147) checks the ID exists, the max supply and the replay mapping, then requires _verify (lines 135-138). _verify (lines 246-253) recovers the signer of the eth-signed message hash with ECDSA and compares it with the stored signer (0x3c00f16c8ead50ea73535e41a4eb351648738f7c, no code, nonce 0, presumed live). batchMint loops over mint. paused is false; ID 5 has 41 of 700 minted. updateSigner (line 221, onlyOwner) replaces the signer; the owner 0xde3b320ce9f8e8e22009a7895f5c15bda287a085 has sent 270 transactions and a call from it to updateSigner succeeds. Both initializers are spent. Under EIP-8151 the recovery returns no address for a signer with real code, so mint and batchMint revert with invalid signature; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation code.
- Ruled out: a mint path without the signature: the external functions of CybertinoNFTV0 are create, batchCreate (owner, mint amount 0 to the owner, line 83), mint, batchMint, setURI, pause, updateSigner, plus ERC-1155 transfers and Ownable; none mints a positive amount without _verify.
- Ruled out: a closed path: paused() is false and supply remains under the max for ID 5; the owner can toggle pause.
- Ruled out: other runners: the copies table lists only this proxy as running implementation 0x15a81e05; the sibling CybertinoCanvas proxy has its own card.
- Ruled out: a rated issue: no fixed gas to the precompile; the recovery is through the OpenZeppelin ECDSA library, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
