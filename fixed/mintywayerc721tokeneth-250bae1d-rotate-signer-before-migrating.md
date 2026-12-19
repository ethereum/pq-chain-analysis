---
id: mintywayerc721tokeneth-250bae1d-rotate-signer-before-migrating
format: 2
title: 'MintywayERC721TokenETH: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  name: MintywayERC721TokenETH
  code: verified
  code_url: https://etherscan.io/address/0x250bae1d292639e4ca42dd7108753a38421315dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f4f89b6a6a16469297b2e4df9ea6e788a364ee7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  file: MintywayERC721ETH.sol
  line: 83
  has: ).toEthSignedMessageHash().recover(_signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  file: MintywayERC721ETH.sol
  line: 84
  has: 'require(signers[signer], "SingularToken: Invalid signature");'
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x250bae1d292639e4ca42dd7108753a38421315dd'
  file: MintywayERC721ETH.sol
  line: 38
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (MintywayERC721ETH.sol:83-84) recovers with ECDSA against the signers list, neither 1271 selector is present, and the owner (a code-less EOA, presumed live) can call addSigner/removeSigner."
  claims: "2304ea671e8ce909f8e629fa635860fd207755c71dd4ed361ddd4b83af24f89e"
related: []
---

## What happens

MintywayERC721TokenETH accepts a call to mint only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [mint](https://etherscan.io/address/0x250bae1d292639e4ca42dd7108753a38421315dd#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0x250bae1d292639e4ca42dd7108753a38421315dd#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

mint (MintywayERC721ETH.sol, line 64) recovers a signer on line 83 and tests it on line 84 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (MintywayERC721ETH.sol, line 38) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
