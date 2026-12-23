---
id: julswapcrosschainnode-7aa1005b-rotate-signer-before-migrating
format: 2
title: Stored signer reads zero and an owner account can set it
status: candidate
severity: INFORMATIONAL
justification: signer() reads the zero address; setSigner is onlyOwner and the owner reads an account with no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  name: JulSwapCrossChainNode
  code: verified
  code_url: https://etherscan.io/address/0x7aa1005b47161dbe47a70db2ded957602691d83f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43540c648cac5dc392ca627b5987dd93354d8313'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: signer-zero
  call: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer() reads the zero address at the block
  for:
  - justification
  - what
- id: owner-read
  call: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  fn: owner()(address)
  is: '0x43540C648cAC5DC392cA627b5987dd93354D8313'
  says: owner() reads this address at the block
  for:
  - justification
  - what
- id: owner-nocode
  code: '0x43540c648cac5dc392ca627b5987dd93354d8313'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x43540c648cac5dc392ca627b5987dd93354d8313'
  is: 31
  says: the owner account has sent 31 transactions at the block
  for:
  - what
- id: paused
  call: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  fn: paused()(bool)
  is: false
  says: paused() reads false at the block
  for:
  - notes
- id: setter
  source: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  file: contracts/SigVerifier.sol
  line: 25
  has: function setSigner(address _signer) public onlyOwner {
  says: setSigner carries the onlyOwner modifier
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  file: contracts/SigVerifier.sol
  lines:
  - 36
  - 37
  has: require(_signer == signer, "invalid signer");
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - what
- id: signed-fn
  source: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  file: contracts/JulSwapCrossChainNode.sol
  lines:
  - 458
  - 492
  has: verifySig(signHash, _src.quoteSig);
  says: the whole _verify body ends by checking the quote signature against the stored signer
  for:
  - notes
- id: verify-call
  source: '0x7aa1005b47161dbe47a70db2ded957602691d83f'
  file: contracts/JulSwapCrossChainNode.sol
  lines:
  - 112
  - 113
  has: _verify(_execs, _src);
  says: srcExecute calls _verify when more than one execution is given
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7aa1005b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: signer() reads the zero address; setSigner is onlyOwner and the owner reads
    an account with no code. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() zero, owner() code-less with nonce 31, onlyOwner setSigner and the recover-vs-signer compare are all read by checks; the card states what it read and leaves the rest as questions."
  claims: "9251debf3e17cf1bd00e9b81510ce24b4bcffdbbf73746139bc5cf2b43a0bf83"
related: []
---

## What happens

signer() reads the zero address. owner() reads an account with no code and 31 sent transactions. setSigner carries onlyOwner. The signature check compares the recovered address with the stored signer.

## Evidence

- [setSigner and the signer compare](https://etherscan.io/address/0x7aa1005b47161dbe47a70db2ded957602691d83f#code) are in the verified source.

## Reviewer notes

### Mechanism

signed-fn shows the whole _verify body ending in the signer check; verify-call shows where it is called; compare shows the recovered address compared with the stored signer; setter shows the onlyOwner guard; paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- What else gates the signed path beyond the whole _verify body (signed-fn) and the call at lines 112-113 (verify-call)?
- Can the owner's account still sign, and does it intend to set a signer?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
