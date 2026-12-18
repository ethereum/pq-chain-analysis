---
id: visualmassagemodule-e255fd35-rotate-signer-before-migrating
format: 2
title: Private-sale signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed collects stop if the signer moves to real code; the owner can set a new signer for the sale.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  name: VisualMassageModule
  code: verified
  code_url: https://etherscan.io/address/0xe255fd35cec33a10e46c807423ea318c072de5d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9cbf8c606322e23215b9932d57c3d9115305608'
value:
  usd: 49625
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new signer with setHelixSigner before the private-sale signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  file: '@dievardump-web3/signed-allowances/contracts/SignedAllowance.sol'
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the signature is recovered with ECDSA and must equal the given signer
  for:
  - evidence-1
  - justification
  - what
- id: cws
  source: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  file: contracts/VisualMassageModule.sol
  lines:
  - 272
  - 277
  has: helix.signer
  says: collectWithSignature checks the signature against the current helix's signer
  for:
  - evidence-1
  - what
- id: nosig
  source: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  file: contracts/VisualMassageModule.sol
  line: 263
  has: if (helix.signer == address(0)) revert NotClaimable();
  says: the signed collect reverts when the current helix has no signer
  for:
  - what
- id: setsigner
  source: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  file: contracts/VisualMassageModule.sol
  lines:
  - 421
  - 430
  has: helix.signer = signer;
  says: setHelixSigner, owner only, replaces a helix's signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  fn: owner()(address)
  is: '0xe9cbf8c606322e23215b9932d57c3d9115305608'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
- id: active
  call: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  fn: collectActive()(bool)
  is: true
  says: collecting is active
  for:
  - what
- id: helix
  call: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  fn: currentHelixId()(uint256)
  is: 1
  says: the current helix is 1
  for:
  - what
- id: h1
  call: '0xe255fd35cec33a10e46c807423ea318c072de5d2'
  fn: helixes(uint256)(uint16,uint16,address,uint256)
  args:
  - 1
  is:
  - 1
  - 100
  - '0x0000000000000000000000000000000000000000'
  - 1000000000000000000
  says: 'helix 1 has no signer: a public sale at 1 ETH'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e255fd35, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VisualMassage''s NFT module: a private-sale collect needs an ECDSA signature equal to the sale''s
    stored signer, which the owner replaces with setHelixSigner. A signer whose account takes real code stops the
    signed collects: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The card states the
    signed path is closed at the block (the current sale is the open one, with no signer) until the owner reopens
    a private sale. The 27.5 ETH held is sale money the owner pays out without a signature; whose stays empty. The
    refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collectWithSignature needs recover == the current helix's stored signer (SignedAllowance.sol:86, VisualMassageModule.sol:263-277); the owner EOA (nonce 386) can reopen it by setHelixSigner"
  claims: "47694f07c255c041f3feebbb3d3dc441bf1fd8327ed08defb1c832f77868ece6"
related: []
---

## What happens

A private sale of these NFTs needs an ECDSA signature from its stored signer. If that signer's account takes real code, these signatures fail; an EIP-7702 delegation keeps working. The open sale needs no signature; the signed path stays closed until the owner reopens a private one.

## Evidence

- [collectWithSignature](https://etherscan.io/address/0xe255fd35cec33a10e46c807423ea318c072de5d2#code) requires a signature recovered with ECDSA to equal the current sale's stored signer.
- [setHelixSigner](https://etherscan.io/address/0xe255fd35cec33a10e46c807423ea318c072de5d2#code) lets the owner replace a sale's signer.

## Reviewer notes

### Mechanism

collectWithSignature (VisualMassageModule.sol 252-283) reverts unless the current helix has a signer (line 263), then calls _validateSignature (SignedAllowance.sol 76-92), which requires message.recover(signature) == helix.signer (line 86). setHelixSigner (lines 421-432, onlyOwner) replaces a helix's signer; configureHelix and setCurrentHelix let the owner open a new private helix. At the block collectActive is true and currentHelixId is 1, whose signer is zero, so collectWithSignature reverts NotClaimable; only helix 0 has a signer (0x7e6b4c02…, no code). The current helix was 0 at block 14,057,714, the last known signed collect.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none (SignedAllowance.sol 76-92).
- Ruled out: funds held: the 27.5 ETH are sale proceeds that withdraw (owner-only) pays out without any signature (lines 290-296).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
