---
id: holographicskies-282c903a-fixed-signer
format: 2
title: 'HolographicSkies: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  name: HolographicSkies
  code: verified
  code_url: https://etherscan.io/address/0x282c903ac19d4c0a253417eaeef44a50468f984b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c3acbbafe6b7feeb2d05d200cb8215dad0cccb1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: HolographicSkies.sol
  line: 94
  has: address signerMint = signatureSignerMint(_to, _tokensURI, _timestamp, msg.value, v, r, s);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: HolographicSkies.sol
  line: 95
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: HolographicSkies.sol
  line: 23
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: 'HolographicSkies.sol'
  line: 88
  has: 'function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {'
  says: 'mint does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  data: '0x3f288cb80000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000027a7a000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 1000000000000000000
  reverts_with: "Not authorized to mint"
  says: "a mint with a wrong signature passes the pause, the price and the cap and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  fn: getPause()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: guard-1
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: "HolographicSkies.sol"
  line: 56
  has: "function setPause(bool _pause) public onlyOwner {"
  says: "the owner sets the pause"
  for: [notes]
- id: guard-2
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: "HolographicSkies.sol"
  line: 52
  has: "function setMaxSupply(uint256 _maxSupply) public onlyOwner {"
  says: "the owner sets the cap"
  for: [notes]
- id: guard-3
  source: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  file: "HolographicSkies.sol"
  line: 97
  has: "require(_timestamp >= block.timestamp - 300, \"Out of time\");"
  says: "a signature works for 300 seconds"
  for: [notes]
- id: owner-now
  call: '0x282c903ac19d4c0a253417eaeef44a50468f984b'
  fn: owner()(address)
  is: '0x9c3acbbafe6b7feeb2d05d200cb8215dad0cccb1'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x9c3acbbafe6b7feeb2d05d200cb8215dad0cccb1'
  is: empty
  says: "the owner is a plain account"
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
  claims: "989119eab1b496abdd90bec93813afc97ada372417bf43b5431f20bdef43c6f0"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "63d30fb58a7300f9e6f68130b7f837ea13db2bc44871b695dff5785ac1e13294"
related: []
---

## What happens

HolographicSkies accepts a call to mint only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [mint](https://etherscan.io/address/0x282c903ac19d4c0a253417eaeef44a50468f984b#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x282c903ac19d4c0a253417eaeef44a50468f984b#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x4aea…5775](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775), an account without code.

## Reviewer notes

### Mechanism

mint (HolographicSkies.sol, line 88) recovers a signer on line 94 and tests it on line 95 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. SignerAddress is written on line 23 of HolographicSkies.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mint needs the pause off, as it is now, and room under maxSupply, which the run shows. A signature works for 300 seconds after its timestamp. Only the owner, the plain account 0x9c3acbba, can change that (setPause, setMaxSupply). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2025-08-20, recovering 0x4aea…5775; 14 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
