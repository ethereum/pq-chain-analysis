---
id: dolls-04e42d93-fixed-signer
format: 2
title: KLLD Dolls fixed ticket signer stops counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the signed mint or rebuild and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  name: Dolls
  code: verified
  code_url: https://etherscan.io/address/0x04e42d93cff5deeb6a6485333af241bce566d317#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65612677fb94aef4d1084aebfc969c14d2034cdf'
value:
  usd: 965
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the ticket signer key free of real code while signed mints are wanted; a new key needs a new contract.
evidence_level: source
checks:
- id: const
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  line: 39
  has: address constant ticket_signer = 0xD68a149D5646277cB271E283537b8A9C60D8A32f;
  says: the ticket signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pm-rec
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  lines:
  - 120
  - 121
  has: require (ticket_signer == signer, "wrong signer");
  says: presaleMint requires the recovered signer to be the constant
  for:
  - evidence-1
  - justification
  - what
- id: dc-rec
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  lines:
  - 181
  - 183
  has: require (ticket_signer == signer, "wrong signer");
  says: deconstruct requires the constant signer
  for:
  - evidence-1
  - what
- id: rc-rec
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  lines:
  - 211
  - 213
  has: require (ticket_signer == signer, "wrong signer");
  says: reconstruct requires the constant signer
  for:
  - evidence-1
  - what
- id: mint
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  lines:
  - 132
  - 134
  has: require(!presale, 'presale phase');
  says: public mint needs no signature once the presale is over
  for:
  - what
- id: drain
  source: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  file: contracts/Dolls.sol
  lines:
  - 170
  - 171
  has: payable(owner()).transfer(address(this).balance);
  says: drain sends the balance to the owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner
  call: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  fn: owner()(address)
  is: '0x65612677fb94aef4d1084aebfc969c14d2034cdf'
  says: the owner
  for:
  - justification
  - whose
- id: owner-eoa
  nonce: '0x65612677fb94aef4d1084aebfc969c14d2034cdf'
  min: 16
  says: the owner is a key that has sent transactions
  for:
  - justification
- id: signer-eoa
  code: '0xd68a149d5646277cb271e283537b8a9c60d8a32f'
  is: empty
  says: the ticket signer has no code today
  for:
  - action
  - justification
- id: presale
  call: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  fn: presale()(bool)
  is: 'false'
  says: the presale is over
  for:
  - evidence-2
- id: phase
  call: '0x04e42d93cff5deeb6a6485333af241bce566d317'
  fn: phase()(uint8)
  is: '1'
  says: the phase is reveal
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04e42d93cff5deeb6a6485333af241bce566d317'
  is: '534800000000000000'
  says: the contract holds about 0.53 ETH
  for:
  - evidence-2
  - whose
- id: "who-sends"
  source: "0x04e42d93cff5deeb6a6485333af241bce566d317"
  file: "contracts/Dolls.sol"
  line: 127
  has: "require (msg.sender == wallet, \"wrong user\");"
  says: "presaleMint acts for its sender: holders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-04e42d93, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KLLD Dolls: presale tickets need a signature of a constant signer (no setter, no ERC-1271); public
    mint, free tickets after the presale and the owner''s drain need no signature. If the signer''s account takes
    real code only the signed tickets stop. Re-rated MEDIUM to INFORMATIONAL, PQ-17, liveness. Refuter agreed with
    no objection.'
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant ticket_signer in source (address in check, codeless); mints and deconstruct/reconstruct only, no funds behind the signature; 0.53 ETH is the owner's by drain; INFORMATIONAL holds"
  claims: "8eeb02457e6a96e39fba46772f09403c90cfca84fafa31599551f7efcfde3697"
related: []
---

## What happens

KLLD Dolls accepts signed presale and free mint tickets, and signed orders to take a doll apart or rebuild it, only from one ECDSA key fixed in the code. If its account takes real code, these stop for good and holders can't make it vouch; the public mint keeps working.

## Evidence

- [Dolls](https://etherscan.io/address/0x04e42d93cff5deeb6a6485333af241bce566d317#code) fixes ticket_signer as a constant and requires ecrecover to return it in presaleMint, deconstruct and reconstruct.
- At the block [Dolls](https://etherscan.io/address/0x04e42d93cff5deeb6a6485333af241bce566d317#code) is past presale, in the reveal phase, and holds about 0.53 ETH that drain sends to the owner.

## Reviewer notes

### Mechanism

ticket_signer is a constant (line 39). presaleMint (117-130), deconstruct (174-202) and reconstruct (204-234) each recover a signature with ecrecover and require it to equal ticket_signer; there is no setter, no ERC-1271 path and no proxy. presaleMint with free=true still works after stopPresale. deconstruct and reconstruct need phase DECONSTRUCT, which the owner can set with deconstructionPhase; at the block the phase is REVEAL (1) and traits_contract is unset, so those paths are dormant but an owner who is still active could open them. mint (132-135) needs no signature and is open since presale is false. drain (170-172) sends the whole balance to the owner, an EOA, by transfer. Amended text: holders need the key's signature and lose the signed mint or rebuild when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: drain pays the owner, who is not the ticket signer, and needs no signature.
- Ruled out: an ERC-1271 or rotation path: none in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
