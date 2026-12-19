---
id: madmemberpasspiementseller-d1a08983-rotate-signer-before-migrating
format: 2
title: Mint signer key must rotate before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer key must be replaced before its account takes real code; an ADMIN role holder can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  name: MadMemberPassPiementSeller
  code: verified
  code_url: https://etherscan.io/address/0xd1a08983312e3090b389576f4080cf961aaba14d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 50
  has: function mint(address _to, uint256 _mintCost, bytes calldata _signature) external payable
  says: mint takes a signature and runs the signature modifier first
  for:
  - what
- id: modifier
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  lines:
  - 29
  - 42
  has: recover(_signature)
  says: the whole signature modifier recovers the signer and has no other signature path
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 40
  has: require(recoveredAddress == signer, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: minted
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 55
  has: madMemberPass.mint(_to, 1);
  says: a valid mint calls mint on the pass contract
  for:
  - notes
- id: setsigner
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 76
  has: function setSigner(address _value) external onlyRole(ADMIN) {
  says: setSigner replaces the signer and needs the ADMIN role
  for:
  - action
  - justification
  - what
- id: replace
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 77
  has: signer = _value;
  says: setSigner stores the new signer
  for:
  - action
  - what
- id: admin
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 13
  has: bytes32 public constant ADMIN = "ADMIN";
  says: the ADMIN role id
  for:
  - what
- id: hasrole
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e000000000000000000000000000000000000000000000000000000'
  - '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  is: true
  says: the owner address holds the ADMIN role at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: owner()(address)
  is: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  says: owner reads this address
  for:
  - notes
- id: ownercode
  code: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  is: empty
  says: the owner address has no code
  for:
  - notes
- id: signercode
  code: '0xfbd8c6490dfe7096047abc32a5b8a536c2e3c8e6'
  is: empty
  says: the stored signer address has no code
  for:
  - what
- id: signernonce
  nonce: '0xfbd8c6490dfe7096047abc32a5b8a536c2e3c8e6'
  is: 0
  says: the stored signer address's nonce reads 0
  for:
  - what
- id: signerslot
  storage: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  slot: 4
  is: '0x000000000000000000000000fbd8c6490dfe7096047abc32a5b8a536c2e3c8e6'
  says: slot 4 reads this address
  for:
  - action
  - what
- id: nonce
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: nonce()(uint256)
  is: 33
  says: the contract's own nonce() counter reads 33
  for:
  - notes
- id: term
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: getCurrentTerm()(uint256)
  is: 20775
  says: the current term reads 20775 at the block
  for:
  - notes
- id: mintedterm
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: minted(uint256)(bool)
  args:
  - 20775
  is: false
  says: no mint is recorded for term 20775
  for:
  - notes
- id: mincost
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: minSellCost()(uint256)
  is: 30000000000000000
  says: minSellCost reads 30000000000000000
  for:
  - what
- id: pass
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  fn: madMemberPass()(address)
  is: '0x3F2B98BdE2DF37aB83c79696A3d3d691355c4fF8'
  says: the pass contract address is set
  for:
  - notes
- id: already
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 54
  has: require(!minted[getCurrentTerm()], "Already Minted");
  says: a mint needs no earlier mint in the same term
  for:
  - what
- id: value
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 45
  has: require(msg.value >= _mintCost, "Not Enough Eth");
  says: a mint needs msg.value of at least the stated cost
  for:
  - what
- id: cost
  source: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  file: contracts/MadMemberPassPiementSeller.sol
  line: 46
  has: require(_mintCost >= minSellCost, "Under Min Sell Cost");
  says: a mint needs a cost of at least minSellCost
  for:
  - what
- id: plain
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  data: '0x94d008ef00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041dd5c34b20a4b9617ef8acb0cdf3635db298ac16e1c809fa96f1e277c8df11602433999f951777124d3689bc8780bc1609eae96157c659a3b9fe5c58468d0824f1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid Signature
  says: a mint call with a throwaway key's signature reverts with Invalid Signature
  for:
  - what
- id: slot4
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  data: '0x94d008ef00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041dd5c34b20a4b9617ef8acb0cdf3635db298ac16e1c809fa96f1e277c8df11602433999f951777124d3689bc8780bc1609eae96157c659a3b9fe5c58468d0824f1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd1a08983312e3090b389576f4080cf961aaba14d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Under Min Sell Cost
  says: with slot 4 set to the throwaway key, the same call passes the signature test and stops at the cost guard
  for:
  - what
- id: no1271
  call: '0xd1a08983312e3090b389576f4080cf961aaba14d'
  data: '0x94d008ef00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414dd48b7707d10ea5afc2b9ae468ac585e0af8efacde4c312bf7f1331a20197a42f823ede66d614bb921a72fcf9af44afc8a51226b1207e01ac5a4c05f658cf801c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd1a08983312e3090b389576f4080cf961aaba14d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid Signature
  says: with slot 4 set to an address that holds code answering the ERC-1271 magic value, a signature by another
    key is still refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd1a08983, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer key must be replaced before its account takes real code;
    an ADMIN role holder can replace it.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: modifier lines 29-42 and cmp line 40 (recover == signer), value/cost/already guards, setSigner onlyRole(ADMIN), slot 4, signer no code and nonce 0."
  claims: "ec2730c18189dffd16d73faff88be9fc3d89832e4dd1996cdefbf42b1661f355"
related: []
---

## What happens

A mint needs a signature recovering to the stored signer, msg.value of at least the cost, a cost of at least minSellCost and no earlier mint in the term. The signer address has no code and its account nonce reads 0. An ADMIN role holder can replace the signer with setSigner.

## Evidence

- [The mint signature modifier](https://etherscan.io/address/0xd1a08983312e3090b389576f4080cf961aaba14d#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

Checks modifier and cmp: the signature modifier recovers an address and requires it to equal the stored signer. slot4 shows storage slot 4 is the signer. setsigner and replace show the setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no1271 shows a signer slot address holding code does not make another key's signature valid; modifier covers the whole modifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
