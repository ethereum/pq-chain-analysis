---
id: fudaoversedan-8fada690-fixed-signer
format: 2
title: 'FuDaoVerseDAN: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  name: FuDaoVerseDAN
  code: verified
  code_url: https://etherscan.io/address/0x8fada690acf90009f22cd32ab4ecbb2f3a80c817#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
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
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: contracts/FuDaoVerseDAN.sol
  line: 286
  has: return signerAddress == hash.recover(signature);
  says: whitelistSigned recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: contracts/FuDaoVerseDAN.sol
  line: 71
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x30926597d44246b2f5c34abdcea58177bd423c88'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: 'contracts/FuDaoVerseDAN.sol'
  line: 202
  has: '_safeMint(msg.sender, tokenSupply.current());'
  says: 'whitelistMint gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  data: '0xcf0be2770000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 77000000000000000
  reverts_with: "FuDaoVerseDAN: Invalid signature!"
  says: "a whitelist mint with a wrong signature passes the pause and the stage and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: paused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: stage()(uint8)
  is: "2"
  says: "the stage is 2, the private sale"
  for: [notes]
- id: state-3
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: tokenSupply()(uint256)
  is: "701"
  says: "701 tokens minted"
  for: [notes]
- id: state-4
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: presaleSupply()(uint256)
  is: "6666"
  says: "the presale cap, 6,666 tokens"
  for: [notes]
- id: state-5
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: presaleMintMax()(uint256)
  is: "10"
  says: "10 presale tokens per account"
  for: [notes]
- id: guard-1
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: "contracts/FuDaoVerseDAN.sol"
  line: 376
  has: "function pause(bool _state) public onlyOwner {"
  says: "the owner sets the pause"
  for: [notes]
- id: guard-2
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: "contracts/FuDaoVerseDAN.sol"
  line: 337
  has: "function setStage(uint8 _stage) public onlyOwner {"
  says: "the owner sets the stage"
  for: [notes]
- id: guard-3
  source: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  file: "contracts/FuDaoVerseDAN.sol"
  line: 353
  has: "function setPresaleMintMax(uint256 amount) public onlyOwner {"
  says: "the owner sets the limit per account"
  for: [notes]
- id: owner-now
  call: '0x8fada690acf90009f22cd32ab4ecbb2f3a80c817'
  fn: owner()(address)
  is: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x0299e52d3bc9ed7a43339361be9e8480de618ecc'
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
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "ca9cc1260be803e62ed48a53ce468f8a610cb4fee164aee27c91869d0dc82716"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "459adad63dd0f7f455c782ad870e38644df41776ef7f5aa1479e68603febfd5e"
related: []
---

## What happens

FuDaoVerseDAN checks an ECDSA signature in whitelistSigned and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [whitelistSigned](https://etherscan.io/address/0x8fada690acf90009f22cd32ab4ecbb2f3a80c817#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x8fada690acf90009f22cd32ab4ecbb2f3a80c817#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x3092…3c88](https://etherscan.io/address/0x30926597d44246b2f5c34abdcea58177bd423c88), an account without code.

## Reviewer notes

### Mechanism

whitelistSigned (contracts/FuDaoVerseDAN.sol, line 280) recovers a signer on line 286 and tests it on line 286 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 71 of contracts/FuDaoVerseDAN.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: whitelistMint needs paused off and stage 2, as they are now. 701 tokens are minted of the presale cap of 6,666, and an account can mint 10. Only the owner, the plain account 0x0299e52d, can change that (pause, setStage, setPresaleMintMax). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-03-26, recovering 0x3092…3c88; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
