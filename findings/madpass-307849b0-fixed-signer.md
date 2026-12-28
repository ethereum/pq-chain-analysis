---
id: madpass-307849b0-fixed-signer
format: 2
title: 'MadPass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  name: MadPass
  code: verified
  code_url: https://etherscan.io/address/0x307849b04c1edde559ba9880a592fd3981cb3b10#code
  copies: 1
  upgradeable: 'no'
  admin: '0x895fe75d025efe41d30e38703ec28fab68545f03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: contracts/MadPass.sol
  line: 164
  has: address signer = messageHash.recover(signature);
  says: _checksignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: contracts/MadPass.sol
  line: 165
  has: require(signer == signingAdrress, "Signer address mismatch.");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: contracts/MadPass.sol
  line: 84
  has: signingAdrress = _signingAdrress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x895fe75d025efe41d30e38703ec28fab68545f03'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: 'contracts/MadPass.sol'
  line: 274
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  data: '0xe26f1ca70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Signer address mismatch."
  says: "an OG mint with a wrong signature passes the flag and the caps and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  fn: canMint()(bool)
  is: true
  says: "the mint flag is on"
  for: [notes]
- id: state-2
  call: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  fn: mintedNumberOG()(uint256)
  is: "1692"
  says: "1,692 OG passes minted"
  for: [notes]
- id: state-3
  call: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  fn: mintedNumberNormal()(uint256)
  is: "5"
  says: "5 normal passes minted"
  for: [notes]
- id: guard-1
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: "contracts/MadPass.sol"
  lines: [47, 51]
  has: "uint256 private constant MAX_SUPPLY_TEAM = 0;\n    uint256 private constant MAX_SUPPLY_OG = 3315 - MAX_SUPPLY_TEAM;\n    uint256 private constant MAX_SUPPLY_NORMAL = 4462;\n    uint256 private constant MAX_MINT_USER = 2;\n    uint256 private constant MAX_MINT_OG = 200;"
  says: "the caps and the limits per account"
  for: [notes]
- id: guard-2
  source: '0x307849b04c1edde559ba9880a592fd3981cb3b10'
  file: "contracts/MadPass.sol"
  line: 321
  has: "canMint = true;"
  says: "the one place that writes the flag turns it on"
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
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "1a5311fabd9b7d62403dee3a76a5153e3576016d9c58472e9509bf843e1f8b2f"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "90adc557181c7bf9b79ddc49521725200c07adad22196c894de59becd7af82ca"
related: []
---

## What happens

MadPass checks an ECDSA signature in _checksignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_checksignature](https://etherscan.io/address/0x307849b04c1edde559ba9880a592fd3981cb3b10#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x307849b04c1edde559ba9880a592fd3981cb3b10#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x895f…5f03](https://etherscan.io/address/0x895fe75d025efe41d30e38703ec28fab68545f03), an account without code.

## Reviewer notes

### Mechanism

_checksignature (contracts/MadPass.sol, line 148) recovers a signer on line 164 and tests it on line 165 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signingAdrress is written on line 84 of contracts/MadPass.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: both signed mints need canMint on, as it is now; startMint, the only function that sets it, turns it on. 1,692 of 3,315 OG passes and 5 of 4,462 normal passes are minted. An account can mint up to its signed limit, at most 200, or 2 normal passes. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2023-12-08, recovering 0x895f…5f03; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
