---
id: bigbugs-63c0bcc3-rotate-signer-before-migrating
format: 2
title: BigBugs presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer or deployer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  name: BigBugs
  code: verified
  code_url: https://etherscan.io/address/0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38498cacf4963140ecccc6b4309d832ba0e0088e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner with a new key before the account that holds the presale signer moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  line: 172
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - what
- id: recover
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  line: 1571
  has: return hash.recover(signature);
  says: presale signatures are recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  line: 1523
  has: require((recover == signer || recover == deployer)
  says: the recovered address must be the stored signer or the deployer
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  line: 1497
  has: address public signer;
  says: the signer is one stored address
  for:
  - what
- id: deployer-set
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  line: 1506
  has: deployer = msg.sender;
  says: the deployer is set in the constructor
  for:
  - what
- id: setsigner
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  lines:
  - 1574
  - 1576
  has: function setSigner(address _signer) public onlyOwner()
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  lines:
  - 1594
  - 1596
  has: function togglePreSale() public onlyOwner()
  says: the owner switches the presale on and off
  for:
  - what
- id: withdraw
  source: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  file: BigBugs.sol
  lines:
  - 1606
  - 1610
  has: function withdraw() public payable onlyOwner()
  says: the owner withdraws the contract's ETH, the mint proceeds
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  fn: owner()(address)
  is: '0x38498CacF4963140ECCCc6b4309d832BA0E0088E'
  says: the owner is 0x3849…88e
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x38498cacf4963140ecccc6b4309d832ba0e0088e'
  is: empty
  says: the owner account has no code, so it can call owner-only functions
  for:
  - action
  - justification
  - what
- id: presale-off
  call: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  fn: preSale()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - what
- id: signer-now
  call: '0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8'
  fn: signer()(address)
  is: '0x6f2C3A309eF2B234cdff0d238Dafd18863ac98e5'
  says: the stored signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x6f2c3a309ef2b234cdff0d238dafd18863ac98e5'
  is: empty
  says: the stored signer has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-63c0bcc3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BigBugs presale signer must be replaced before its account takes real code. BigBugs presale mints
    need a signature from the stored signer key or the deployer, recovered with ECDSA. An account that takes real
    code stops counting; an EIP-7702 delegation keeps working. Presale is off at the block; the owner can turn it
    on. Call setSigner with a new key before the account that holds the presale signer moves to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

BigBugs presale mints need a signature from the stored signer key or the deployer, recovered with ECDSA. An account that takes real code stops counting; an EIP-7702 delegation keeps working. Presale is off at the block; the owner can turn it on.

## Evidence

- [presaleMint](https://etherscan.io/address/0x63c0bcc3a59d099ea1da652eb8fd0999c94de8c8#code) recovers the signature with ECDSA and accepts the stored signer or the deployer.
- The [stored signer](https://etherscan.io/address/0x6f2c3a309ef2b234cdff0d238dafd18863ac98e5) is an account without real code; the owner replaces it with setSigner.

## Reviewer notes

### Mechanism

presaleMint (BigBugs.sol 1520-1523) requires preSale, recovers the signer of keccak(msg.sender) through the OpenZeppelin ECDSA library (ecrecover, line 172) and accepts it when it equals the stored signer or the deployer. The signature is checked in the same call that mints, so it is not a held voucher. setSigner and configure (onlyOwner) replace the signer. The deployer is set once in the constructor and has no setter; it is also the owner today. If the signer account takes real code, ecrecover returns nothing for it and the signer path stops; the owner installs a new key. If the deployer takes real code its path stops the same way, and the signer path remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: presaleMint only compares the recovered address (lines 1520-1523); none exists.
- Ruled out: Closed for good: preSale is false at the block, but togglePreSale and configure are onlyOwner and the owner is an account without code, so the path can reopen.
- Ruled out: Direct path: mint() (lines 1513-1517) needs no signature but only works while preSale is false and paused is false; paused is true at the block. It is a public sale, not the presale whitelist.
- Ruled out: Breaks by itself: nothing here fails with nobody migrating; the 2026 calls in the last 90 days were two safeTransferFrom (selector 0x42842e0e), no recovery.
- Ruled out: Held voucher: the signature is checked in the call that mints, so PQ-15 does not apply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
