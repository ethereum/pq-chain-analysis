---
id: sdaolaunchpad-f2079c40-rotate-signer-before-migrating
format: 2
title: Launchpad whitelist deposits stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  name: SDAOLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0xf2079c409ea8da4758626cf72a721dccdb0c494c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signer with setSigner before the signer account takes real code, if new pools will open.
evidence_level: source
checks:
- id: recover
  source: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 19
  - 21
  has: .recover(_signature) == _signer;
  says: the whitelist signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  file: contracts/SDAOLaunchpad.sol
  line: 316
  has: require(isValidSignature(_salt, block.chainid, _pid, _to, _signature), "ERR_WHITELIST");
  says: depositFor requires the whitelist signature
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 224
  - 226
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: create
  source: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 105
  - 118
  has: require(_endOfDeposits > block.timestamp, "ERR_END_DEPOSITS");
  says: the owner can add a pool whose deposit window lies in the future
  for:
  - what
- id: claim
  source: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 376
  - 390
  has: IERC20(launchToken).safeTransfer(_to, claimable);
  says: buyers claim the launch tokens they bought from this contract
  for:
  - whose
- id: signer
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: getSigner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: owner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: empty
  says: the owner and signer account has no code
  for:
  - what
- id: ownernonce
  nonce: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  min: 4568
  says: the owner account has sent transactions, so it is live
  for:
  - what
- id: pools
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: nrOfPools()(uint256)
  is: 6
  says: six pools exist
  for:
  - what
- id: p0
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 55546786645
  - 0
  - 789793439
  - 1716897600
  - 1717070400
  says: pool 0's deposit window ended at 1717070400 (2024-05-30)
  for:
  - what
- id: p1
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 37125661570
  - 0
  - 513365735
  - 1716897600
  - 1717070400
  says: pool 1's deposit window ended at 1717070400
  for:
  - what
- id: p2
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 21545549152
  - 0
  - 236938032
  - 1716897600
  - 1717070400
  says: pool 2's deposit window ended at 1717070400
  for:
  - what
- id: p3
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 3
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 19680636857
  - 0
  - 157958688
  - 1716897600
  - 1717070400
  says: pool 3's deposit window ended at 1717070400
  for:
  - what
- id: p4
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 4
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 13870954762
  - 0
  - 78979344
  - 1716897600
  - 1717070400
  says: pool 4's deposit window ended at 1717070400
  for:
  - what
- id: p5
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256)
  args:
  - 5
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 92355859449
  - 0
  - 2000000000
  - 1717156800
  - 1717243200
  says: pool 5, the last, ended deposits at 1717243200 (2024-06-01)
  for:
  - what
- id: reserved
  call: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  fn: reservedLaunchTokens()(uint256)
  is: '520956602800683205971121'
  says: launch tokens reserved for buyers' claims
  for:
  - whose
- id: ldy
  call: '0x482df7483a52496f4c65ab499966dfcdf4ddfdbc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  is: '520956602800683205971121'
  says: the contract holds exactly the reserved launch tokens (LDY), owed to buyers
  for:
  - whose
- id: deptx
  tx: '0x6d34140e1222a9be28aed8748f805cd247524304c2096f642a1e3aa578f92d87'
  to: '0xf2079c409ea8da4758626cf72a721dccdb0c494c'
  ok: true
  says: a successful deposit with a whitelist signature in block 19,968,231
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2079c40, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SDAOLaunchpad: deposits need an ECDSA whitelist signature from one stored signer, no ERC-1271;
    the live owner (also the signer) can setSigner and open pools. Dormant since June 2024, not closed. Key-rotation
    notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed; whose (users) backed.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5ba2a20c754255ef4d011c6ea9f5d1a62cb623c77136ee11f34e4ca8cffa6d2f"
related: []
---

## What happens

This launchpad accepts a deposit only with a whitelist signature from one stored signer key, checked with ECDSA. If that key's account takes real code, deposits stop; an EIP-7702 delegation keeps working. The path is dormant: all six pools closed deposits in 2024, but the owner can open a new pool.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf2079c409ea8da4758626cf72a721dccdb0c494c#code) compares the ECDSA-recovered address with the stored signer; depositFor requires it.
- [setSigner](https://etherscan.io/address/0xf2079c409ea8da4758626cf72a721dccdb0c494c#code) lets the owner, who is also the signer, replace the key.
- [A whitelisted deposit](https://etherscan.io/tx/0x6d34140e1222a9be28aed8748f805cd247524304c2096f642a1e3aa578f92d87) in June 2024, during the last sale.

## Reviewer notes

### Mechanism

depositFor (SDAOLaunchpad.sol line 316) requires isValidSignature (WhitelistedPoolVerifier.sol lines 17-22), which hashes salt, this address, chain id, pool id and the beneficiary, applies the eth-signed prefix, recovers with OpenZeppelin ECDSA and compares with the stored _signer. The constructor sets the deployer as signer (line 98); setSigner (lines 224-227, onlyOwner) replaces it. At the block the owner and the signer are the same EOA (no code, nonce 4568). Six pools exist; every deposit window ended by 1717243200 (2024-06-01), so no deposit can pass today, but createPool (lines 105-118, onlyOwner) can add a pool with a future window, up to the 50-pool limit, and then the signature check gates it again. claim and refund need no signature. If the signer EOA moved to real code, the owner (if the same account still sends transactions from its code) or a new owner can call setSigner, since that is a msg.sender check, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature here is the contract's own function and only compares the recovered address (lines 17-22); it never calls the signer.
- Ruled out: a rated issue: no signature that another party already holds is re-checked later; claim and refund need no signature (lines 337-392), and no replay is listed for this code.
- Ruled out: path closed for good: the owner is a live EOA (nonce 4568, no code) and createPool can open a new pool, so the path is dormant, not closed.
- Ruled out: fixed gas: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; the scanner found no gas constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
