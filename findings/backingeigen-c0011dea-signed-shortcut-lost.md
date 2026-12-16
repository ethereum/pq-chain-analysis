---
id: backingeigen-c0011dea-signed-shortcut-lost
format: 2
title: Permit and signed delegation stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses the signed calls; its direct approve and delegate calls are
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  name: BackingEigen
  code: verified
  code_url: https://etherscan.io/address/0x34534d8cabc161f5962d29ef89d84f84a3c2851f#code
  proxy_of: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x525f52a6e8be347ec8982cbaa8d8fb7fa2c1b0e3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: proxy-slot
  storage: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000034534d8cabc161f5962d29ef89d84f84a3c2851f'
  says: the EIP-1967 implementation slot of this address holds the implementation address
  for:
  - notes
- id: supply
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  fn: totalSupply()(uint256)
  is: 1589964334874660000000000000
  says: totalSupply() reads this value at this address
  for:
  - notes
- id: symbol
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  fn: symbol()(string)
  is: bEIGEN
  says: symbol() reads bEIGEN
  for:
  - notes
- id: nonce-key
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: nonces(throwaway key address) reads 0
  for:
  - notes
- id: permit-head
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit is declared here
  has: function permit(
  line: 56
  for:
  - evidence-1
  - what
- id: permit-whole
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: the body of permit, lines 56 to 75, calls ECDSAUpgradeable.recover
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  lines:
  - 56
  - 75
  for:
  - evidence-1
  - what
- id: permit-expiry
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit compares the block timestamp with its deadline argument
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  line: 65
  for:
  - notes
- id: permit-nonce
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit builds its hash with the owner's nonce
  has: _useNonce(owner)
  line: 67
  for:
  - notes
- id: permit-match
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit requires the recovered address to equal the owner
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  line: 72
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit approves the spender for the owner
  has: _approve(owner, spender, value);
  line: 74
  for:
  - notes
- id: lib-ecrecover
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  says: the library's tryRecover calls ecrecover
  has: address signer = ecrecover(hash, v, r, s);
  line: 139
  for:
  - justification
  - what
- id: approve-head
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve is declared here
  has: function approve(
  line: 141
  for:
  - evidence-3
  - what
- id: approve-caller
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve takes the owner from the caller
  has: address owner = _msgSender();
  line: 142
  for:
  - evidence-3
- id: approve-act
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve approves the spender for that owner
  has: _approve(owner, spender, amount);
  line: 143
  for:
  - evidence-3
  - justification
  - what
- id: bysig-head
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig is declared here
  has: function delegateBySig(
  line: 173
  for:
  - evidence-2
  - what
- id: bysig-whole
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: the body of delegateBySig, lines 173 to 190, calls ECDSAUpgradeable.recover
  has: ECDSAUpgradeable.recover(
  lines:
  - 173
  - 190
  for:
  - evidence-2
  - what
- id: bysig-expiry
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig compares the block timestamp with its expiry argument
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  line: 181
  for:
  - notes
- id: bysig-nonce
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig compares the nonce argument with the signer's nonce
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  line: 188
  for:
  - notes
- id: bysig-act
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig delegates the recovered signer's votes
  has: _delegate(signer, delegatee);
  line: 189
  for:
  - evidence-2
  - justification
  - what
- id: delegate-head
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegate is declared here
  has: function delegate(
  line: 166
  for:
  - evidence-3
  - what
- id: delegate-act
  source: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegate delegates the caller's votes
  has: _delegate(_msgSender(), delegatee);
  line: 167
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x34534d8cabc161f5962d29ef89d84f84a3c2851f'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code does not contain the bytes 1626ba7e
  for:
  - what
- id: permit-runs
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd7481c5266e9e955d545ddf2cd04416bfa7a11bfcad64338a2ba50ddef708c226f948096c4e08189b7bfc67e1a041ed627b21255914ed78729e34a7a9cf38ba'
  is: 0x
  says: permit signed by the throwaway key for its own address runs without revert at the block
  for:
  - what
- id: permit-changed
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd7481c5266e9e955d545ddf2cd04416bfa7a11bfcad64338a2ba50ddef708c226f948096c4e08189b7bfc67e1a041ed627b21255914ed78729e34a7a9cf38ba'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with the value changed reverts with the invalid signature message
  for:
  - what
- id: stub-off
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd7481c5266e9e955d545ddf2cd04416bfa7a11bfcad64338a2ba50ddef708c226f948096c4e08189b7bfc67e1a041ed627b21255914ed78729e34a7a9cf38ba'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit for owner 0x...1234 with that key's signature reverts with the invalid signature message
  for:
  - notes
- id: stub-on
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd7481c5266e9e955d545ddf2cd04416bfa7a11bfcad64338a2ba50ddef708c226f948096c4e08189b7bfc67e1a041ed627b21255914ed78729e34a7a9cf38ba'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with code at owner 0x...1234 that returns the 1271 magic value reverts with the same message
  for:
  - notes
- id: bysig-runs
  call: '0xc0011dea420c9de34c8eaf00d9362a79dc491566'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b461e44220469080a72efa6b93784f2db646a6528d333f813e42783d069295ee75dbf6719e7aa5e79eb3f129c2051393bcad13fed8f053d4eee7aa9dc23accf2b'
  is: 0x
  says: delegateBySig signed by the throwaway key runs without revert at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc0011dea, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder that moves to real code loses the signed calls; its direct approve
    and delegate calls are declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:56-75, ecrecover at ECDSAUpgradeable.sol:139, owner match line 72) and delegateBySig (173-190) recover with ECDSA; approve (143) and delegate (167) are the direct twins."
  claims: "2f73b13faad95ed829112c1d79de76048430d2e6d765c658060a5fc7676eee54"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner; delegateBySig delegates the recovered signer's votes. A permit signed at the block runs; direct approve and delegate are declared. The code lacks the 1626ba7e selector.

## Evidence

- [permit](https://etherscan.io/address/0x34534d8cabc161f5962d29ef89d84f84a3c2851f#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x34534d8cabc161f5962d29ef89d84f84a3c2851f#code) delegates the recovered signer's votes.
- [approve](https://etherscan.io/address/0x34534d8cabc161f5962d29ef89d84f84a3c2851f#code) and delegate act for the caller.

## Reviewer notes

### Mechanism

permit-whole and lib-ecrecover show the recovery; permit-match the comparison with the owner; permit-act the approval. bysig-whole, bysig-act show the delegation. approve-act and delegate-act are the direct twins. permit-expiry, permit-nonce, bysig-expiry and bysig-nonce are the guards of the signed functions: the deadline and expiry are arguments of the caller, and nonce-key reads the throwaway key's nonce. permit-runs and bysig-runs show both signed calls run at the block. supply and symbol read the token at this address; proxy-slot ties it to the implementation whose source is cited.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 reads the selector absent, and stub-on equals stub-off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
