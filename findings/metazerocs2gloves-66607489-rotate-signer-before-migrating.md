---
id: metazerocs2gloves-66607489-rotate-signer-before-migrating
format: 2
title: Mint signer keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA against stored minters; the owner can replace a minter with updateMinter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  name: MetaZeroCS2Gloves
  code: verified
  code_url: https://etherscan.io/address/0x666074893a6c9c387556a7350f6bff3dfab4093f#code
  copies: 11
  family: b8f75a89e801323fbca23a8aba92faad
  admin: '0x95aacb6a64b578fd887471353adbdc68eb2a11fc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any minter with updateMinter before moving that minter's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 14
  has: contract MetaZeroCS2Gloves
  says: the contract's declared name
  for:
  - name
- id: verify
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  lines:
  - 310
  - 326
  has: isMinter[messageHash.toEthSignedMessageHash().recover(signature)]
  says: 'verify is the whole check: it recovers the signature with ECDSA and returns the isMinter flag of the recovered
    address'
  for:
  - evidence-1
  - justification
  - what
- id: usermint
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  lines:
  - 70
  - 91
  has: verify(minter, tokenIds, userNonce, chainId, _signature)
  says: userMint requires verify and then mints; its other guard is the nonce of the minter argument
  for:
  - evidence-2
  - what
- id: update
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  lines:
  - 234
  - 235
  has: function updateMinter(address _minter, bool _isMinter) external onlyOwner
  says: updateMinter sets isMinter and is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: mapdecl
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 23
  has: mapping(address => bool) isMinter;
  says: the mapping is declared here; compiling this source places isMinter at storage slot 15
  for:
  - notes
- id: ctoraddrs
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  lines:
  - 57
  - 58
  has: isMinter[0xFa24040b11a6Ab9bBF5d7e04EE8A0B78f0167240] = true;
  says: the constructor marks two fixed addresses as minters
  for:
  - what
- id: ctordeployer
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 59
  has: isMinter[msg.sender] = true;
  says: the constructor also marks its own deployer (msg.sender) as a minter
  for:
  - what
- id: ownerctor
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: '@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol'
  line: 25
  has: _transferOwnership(_owner);
  says: OAppCore's constructor sets the owner to its _owner argument
  for:
  - notes
- id: glovesowner
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 53
  has: OApp(0x1a44076050125825900e736c501f859c50fE728c, msg.sender)
  says: Gloves passes its own msg.sender as the _owner argument, the same msg.sender marked a minter at ctordeployer
  for:
  - notes
- id: owner
  call: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  fn: owner()(address)
  is: '0x95AACB6A64b578fd887471353AdBDC68EB2A11fC'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x95aacb6a64b578fd887471353adbdc68eb2a11fc'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: ownernonce
  nonce: '0x95aacb6a64b578fd887471353adbdc68eb2a11fc'
  is: 148
  says: the owner account has sent 148 transactions
  for:
  - notes
- id: ownerminter
  storage: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  slot: '0x1e3c68abdab062b08b065a7adf269b8de23b5c074b2fcce98701bdb982c13a1d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the isMinter entry (slot computed as keccak256(abi.encode(owner, uint256(15))), see mapdecl) for the owner's
    own address reads true
  for:
  - what
- id: m1
  storage: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  slot: '0x3b045c12e034feb33b96e6f0787ef13a8519ec418841ecbb5e35698feb468c83'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the isMinter entry (slot computed as keccak256(abi.encode(address, uint256(15))), see mapdecl) for the first
    minter reads true
  for:
  - what
- id: m2
  storage: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  slot: '0x2e45080344cece315601c48371932513812c7067af715d3a241c2e16cf196543'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the isMinter entry (slot computed as keccak256(abi.encode(address, uint256(15))), see mapdecl) for the second
    minter reads true
  for:
  - what
- id: m1code
  code: '0xfa24040b11a6ab9bbf5d7e04ee8a0b78f0167240'
  is: empty
  says: the first minter holds no code
  for:
  - what
- id: m2code
  code: '0x28f059d9a57ce841fafeb38e8e90a5a0f955bd85'
  is: empty
  says: the second minter holds no code
  for:
  - what
- id: mintfn
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 66
  has: function mint(address _to, uint256 _tokenId) external onlyMinter
  says: mint is a direct call guarded by onlyMinter
  for:
  - notes
- id: modifier
  source: '0x666074893a6c9c387556a7350f6bff3dfab4093f'
  file: contracts/MetaZero/ONFT/Gloves.sol
  line: 30
  has: require(isMinter[msg.sender], "Unauthorized");
  says: onlyMinter requires the caller to be marked in isMinter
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
- who: r-0x66607489, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: storage-slot checks do not show the slot is isMinter of those two addresses; use constructor
    source lines 57-59 as a check; what-3: the constructor also marks msg.sender a minter (line 59), a third minter
    the card does not state or read; what-2: owner 0x95AA...: whether it is a minter / reach of the owner key goes
    to Questions (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: userMint recovers ECDSA signatures against a stored isMinter mapping
    that the owner can update with updateMinter; the refuter objected only to wording (the mapping reads and a third
    minter), which the author fixed; the deployer-minter and the owner''s reach are under Questions.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userMint (Gloves.sol:70-91) requires verify, whose whole body (310-326) is ECDSA recover into isMinter; updateMinter is onlyOwner (234); minters and owner read true, no code."
  claims: "07a4babeeda4670640ab0cad9e828df097490a32f8c8984e1a459df291faf2b1"
related: []
---

## What happens

userMint recovers a signature with ECDSA and mints when the recovered address reads true in isMinter. The constructor marks two addresses and its deployer as minters; the owner replaces any with updateMinter. The two fixed minters and the current owner all read true in isMinter, and hold no code.

## Evidence

- [verify](https://etherscan.io/address/0x666074893a6c9c387556a7350f6bff3dfab4093f#code) recovers the signature with ECDSA and looks the address up in isMinter.
- [userMint](https://etherscan.io/address/0x666074893a6c9c387556a7350f6bff3dfab4093f#code) mints the token ids when verify passes.

## Reviewer notes

### Mechanism

verify (check verify) recovers with ECDSA and looks the address up in isMinter (mapping declared at mapdecl, storage slot 15 per the verified source's own compiled layout: the 16th state variable in linearized order, so an address's entry is at keccak256(abi.encode(address, uint256(15)))). userMint (check usermint) requires it. The constructor marks two fixed addresses (check ctoraddrs) and msg.sender (check ctordeployer) as minters; OAppCore's base constructor sets the owner to that same _owner argument (check ownerctor), which Gloves passes as msg.sender (check glovesowner), so the account the constructor made owner is the same account the constructor marked a minter. updateMinter (check update) is guarded by onlyOwner; the current owner (check owner) holds no code (check ownercode) and has sent 148 transactions (check ownernonce). Reading isMinter at the owner's own address (check ownerminter) shows true.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 branch: the whole verify function (check verify) holds only the recover lookup.
- Ruled out: a direct twin: a marked minter can also call mint (check mintfn, modifier check modifier).

### Questions

- Is the current owner (0x95aacb6a64b578fd887471353adbdc68eb2a11fc, check owner) the same account the constructor marked a minter (check ctordeployer), or has ownership moved since deployment (no creation transaction or log was read to settle this)? isMinter of the owner's own address reads true (check ownerminter) either way, which means the owner already holds a minter role on top of its updateMinter power, letting it call mint directly as well as reassign minters; how far that reach goes is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
