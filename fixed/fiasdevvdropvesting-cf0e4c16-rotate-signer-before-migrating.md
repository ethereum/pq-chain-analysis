---
id: fiasdevvdropvesting-cf0e4c16-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is recovered with ECDSA; setSigner replaces it before the account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  name: FiasDevvDropVesting
  code: verified
  code_url: https://etherscan.io/address/0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2#code
  copies: 2
  family: 56efc634116e2af563753bdaa5a01b53
  upgradeable: 'no'
  admin: '0x2537cc0de834d6bf54cdb48c4597cd160c7977c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1246
  has: contract FiasDevvDropVesting
  says: the contract declaration
  for:
  - name
- id: ecdsa
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  lines:
  - 1142
  - 1145
  has: return ECDSA.recover(digest, whitelist.signature);
  says: the whole verification function returns the ECDSA recovery of the digest and signature
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1364
  has: require(getSigner(_signer) == signer, "Invalid Signer");
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1298
  has: function setSigner(address _addr) public onlyOwner {
  says: setSigner is guarded by onlyOwner
  for:
  - action
  - justification
- id: guard
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  lines:
  - 877
  - 880
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
- id: signer
  call: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  fn: signer()(address)
  is: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  is: empty
  says: the stored signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: alloc
  call: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  fn: totalAirdropAllocationamount()(uint256)
  is: 0
  says: total airdrop allocation reads 0
  for:
  - what
- id: tokbal
  call: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  fn: getContractTokenBalance()(uint256)
  is: 0
  says: the contract's token balance reads 0
  for:
  - what
- id: getsigner
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1119
  has: function getSigner(Signer memory whitelist) public view returns (address) {
  says: getSigner header
  for:
  - what
- id: verify-call
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1120
  has: return _verify(whitelist);
  says: getSigner returns the result of _verify
  for:
  - what
- id: verify-hdr
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1142
  has: function _verify(Signer memory whitelist) internal view returns (address) {
  says: _verify header
  for:
  - what
- id: tge-line
  source: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  file: FiasDevvDropVesting.sol
  line: 1362
  has: require(block.timestamp >= TGEStartDate, "TGE has not started yet");
  says: the withdraw function requires the block time to reach the start date
  for:
  - what
- id: tge
  call: '0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2'
  fn: TGEStartDate()(uint256)
  is: 1718121428
  says: the start date reads 1718121428
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time at the pinned block reads 1794969479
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
- who: r-0xcf0e4c16, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is recovered with ECDSA; setSigner replaces it before
    the account takes real code.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: _verify returns ECDSA.recover (1142-1145), withdrawAirdropfunction compares it with stored signer (1364), setSigner(onlyOwner) sets signer; signer has no code, nonce 0."
  claims: "02a1a06e7a25f66a1b2e8584dbbe90857f2e142dfc3961ec50655601bfd394ea"
related: []
---

## What happens

A signed request's signer is recovered with ECDSA and compared with the stored signer. The stored signer has no code and has sent no transaction. The block time is after the start date the line-1362 check requires; allocation and token balance read 0.

## Evidence

- [The check](https://etherscan.io/address/0xcf0e4c16e22585469ac63e7b95bcf18102d3c7d2#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

ecdsa: the recovered address comes from the ECDSA library call; cmp: it is compared with the stored signer; setter and guard: setSigner carries the owner guard; signer, signer-code and signer-nonce: the stored signer's state; alloc and tokbal: the read values.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the verification function (ecdsa) returns the ECDSA recovery result with no other call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
