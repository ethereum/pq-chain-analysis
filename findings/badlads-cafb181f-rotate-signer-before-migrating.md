---
id: badlads-cafb181f-rotate-signer-before-migrating
format: 2
title: Badlads whitelist signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and the owner can replace it with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  name: Badlads
  code: verified
  code_url: https://etherscan.io/address/0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3774b2c4144514190a7b4a1267697d287b9649d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the whitelist signer with setSigner before its account takes real code or the presale reopens.
evidence_level: source
checks:
- id: rec1
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  line: 93
  has: if( hash.toEthSignedMessageHash().recover(signature) != signer) revert NotWhitelisted();
  says: presaleMint recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  line: 118
  has: if( hash.toEthSignedMessageHash().recover(signature) != signer) revert NotWhitelisted();
  says: redeemOne recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  line: 117
  has: if(!presaleStarted) revert SaleNotActive();
  says: redeemOne runs only while presaleStarted is true
  for:
  - what
- id: setsigner
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  lines:
  - 146
  - 149
  has: function setSigner(address _newAddress) external onlyOwner {
  says: the owner can store a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpresale
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  lines:
  - 157
  - 159
  has: function setPresaleStatus(bool status) external onlyOwner{
  says: the owner can switch the presale and redeem back on
  for:
  - action
  - what
- id: max
  source: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  file: contracts/Badlads.sol
  line: 130
  has: require(newSupply <= maxSupply,"Can't Increase Supply");
  says: the maximum supply can only be lowered
  for:
  - what
- id: slot12
  storage: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  slot: '0xc'
  is: '0x000000000000000000010001034ff4c93efd09cc00f93ba35d79539d49924134'
  says: the stored signer is 0x034ff4c9...; publicSaleStarted and revealed are set, presaleStarted is not
  for:
  - what
- id: presale
  call: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  fn: presaleStarted()(bool)
  is: false
  says: the presale and redeem are off at the block
  for:
  - what
- id: supply
  call: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  fn: totalSupply()(uint256)
  is: 6000
  says: 6,000 tokens are minted
  for:
  - what
- id: maxs
  call: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  fn: maxSupply()(uint256)
  is: 6000
  says: the maximum supply is 6,000, so the supply is sold out
  for:
  - what
- id: owner
  call: '0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68'
  fn: owner()(address)
  is: '0xe3774b2c4144514190a7b4a1267697d287b9649d'
  says: the owner that can call setSigner and setPresaleStatus
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0xe3774b2c4144514190a7b4a1267697d287b9649d'
  is: 290
  says: the owner is an account that has sent 290 transactions
  for:
  - evidence-2
  - justification
- id: signer
  code: '0x034ff4c93efd09cc00f93ba35d79539d49924134'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signereoa
  nonce: '0x034ff4c93efd09cc00f93ba35d79539d49924134'
  is: 22
  says: the signer key has sent 22 transactions
  for:
  - what
- id: ownercode
  code: '0xe3774b2c4144514190a7b4a1267697d287b9649d'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cafb181f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Badlads: whitelist redeemOne checks an OpenZeppelin ECDSA signature against the stored signer,
    no ERC-1271; setSigner lets the owner (account without code, 290 transactions) replace it. Presale off and 6,000
    minted at the block; the owner can reopen it and redeemOne has no supply cap. Migration notice, PQ-17, INFORMATIONAL
    (from LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec1 and rec2 show both signed mints compare the OpenZeppelin ECDSA signer with slot 12; setSigner and setPresaleStatus are the owner's; presale and supply read both mints off at the block"
  claims: "cf396c1ee23d50306439c1fbacc6ed7262802393a21c6fce9b8b2666e7c6cc34"
related: []
---

## What happens

Badlads mints whitelist NFTs when one stored key signed for the buyer; the owner can replace that key. Both signed mints are off and the supply is sold out, but the owner can turn the redeem back on. If the key's account takes real code, its signatures stop matching.

## Evidence

- [presaleMint and redeemOne](https://etherscan.io/address/0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68#code) recover the signature with ECDSA and compare it with the stored signer.
- [setSigner](https://etherscan.io/address/0xcafb181fd97039ab09361a16ba0ed2a9a19c0b68#code) lets the owner, a live account, store a new signer.

## Reviewer notes

### Mechanism

presaleMint (Badlads.sol line 93) and redeemOne (line 118) hash max and msg.sender, recover the signer with OpenZeppelin ECDSA and revert NotWhitelisted unless it equals the stored signer (slot 12, still the constructor key 0x034ff4c9..., an account with no code). presaleMint also needs presaleStarted and room under maxSupply; redeemOne needs presaleStarted (line 117) and has no supply check. At the block presaleStarted is false, totalSupply equals maxSupply (6000) and setMaxSupply can only lower it (line 130), so presaleMint is closed while redeemOne reopens if the owner calls setPresaleStatus(true). The owner (an account with no code and 290 transactions) can replace the signer with setSigner (lines 146-149).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both mints call ECDSA recover only and compare with the stored address (lines 93, 118).
- Ruled out: path closed for good: presaleStarted is false, but setPresaleStatus (line 157) lets the live owner reopen redeemOne, which has no supply cap.
- Ruled out: a rated issue: no gas amount is fixed and no signature held by another party is checked later; the dossier lists no replays and no recoveries since block 14,976,122.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
