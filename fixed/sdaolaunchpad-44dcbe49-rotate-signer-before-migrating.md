---
id: sdaolaunchpad-44dcbe49-rotate-signer-before-migrating
format: 2
title: SDAOLaunchpad whitelist key must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist signatures stop counting once the signer takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  name: SDAOLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x44dcbe49977da78fa994954e2b4c1c0a021af7bb#code
  copies: 2
  family: 62fa717163d9f08f8a7ec7cf475f8f89
  upgradeable: 'no'
  admin: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 17
  - 22
  has: .recover(_signature) == _signer;
  says: a deposit signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 140
  has: if (signer == address(0)) {
  says: the library treats an empty recovery as an invalid signature, and recover reverts on it
  for:
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/SDAOLaunchpad.sol
  line: 321
  has: require(isValidSignature(_salt, block.chainid, _pid, _to, _signature), "ERR_WHITELIST");
  says: every deposit requires the whitelist signature to be valid
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 229
  - 232
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - justification
- id: newpool
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 105
  - 118
  has: require(_endOfDeposits > block.timestamp, "ERR_END_DEPOSITS");
  says: the owner creates a pool whose deposits end in the future
  for:
  - what
- id: signer
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: getSigner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the stored signer is the 0xcd23 account
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: owner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: empty
  says: that account has no code at the block
  for:
  - what
- id: live
  nonce: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  min: 4568
  says: that account has sent 4,568 transactions, so it is in use
  for:
  - what
- id: npools
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: nrOfPools()(uint256)
  is: 7
  says: the launchpad has seven pools
  for:
  - what
- id: reserved
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: reservedLaunchTokens()(uint256)
  is: 4241974408346844396030053
  says: buyers hold claims on launch tokens reserved in the contract
  for:
  - notes
- id: held
  call: '0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  is: 4241975094380177729363689
  says: the contract holds the SKYA launch token, about the amount reserved
  for:
  - notes
- id: reservedline
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/SDAOLaunchpad.sol
  line: 323
  has: reservedLaunchTokens += boughtTokens;
  says: each deposit adds the buyer's tokens to the reserved amount
  for:
  - notes
- id: claimfree
  source: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  file: contracts/SDAOLaunchpad.sol
  line: 381
  has: function claim(uint256 _pid, address _to) public {
  says: claim takes no signature
  for:
  - notes
- id: tx
  tx: '0x4823a0d3f95726e144161c4292eef06d8af3f760d233318350cd7f8e7af17b69'
  to: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  ok: true
  says: a May 2024 transaction called the launchpad and succeeded
  for:
  - notes
- id: pool0
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 0
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 635820584710
  - 0
  - 1318450677
  - 1715688000
  - 1715860800
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - true
  - 315109711887
  - 2000
  - 10759112542808328774308045
  says: pool 0 stopped taking deposits on 1715860800, in May 2024
  for:
  - what
- id: pool1
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 106907058136
  - 0
  - 856992940
  - 1715688000
  - 1715860800
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - false
  - 171398588056
  - 2000
  - 6331249919202018264342695
  says: pool 1 stopped taking deposits on 1715860800, in May 2024
  for:
  - what
- id: pool2
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 47239290075
  - 0
  - 395535203
  - 1715688000
  - 1715860800
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - false
  - 77524899828
  - 2000
  - 2916179668218978011780792
  says: pool 2 stopped taking deposits on 1715860800, in May 2024
  for:
  - what
- id: pool3
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 3
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 42141812803
  - 0
  - 263690135
  - 1715688000
  - 1715860800
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - false
  - 69350505629
  - 2000
  - 2421343594918248628257827
  says: pool 3 stopped taking deposits on 1715860800, in May 2024
  for:
  - what
- id: pool4
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 4
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 34064647871
  - 0
  - 131845068
  - 1715688000
  - 1715860800
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - false
  - 57616294600
  - 2000
  - 1931650591262966283385728
  says: pool 4 stopped taking deposits on 1715860800, in May 2024
  for:
  - what
- id: pool5
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 5
  is:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 219927041958
  - 0
  - 4000000000
  - 1715947200
  - 1716033600
  - 15000
  - - 1716300000
    - 1716300000
    - 1729519200
    - false
  - false
  - 219927044587
  - 2000
  - 13786528255909282308561224
  says: pool 5 stopped taking deposits on 1716033600, in May 2024
  for:
  - what
- id: pool6
  call: '0x44dcbe49977da78fa994954e2b4c1c0a021af7bb'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,(uint256,uint256,uint256,bool),bool,uint256,uint256,uint256)
  args:
  - 6
  is:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - 3678627
  - 0
  - 3678627
  - 1716543000
  - 1716543900
  - 1
  - - 1716543960
    - 1716543960
    - 1716544020
    - false
  - false
  - 3678627
  - 9999
  - 3678627000000000000000000
  says: pool 6 stopped taking deposits on 1716543900, in May 2024
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-44dcbe49, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SDAOLaunchpad whitelist key must be replaced before moving to real code. SDAOLaunchpad takes sale
    deposits only with a whitelist signature from one stored key, now the owner''s account. All seven pools closed
    deposits in May 2024; the owner can open a new one. If that account takes real code, its signatures stop counting;
    an EIP-7702 delegation keeps working. Call setSigner with a new key before moving the signer''s account to real
    code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

SDAOLaunchpad takes sale deposits only with a whitelist signature from one stored key, now the owner's account. All seven pools closed deposits in May 2024; the owner can open a new one. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x44dcbe49977da78fa994954e2b4c1c0a021af7bb#code) recovers the signer with ECDSA and compares it with the stored key.
- [depositFor](https://etherscan.io/address/0x44dcbe49977da78fa994954e2b4c1c0a021af7bb#code) requires that signature to be valid before it takes a deposit.

## Reviewer notes

### Mechanism

deposit and depositFor (SDAOLaunchpad.sol 280-337) require isValidSignature (WhitelistedPoolVerifier.sol 17-22), which recovers the signer of the hash of salt, contract, chain, pool and wallet with OpenZeppelin ECDSA and compares it with _signer. The constructor sets _signer to the deployer; setSigner (229-232, onlyOwner) replaces it. At the block signer and owner are both 0xcd23..8db, an account without code that is in use. Under EIP-8151 recovery of an account with real code returns nothing and recover reverts, so no signature of that key passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: isValidSignature has only the ECDSA comparison (lines 17-22).
- Ruled out: a deposit without a signature: deposit calls depositFor, which requires it (line 321); claim and refund use msg.sender and need no signature.
- Ruled out: a fixed gas amount: the recovery is the library's, with no gas figure in the code, so no gas finding.
- Ruled out: path closed for good: all pools ended deposits in May 2024, but the owner can call createPool, so the path can reopen.
- Ruled out: the second address running the same code: not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
