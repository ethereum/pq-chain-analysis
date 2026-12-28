---
id: beekind-d0fe9644-fixed-signer
format: 2
title: Beelist mint signer is assigned at deployment
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the beelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  name: Beekind
  code: verified
  code_url: https://etherscan.io/address/0xd0fe964404bf78ce40db239ddfa95233f16ffcda#code
  copies: 1
  upgradeable: 'no'
  admin: '0x228c2347407d5ce72e51e9a6e57f6fe484b2c91c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: name
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 26
  has: contract Beekind is ERC721A
  says: the contract is declared Beekind
  for:
  - name
- id: ctor
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 53
  has: beelistSigner = _beelistSigner;
  says: the constructor assigns the beelist signer
  for:
  - justification
  - what
  - action
- id: fn
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 58
  has: function beelistbZzZz(bytes calldata _signature)
  says: the beelist mint takes a signature
  for:
  - evidence-1
  - what
- id: rec
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 64
  has: .recover(_signature) == beelistSigner,
  says: the recovered address is compared with beelistSigner
  for:
  - evidence-1
  - what
  - action
- id: need2
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 59
  has: require(saleState == 2,
  says: the beelist mint requires sale state 2
  for:
  - justification
  - what
- id: setsale
  source: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  file: src/Beekind.sol
  line: 115
  has: function setSaleState(uint8 _saleState) external onlyOwner
  says: setSaleState is owner-only
  for:
  - what
- id: owner
  call: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  fn: owner()(address)
  is: '0x228c2347407d5ce72e51e9a6e57f6fe484b2c91c'
  says: the owner read at the block
  for:
  - what
- id: slot13
  storage: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  slot: '0xd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 13 reads 1
  for:
  - what
- id: slot23
  storage: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  slot: '0x17'
  is: '0x0000000000000000000000008bdcde94dab44193f7d12d847215cfa6d3a9b43d'
  says: slot 23 holds the stored signer address
  for:
  - what
- id: state-msg
  call: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  data: '0x34f9510b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000416962df2b1cca078b89b5575f4610426f8d3b285bc6cc02dcb5b264266cfcee211da51a40bf823bf0d69217b3084825f84b3939dc9eae614a6bc7023d5c55516a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  reverts_with: Beelist is not active.
  says: at the block the beelist mint reverts with the sale-state message
  for:
  - justification
  - what
- id: diff-ok
  call: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  data: '0x34f9510b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000416962df2b1cca078b89b5575f4610426f8d3b285bc6cc02dcb5b264266cfcee211da51a40bf823bf0d69217b3084825f84b3939dc9eae614a6bc7023d5c55516a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0xd0fe964404bf78ce40db239ddfa95233f16ffcda':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000002'
        '0x0000000000000000000000000000000000000000000000000000000000000017': '0x000000000000000000000000a023a0f5377cb1f72f80cbe2e826f773f22f8d39'
  is: 0x
  says: with sale state 2 and a test key in slot 23, that key's signature over the caller is accepted
  for:
  - what
- id: diff-sig
  call: '0xd0fe964404bf78ce40db239ddfa95233f16ffcda'
  data: '0x34f9510b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000416962df2b1cca078b89b5575f4610426f8d3b285bc6cc02dcb5b264266cfcee211da51a40bf823bf0d69217b3084825f84b3939dc9eae614a6bc7023d5c55516a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0xd0fe964404bf78ce40db239ddfa95233f16ffcda':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: Invalid signature
  says: with sale state 2 and the stored signer, the same signature is rejected
  for:
  - what
- id: signer-code
  code: '0x8bdcde94dab44193f7d12d847215cfa6d3a9b43d'
  is: empty
  says: the stored signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x8bdcde94dab44193f7d12d847215cfa6d3a9b43d'
  is: 0
  says: the stored signer account has sent 0 transactions
  for:
  - what
- id: "who-sends"
  source: "0xd0fe964404bf78ce40db239ddfa95233f16ffcda"
  file: "src/Beekind.sol"
  line: 70
  has: "_mint(msg.sender, 1);"
  says: "beelistbZzZz acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-0xd0fe9644, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Migration notice: the beelist signer is stored from the constructor; the
    sale state reads 1, not the 2 it requires.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ctor/rec/fn (signer set only in the constructor, no setter in source), need2+slot13+state-msg (sale state 1, beelist mint reverts at the block, i.e. dormant), setsale+owner (owner can open it), diff-ok/diff-sig (slot 23 is the compared signer), signer-code/nonce."
  claims: "95ccdabc1f83a99ae9cdac1a8e4e0de61b9ef468cb0525493941009330c6795d"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fn/rec compare the recovered address to beelistSigner set in ctor; need2 and state-msg show sale state 1 at block (owner can set it back); signer has no code; buyers lose, unfixed third-party"
  claims: "828ad0e5f1b2944bae6888657f4b4dd28c4a5366bc1f068e9e8a908f869e83ed"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fn/rec compare the recovered address to beelistSigner set in ctor; need2 and state-msg show sale state 1 at block (owner can set it back); signer has no code; buyers lose, unfixed third-party"
  claims: "8e1990ef47b181ee9db4fa0cfe901baecae72dd9c36090c9c39f60a03daf21ca"
related: []
---

## What happens

The beelist mint needs an ECDSA signature from one signer stored at deployment. If its account takes real code, that mint fails and allowlisted buyers can't make it vouch; an EIP-7702 delegation keeps working. The sale is in another state now; the owner can switch it.

## Evidence

- [beelistbZzZz](https://etherscan.io/address/0xd0fe964404bf78ce40db239ddfa95233f16ffcda#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

fn and rec: the signed call recovers an address and compares it to beelistSigner. ctor: the constructor assigns it. diff-ok and diff-sig: with the sale-state slot at 2, slot 23 is the compared value (a key stored there passes, the stored value rejects that key's signature). state-msg and need2: the call reverts with the sale-state message at the block. Amended text: allowlisted buyers need the key's signature and lose the beelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 claim is made here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
