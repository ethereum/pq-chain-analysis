---
id: publicmintcontrollerfactory-94a6620d-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose mints that carry the platform fee and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  name: PublicMintControllerFactory
  code: verified
  code_url: https://etherscan.io/address/0x94a6620daeb4b426d05feeb3000548dc5dcf825f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  file: fees/MintFeeAuthority.sol
  line: 26
  has: if (ECDSA.recover(digest, signature) != mintFeeSigner) revert InvalidMintFee();
  says: collectMintFee recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  file: fees/MintFeeAuthority.sol
  line: 15
  has: mintFeeSigner = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  fn: mintFeeSigner()(address)
  is: '0x67f88866331cc75b2fa0776cc24fe7adc03e04f2'
  says: A signer fixed at deployment is 0x67f88866331cc75b2fa0776cc24fe7adc03e04f2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x67f88866331cc75b2fa0776cc24fe7adc03e04f2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x9ccb41bef7c7a0eb09a4d2eae1777224f3dae647a5897aa22b516ed0979fa3ee'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  file: 'public-mint/PublicMintController.sol'
  line: 195
  has: 'function mintWithFee(MintRequest calldata request, bytes32[] calldata allowlistProof, InventoryItem[] calldata inventory, uint256 fee, bytes calldata authorization) external payable nonReentrant {'
  says: 'the minter sends the mint with the fee and its authorization'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  data: '0xf69a3dca0000000000000000000000007e57000000000000000000000000000000000abc0101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000000000000000000000000000000000006afd10b300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "0xc288bf8f"
  says: "a call with a wrong signature is refused (InvalidMintFee)"
  for: [notes]
- id: guard-1
  source: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  file: "fees/MintFeeAuthority.sol"
  line: 20
  has: "if (recipient == address(0) || deadline < block.timestamp || deadline > block.timestamp + 10 minutes) revert InvalidMintFee();"
  says: "the deadline window and the recipient are the only tests before the signature"
  for: [notes]
- id: guard-2
  source: '0x94a6620daeb4b426d05feeb3000548dc5dcf825f'
  file: "fees/MintFeeAuthority.sol"
  line: 26
  has: "if (ECDSA.recover(digest, signature) != mintFeeSigner) revert InvalidMintFee();"
  says: "then the signature"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose mints that carry the platform fee; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2feacd877db8692aec488642492b5208eb4063a3798253354056909b7d221af4"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "fa34e2814a46dd0952b332c7bd48807f6fdcd9aa250834eb919753735450d892"
related: []
---

## What happens

This contract accepts a call to collectMintFee only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [collectMintFee](https://etherscan.io/address/0x94a6620daeb4b426d05feeb3000548dc5dcf825f#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x94a6620daeb4b426d05feeb3000548dc5dcf825f#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x67f8…04f2](https://etherscan.io/address/0x67f88866331cc75b2fa0776cc24fe7adc03e04f2), an account without code.

## Reviewer notes

### Mechanism

collectMintFee (fees/MintFeeAuthority.sol, line 18) recovers a signer on line 26 and tests it on line 26 against a signer fixed at deployment (mintFeeSigner() returns 0x67f88866331cc75b2fa0776cc24fe7adc03e04f2). Neither isValidSignature selector is in the code, so that account is never asked. mintFeeSigner is written on line 15 of fees/MintFeeAuthority.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: collectMintFee has no flag, cap, pause or owner. A signature must name a deadline at most 10 minutes ahead. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2026-10-10, recovering 0x67f8…04f2; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
