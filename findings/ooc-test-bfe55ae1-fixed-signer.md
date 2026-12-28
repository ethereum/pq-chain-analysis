---
id: ooc-test-bfe55ae1-fixed-signer
format: 2
title: 'OOC_test: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  name: OOC_test
  code: verified
  code_url: https://etherscan.io/address/0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9faf461c1720a875be2a5909e2ea405660a9d6a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: VOC/VOC_ERC721A.sol
  line: 342
  has: require(signcheck(signinfo)==signer,"error signer");
  says: checkandmint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: 'VOC/VOC_ERC721A.sol'
  line: 81
  has: 'address immutable signer = msg.sender;'
  says: the signer is the account that deployed the contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9faf461c1720a875be2a5909e2ea405660a9d6a2'
  is: empty
  says: 'the deployer, which is the signer, has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: 'VOC/VOC_ERC721A.sol'
  line: 344
  has: 'require(msg.sender==gainer,"sender is no gainer");'
  says: 'the signed data names the caller, so the buyer sends the mint'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  data: '0xe28155be0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 500000000
  reverts_with: "error signer"
  says: "a mint with a wrong signature stops at the signature, the first test"
  for: [notes]
- id: state-1
  call: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  fn: block_timestamp()(uint256)
  is: "1671811000"
  says: "the time the contract goes by, 1,671,811,000: a stored value, not the block time"
  for: [notes]
- id: state-2
  call: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  fn: totalSupply()(uint256)
  is: "6"
  says: "6 tokens minted"
  for: [notes]
- id: guard-1
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: "VOC/VOC_ERC721A.sol"
  lines: [244, 246]
  has: "require(block_timestamp()<=end_time,\"Out of time\");\n        unchecked{\n            platform[_platform]+=quantity;"
  says: "OOC_mint ends at end_time, by that clock"
  for: [notes]
- id: guard-2
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: "VOC/VOC_ERC721A.sol"
  line: 76
  has: "uint256 constant end_time=1671638400;"
  says: "the end of the mint"
  for: [notes]
- id: guard-3
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: "VOC/VOC_ERC721A.sol"
  lines: [101, 102]
  has: "function debugtime(uint256 _fack_time)public{\n        fack_time=_fack_time;"
  says: "debugtime sets the stored time"
  for: [notes]
- id: guard-4
  source: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  file: "VOC/VOC_ERC721A.sol"
  line: 51
  has: "uint256 constant total_supply = 10000;"
  says: "the cap, 10,000 tokens"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
- id: signer-in-code
  bytecode: '0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6'
  has: 9faf461c1720a875be2a5909e2ea405660a9d6a2
  says: 'the signer stands in the runtime code'
  for: [evidence-3, notes]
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
  claims: "1a891292720d892bd9ece45b701c0c672181d742cda4bad952c656f98ca86d68"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer 0x9faf461c is the immutable deployer in the code; with it a signed mint passes on a fork once the stored time is earlier, and is refused Out of time as stored"
  claims: "b3b848eef941e939f52555cf0a678488abbcfdc2daddf7981eeb7ba1d8344221"
related: []
---

## What happens

OOC_test checks an ECDSA signature in checkandmint and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [checkandmint](https://etherscan.io/address/0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xbfe55ae1da00e4d03e34bcb9aa86008bb6f77fc6#code); the verified source has no function that writes it afterwards.
- The signer is the deployer, [0x9faf…d6a2](https://etherscan.io/address/0x9faf461c1720a875be2a5909e2ea405660a9d6a2), an account without code.

## Reviewer notes

### Mechanism

checkandmint (VOC/VOC_ERC721A.sol, line 341) recovers a signer on line 342 and tests it on line 342 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 81 of VOC/VOC_ERC721A.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function is closed at the block, but not for good. OOC_mint tests its window against a time the contract stores: 1,671,811,000 at the block, past the end of the mint at 1,671,638,400. debugtime and debug can set that time again, and with an earlier one a signed mint passes (check `full-run`). 6 of 10,000 tokens are minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209); corrected the signer: the deployer, not the address of the latest check, whose signature was wrong.
