---
id: ad-d88b8b8c-rotate-signer-before-migrating
format: 2
title: 'Ad: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The signed mint is closed. If the owner reopens it, a signer with real code breaks it; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  name: Ad
  code: verified
  code_url: https://etherscan.io/address/0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbfc3f52c68406ee159fc9045adc89162d18d15f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 221
impact: liveness
action: Replace the signer with setPrePubSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  line: 124
  has: address signerAddress = hash.toEthSignedMessageHash().recover(signString);
  says: _verifySinger recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  line: 125
  has: return signerAddress == pubPureSaleSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  line: 139
  has: function setPrePubSigner
  says: setPrePubSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stage-condition
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  line: 130
  has: require(status == Status.PubPreSale, "ADE006");
  says: prePublicMint, the caller of _verifySinger, runs only in the PubPreSale stage
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-names
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  lines:
  - 51
  - 52
  has: Finished, //3 PubPreSale //4
  says: Stage 3 is Finished and stage 4 is PubPreSale
  for:
  - what
  - evidence-3
  - notes
- id: stage-closed
  call: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  fn: getStatus()(uint8,uint256,uint256,uint256,uint256,uint256)
  is:
  - '3'
  - '19375000000000000'
  - '5'
  - '5555'
  - '5555'
  - '5555'
  says: The sale stage is 3, Finished, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  file: contracts/Ad.sol
  lines:
  - 180
  - 181
  has: function setStatus(Status _status, uint256 _amount, uint256 _price, uint256 _stageTotalSupply, uint256 _stageSupply) public onlyOwner { status = _status;
  says: The owner can set any stage, PubPreSale included
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a'
  fn: owner()(address)
  is: '0xbfc3f52c68406ee159fc9045adc89162d18d15f4'
  says: The owner can reopen the stage and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xbfc3f52c68406ee159fc9045adc89162d18d15f4'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xbfc3f52c68406ee159fc9045adc89162d18d15f4'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: prePublicMint needs PubPreSale (Ad.sol:130); status 3 Finished; owner EOA can setStatus and setPrePubSigner (Ad.sol:139,180); no 1271"
  claims: "da5c8fe93f6016c7d078ec9fa1817e05411088674cdef8e61c429b90ca7f3ac2"
related: []
---

## What happens

Ad's only signed function, prePublicMint, is closed: the sale stage is Finished. The owner can reopen it; then it needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [prePublicMint](https://etherscan.io/address/0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a#code) runs only in the PubPreSale stage and recovers the signature with ECDSA against the stored signer.
- [setPrePubSigner and setStatus](https://etherscan.io/address/0xd88b8b8c45a0531229dbbf93b8c503bfbe17e86a#code) replace the signer and reopen the stage; only the owner can call them.
- The sale stage is Finished; the owner is [0xbfc3…15f4](https://etherscan.io/address/0xbfc3f52c68406ee159fc9045adc89162d18d15f4), an account without code.

## Reviewer notes

### Mechanism

_verifySinger (contracts/Ad.sol, line 122) recovers a signer on line 124 and tests it on line 125 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setPrePubSigner (contracts/Ad.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getStatus() returns stage 3 (Finished) and prePublicMint (line 130) needs stage 4 (PubPreSale). The owner, an account without code that has sent transactions, can reopen it with setStatus (lines 180-181); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed PubPreSale stage and the owner's way to reopen it; migration notice and rating stand.
