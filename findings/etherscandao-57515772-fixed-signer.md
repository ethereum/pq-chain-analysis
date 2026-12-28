---
id: etherscandao-57515772-fixed-signer
format: 2
title: 'EtherScanDAO: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  name: EtherScanDAO
  code: verified
  code_url: https://etherscan.io/address/0x575157729e5e9d6383be5278238be6161c44d2d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  file: EtherScanDAO.sol
  line: 52
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "EtherscanDAO: Invalid signer");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  file: EtherScanDAO.sol
  line: 35
  has: cSigner = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  fn: cSigner()(address)
  is: '0x6b781478f4f96c5c9495349d384e58fe93059384'
  says: A signer fixed at deployment is 0x6b781478f4f96c5c9495349d384e58fe93059384 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6b781478f4f96c5c9495349d384e58fe93059384'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  file: 'EtherScanDAO.sol'
  line: 50
  has: 'keccak256(abi.encode(MINT_CALL_HASH_TYPE, msg.sender, amount))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  data: '0xabf2ebd81b00000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Invalid signer"
  says: "a claim with a wrong signature passes the cap and the counter and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  fn: totalSupply()(uint256)
  is: "50132256665457626491760220000000"
  says: "50,132,256,665,457,626,491,760,220,000,000 units minted"
  for: [notes]
- id: state-2
  call: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  fn: MAX_SUPPLY()(uint256)
  is: "100000000000000000000000000000000"
  says: "the cap, 100,000,000,000,000,000,000,000,000,000,000 units"
  for: [notes]
- id: guard-1
  source: '0x575157729e5e9d6383be5278238be6161c44d2d9'
  file: "EtherScanDAO.sol"
  line: 47
  has: "require(minted(msg.sender) == 0, \"EtherscanDAO: Claimed\");"
  says: "one claim per account"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e7607d215674d6d2ce98e252e8b6943bb27703db85fffd0e2ca3499f09be41bf"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "e28820d0ac9173ef0fef5e70a8d86cc38fd190efedb8526a305ff331a1b47eac"
related: []
---

## What happens

EtherScanDAO accepts a call to claim only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Claimants can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [claim](https://etherscan.io/address/0x575157729e5e9d6383be5278238be6161c44d2d9#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x575157729e5e9d6383be5278238be6161c44d2d9#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x6b78…9384](https://etherscan.io/address/0x6b781478f4f96c5c9495349d384e58fe93059384), an account without code.

## Reviewer notes

### Mechanism

claim (EtherScanDAO.sol, line 42) recovers a signer on line 52 and tests it on line 52 against a signer fixed at deployment (cSigner() returns 0x6b781478f4f96c5c9495349d384e58fe93059384). Neither isValidSignature selector is in the code, so that account is never asked. cSigner is written on line 35 of EtherScanDAO.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: claim allows one claim per account, under a cap of 100 trillion tokens (18 decimals), of which 50.13 trillion are minted. Both are fixed in the code; there is no window, pause or owner. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2024-06-27, recovering 0x6b78…9384; 4 transactions called the address in the 90 days before the block. 2 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
