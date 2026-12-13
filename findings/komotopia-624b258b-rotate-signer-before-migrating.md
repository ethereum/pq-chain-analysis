---
id: komotopia-624b258b-rotate-signer-before-migrating
format: 2
title: Komotopia mint signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A presale signer on real code stops counting; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  name: Komotopia
  code: verified
  code_url: https://etherscan.io/address/0x624b258b08ecf04673ed247a97e9e8346987b419#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc489fbcb2553063e04691cd3598a040caa9f0ac2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the presale signer key with its setter before that key's account moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  fn: name()(string)
  args: []
  is: Komotopia
  says: the contract's name
  for:
  - what
- id: rec
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  line: 2626
  has: require(presaleSigner == recoverSigner(msg.sender, signature), "invalid signature");
  says: presaleMint compares the stored presale signer with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: recfn
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  lines:
  - 2614
  - 2621
  has: function recoverSigner(address sender, bytes memory signature)
  says: the recovery is a plain ECDSA recover of the signature
  for:
  - what
- id: presale
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  line: 2625
  has: require(mode == Mode.PRESALE, "not in presale mode");
  says: presaleMint needs presale mode
  for:
  - what
- id: setp
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  lines:
  - 2764
  - 2767
  has: function setPresaleSigner(address presaleSigner_) external onlyOwner
  says: the owner can replace the presale signer
  for:
  - action
  - justification
- id: setg
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  lines:
  - 2769
  - 2772
  has: function setGuaranteedSigner(address guaranteedSigner_) external onlyOwner
  says: the owner can replace the guaranteed signer
  for:
  - notes
- id: setmode
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  lines:
  - 2799
  - 2801
  has: function setMode(Mode mode_) external onlyOwner
  says: the owner can set the mode
  for:
  - what
- id: setpaused
  source: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  file: Komotopia.sol
  lines:
  - 2774
  - 2776
  has: function setPaused(bool paused_) external onlyOwner
  says: the owner can set paused
  for:
  - notes
- id: owner
  call: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  fn: owner()(address)
  args: []
  is: '0xc489FbcB2553063e04691cd3598a040CAa9F0AC2'
  says: the owner
  for:
  - action
  - justification
  - what
- id: mode
  call: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  fn: mode()(uint8)
  args: []
  is: '0'
  says: mode is 0, the first value of the mode list
  for:
  - what
- id: notpaused
  call: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  fn: paused()(bool)
  args: []
  is: false
  says: not paused
  for:
  - notes
- id: psig
  storage: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  slot: '0xf'
  is: '0x00000000000000000000000015f09559df63ea34e297fac19e57b58e1d976a7b'
  says: a presale signer is stored
  for:
  - evidence-1
  - what
- id: gsig
  storage: '0x624b258b08ecf04673ed247a97e9e8346987b419'
  slot: '0x11'
  is: '0x000000000000000000000000d88642a9b13bccef8a4d8ed953e5ea9b74a78d06'
  says: a guaranteed signer is stored
  for:
  - notes
- id: signerp
  code: '0x15f09559df63ea34e297fac19e57b58e1d976a7b'
  is: empty
  says: the presale signer account has no code
  for:
  - notes
- id: signerg
  code: '0xd88642a9b13bccef8a4d8ed953e5ea9b74a78d06'
  is: empty
  says: the guaranteed signer account has no code
  for:
  - notes
- id: noncep
  nonce: '0x15f09559df63ea34e297fac19e57b58e1d976a7b'
  is: 0
  says: the presale signer has sent no transaction
  for:
  - notes
- id: nonceg
  nonce: '0xd88642a9b13bccef8a4d8ed953e5ea9b74a78d06'
  is: 0
  says: the guaranteed signer has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x624b258b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the presale mint compares a stored signer with the recovered address, dormant
    (mode reads 0, the owner can change it); reader corrections after a reviewer rejection (unproven): the mode
    name and the guaranteed-mint comparison no check read were cut; refuter agreed on the earlier draft.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires presaleSigner == ECDSA-recovered address (Komotopia.sol:2626), owner can replace it (setPresaleSigner:2764); path dormant (mode 0 = INIT, PRESALE needed, owner sets mode)."
  claims: "8356a145435bdfd7931ca7c45580bf8106c0935ddde13e5e07332ccca8fb2bbb"
related: []
---

## What happens

The contract named Komotopia lets an address mint in presale mode when a stored signer's ECDSA signature over that address recovers to the stored signer. A signer that moves to real code stops counting. Mode reads 0, not presale mode; the owner can change it.

## Evidence

- [presaleMint](https://etherscan.io/address/0x624b258b08ecf04673ed247a97e9e8346987b419#code) requires the stored presale signer to equal the address recovered from the signature.

## Reviewer notes

### Mechanism

rec and recfn: presaleMint compares the stored presale signer with the address recovered from the signature (plain ECDSA recover). setp: the owner replaces the presale signer. psig: the presale signer is stored; signerp and noncep show its account has no code and no sent transactions. notpaused, mode, presale: not paused, mode reads 0 and presale mode is required, which the owner sets with setmode. setg, gsig, signerg, nonceg: the owner also replaces a second stored signer (guaranteed signer), whose use is not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the recovery (recfn) is ECDSA recover only, with nothing else asked of the signer.
- Ruled out: a closed path: mode and paused are owner settings (setmode, setpaused), so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
