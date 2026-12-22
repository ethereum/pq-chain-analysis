---
id: sdaolaunchpad-ce0cc1bb-rotate-signer-before-migrating
format: 2
title: Launchpad refuses whitelist passes if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  name: SDAOLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0xce0cc1bbd23db9f661928c08249c650dfffbd07f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new signer with setSigner before the signer account moves to real code, if new pools will open.
evidence_level: source
checks:
- id: recover
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 17
  - 21
  has: .recover(_signature) == _signer;
  says: the whitelist signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/SDAOLaunchpad.sol
  line: 276
  has: require(isValidSignature(_salt, _pid, _to, _signature), "ERR_WHITELIST");
  says: depositFor accepts a deposit only with the signer's whitelist signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 179
  - 181
  has: function setSigner(address signer) external onlyOwner{ require(signer != address(0), "ERR_ZERO_ADDRESS");
    _setSigner(signer);
  says: the owner can replace the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: getSigner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: owner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the owner at the block is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - what
- id: nonce
  nonce: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: 4568
  says: the signer and owner account has sent 4,568 transactions, so it is a live key
  for:
  - notes
- id: npools
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: nrOfPools()(uint256)
  is: 23
  says: the contract has 23 pools
  for:
  - what
- id: create
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 87
  - 106
  has: require(pid <= MAX_POOLS_ALLOWED, "Pool size exceeded");
  says: the owner can add pools (onlyOwner) up to 51, which opens a new deposit window
  for:
  - action
  - what
- id: createowner
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/SDAOLaunchpad.sol
  line: 95
  has: external onlyOwner {
  says: createPool is owner-only
  for:
  - what
- id: claim
  source: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 293
  - 307
  has: uint256 claimable = claimableTokens(_pid, msg.sender);
  says: claim pays the caller's vested tokens with no signature
  for:
  - what
  - whose
- id: held
  call: '0x73fbd93bfda83b111ddc092aa3a4ca77fd30d380'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  is: 8800443842390016731747600
  says: the contract holds about 8.8 million SOPH
  for:
  - whose
- id: reserved
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: reservedLaunchTokens()(uint256)
  is: 8800443842390016731746848
  says: almost all of the SOPH held is reserved for buyers' claims
  for:
  - whose
- id: pool0
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 130087824853
  - 0
  - 1024247492
  - 1689681600
  - 1689897599
  says: pool 0's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool1
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 93429613484
  - 0
  - 665760870
  - 1689681600
  - 1689897599
  says: pool 1's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool2
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 44308684802
  - 0
  - 307274247
  - 1689681600
  - 1689897599
  says: pool 2's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool3
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 3
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 37579293737
  - 0
  - 204849498
  - 1689681600
  - 1689897599
  says: pool 3's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool4
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 4
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 40058114093
  - 0
  - 102424749
  - 1689681600
  - 1689897599
  says: pool 4's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool5
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 5
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 128011863658
  - 0
  - 2048494983
  - 1689681600
  - 1689897599
  says: pool 5's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool6
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 6
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 67318979245
  - 0
  - 1690008361
  - 1689681600
  - 1689897599
  says: pool 6's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool7
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 7
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 23966612354
  - 0
  - 1331521739
  - 1689681600
  - 1689897599
  says: pool 7's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool8
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 8
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 13647812168
  - 0
  - 1229096990
  - 1689681600
  - 1689897599
  says: pool 8's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool9
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 9
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 11781443400
  - 0
  - 1126672241
  - 1689681600
  - 1689897599
  says: pool 9's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool10
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 10
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 27843227405
  - 0
  - 1331521739
  - 1689681600
  - 1689897599
  says: pool 10's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool11
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 11
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 36941457228
  - 0
  - 973035117
  - 1689681600
  - 1689897599
  says: pool 11's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool12
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 12
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 19141298995
  - 0
  - 870610368
  - 1689681600
  - 1689897599
  says: pool 12's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool13
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 13
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 9218210571
  - 0
  - 768185619
  - 1689681600
  - 1689897599
  says: pool 13's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool14
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 14
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 6750190964
  - 0
  - 614548495
  - 1689681600
  - 1689897599
  says: pool 14's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool15
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 15
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 16371566657
  - 0
  - 512123746
  - 1689681600
  - 1689897599
  says: pool 15's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool16
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 16
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 11487693277
  - 0
  - 409698997
  - 1689681600
  - 1689897599
  says: pool 16's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool17
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 17
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 7388966387
  - 0
  - 409698997
  - 1689681600
  - 1689897599
  says: pool 17's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool18
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 18
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 17064835099
  - 0
  - 307274247
  - 1689681600
  - 1689897599
  says: pool 18's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool19
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 19
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 11958707068
  - 0
  - 204849498
  - 1689681600
  - 1689897599
  says: pool 19's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool20
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 20
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 12205227428
  - 0
  - 1024247492
  - 1689681600
  - 1689897599
  says: pool 20's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool21
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 21
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1782333348
  - 0
  - 307274247
  - 1689681600
  - 1689897599
  says: pool 21's deposit window (last field) ended in July 2023
  for:
  - what
- id: pool22
  call: '0xce0cc1bbd23db9f661928c08249c650dfffbd07f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 22
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 93077940694
  - 0
  - 1000000000
  - 1689940800
  - 1689983999
  says: pool 22's deposit window (last field) ended in July 2023
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce0cc1bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SDAO launchpad: depositFor requires a whitelist pass that its own isValidSignature (not ERC-1271)
    recovers with ECDSA and compares with the stored signer, today the owner''s codeless account; the owner can
    replace it with setSigner. All 23 pools closed to deposits in July 2023 and the owner can open new ones with
    createPool, so the path is dormant, as the card says; claims need no signature. PQ-17, INFORMATIONAL, rotate
    first if new pools open. Refuter agreed; it read no ETH or USDC held, the launch tokens being set aside for
    buyers'' claims. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositFor requires the signer's pass (SDAOLaunchpad.sol:276), recovered by ECDSA vs stored signer; all 23 pool windows ended July 2023 and owner-only createPool can open more; owner can setSigner"
  claims: "33e463a66d01ebaba0e0c00088c88a9367ac440acd1e86daca11215e6a48a290"
related: []
---

## What happens

Deposits need a whitelist pass signed by one stored key, today the owner's account. If that account takes real code, passes stop verifying; an EIP-7702 delegation keeps working. All 23 pools closed to deposits in July 2023; the owner can open new ones. Claims need no pass.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xce0cc1bbd23db9f661928c08249c650dfffbd07f#code) recovers the pass with ECDSA and compares it with the stored signer; depositFor requires it.
- [setSigner](https://etherscan.io/address/0xce0cc1bbd23db9f661928c08249c650dfffbd07f#code) lets the owner replace the signer; owner and signer are the same account at the block.

## Reviewer notes

### Mechanism

depositFor (SDAOLaunchpad.sol line 276) requires isValidSignature(salt, pid, to, signature), which (WhitelistedPoolVerifier.sol lines 17-21) hashes salt, this address, pid and wallet, applies the eth-signed prefix, recovers with OpenZeppelin ECDSA and compares with the stored _signer. The constructor sets _signer to the deployer; setSigner (lines 179-181, onlyOwner) replaces it. At the block the signer and owner are both 0xcd23...b8db, an account with no code and 4,568 transactions. All 23 pools' deposit windows ended by 2023-07-21; createPool (owner-only, up to 51 pools) can open a new window, so the signed path is dormant, not closed. claim and claimAll pay vested SOPH with no signature; the 12 calls in the 90 days before the block are claims (selector 0xddd5e1b2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature (lines 17-21) only compares the ECDSA recovery with _signer.
- Ruled out: path closed for good: the deposit windows all ended in 2023, but the live owner can add pools with createPool, so it is dormant.
- Ruled out: a rated issue: no fixed gas to the precompile (OpenZeppelin ECDSA uses a plain ecrecover), no signature re-checked later; claims, the only recent use, recover nothing.
- Ruled out: users losing funds: claims of the reserved SOPH do not use the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
