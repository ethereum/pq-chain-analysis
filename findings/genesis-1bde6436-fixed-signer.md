---
id: genesis-1bde6436-fixed-signer
format: 2
title: 'Genesis: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  name: Genesis
  code: verified
  code_url: https://etherscan.io/address/0x1bde6436f766ae99ca666be34d046fcd26059b78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x962c53cc0d27bc962b68e25ba51e2e412bf5ff91'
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
  source: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  file: contracts/Genesis.sol
  line: 137
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: verifySignedAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  file: contracts/Genesis.sol
  line: 138
  has: return signer == publicKey;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  file: contracts/Genesis.sol
  line: 31
  has: address internal constant publicKey = 0x91e5a1F35F883F86dAc54F5E1F170f142F58AB21;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x91e5a1f35f883f86dac54f5e1f170f142f58ab21'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  file: 'contracts/Genesis.sol'
  line: 136
  has: 'bytes32 prefixedHashMessage = keccak256(abi.encodePacked(prefix, keccak256(abi.encodePacked(msg.sender))));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  data: '0x10aec4a60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 80000000000000000
  reverts_with: "Unable to verify server signature!"
  says: "a mint with a wrong signature passes the cap and the limit and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  fn: tokenIDs()(uint256)
  is: "76"
  says: "76 tokens minted"
  for: [notes]
- id: state-2
  call: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  fn: maxSupply()(uint256)
  is: "8888"
  says: "the cap, 8,888 tokens"
  for: [notes]
- id: guard-1
  source: '0x1bde6436f766ae99ca666be34d046fcd26059b78'
  file: "contracts/Genesis.sol"
  line: 19
  has: "uint256 private constant maxNumberUserCanMint = 3;"
  says: "an account can hold 3 tokens"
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
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "43066874c8d19d856e6ede55d583fe2b71601cfd6d50dcaa148cf4345d93d20e"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "ce364c0d65f80397fa51cab48cc5c077dd5f386af2f334bde26c7f7712a305c9"
related: []
---

## What happens

Genesis checks an ECDSA signature in verifySignedAddress and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [verifySignedAddress](https://etherscan.io/address/0x1bde6436f766ae99ca666be34d046fcd26059b78#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x1bde6436f766ae99ca666be34d046fcd26059b78#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x91e5…ab21](https://etherscan.io/address/0x91e5a1f35f883f86dac54f5e1f170f142f58ab21), an account without code.

## Reviewer notes

### Mechanism

verifySignedAddress (contracts/Genesis.sol, line 123) recovers a signer on line 137 and tests it on line 138 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. publicKey is written on line 31 of contracts/Genesis.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mint has no flag, window or pause. 76 of 8,888 tokens are minted, the cap is fixed in the code, and an account can hold 3. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-11-04, recovering 0x91e5…ab21; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
