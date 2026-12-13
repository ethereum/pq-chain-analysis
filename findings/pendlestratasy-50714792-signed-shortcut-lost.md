---
id: pendlestratasy-50714792-signed-shortcut-lost
format: 2
title: SY-jrUSDe holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: 'A signing shortcut is lost, no right: holders keep approve, and nothing changes unless a holder
  moves to real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5071479276ad65a5d7e04230c226c25e2522891a'
  name: PendleStrataSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xddd5c5385f83c027c717ad09b4bbd8bef45b4478#code
  proxy_of: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  copies: 2
  family: 0ebd967ceb54baad400859ca370ea48f
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 48
impact: liveness
action: Use approve instead of permit for any holder account that is about to take real code.
evidence_level: source
checks:
- id: name
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Strata/PendleStrataSY.sol
  line: 8
  has: contract PendleStrataSY is
  says: the verified implementation is named PendleStrataSY
  for:
  - name
- id: project
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: the verified source names Pendle as the token's author
  for:
  - project
  - what
- id: permit-body
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 44
  has: ) public virtual override {
  says: permit carries no modifier such as a pause
  for:
  - what
- id: deadline
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 45
  has: require(block.timestamp <= deadline
  says: permit's only require before the signature is the caller's deadline
  for:
  - what
- id: recover
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no ERC-1271
  for:
  - what
- id: approve
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x5071479276ad65a5d7e04230c226c25e2522891a'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: held
  call: '0xc58d044404d8b14e953c115e67823784dea53d8f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5071479276ad65a5d7e04230c226c25e2522891a'
  is: 64163201241143906923021
  says: the wrapper holds 64,163.2 jrUSDe
  for:
  - whose
- id: supply
  call: '0x5071479276ad65a5d7e04230c226c25e2522891a'
  fn: totalSupply()(uint256)
  is: 64163201241143906923021
  says: the wrapper's share supply equals what it holds
  for:
  - whose
- id: redeem
  source: '0xddd5c5385f83c027c717ad09b4bbd8bef45b4478'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 77
  - 83
  has: _burn(msg.sender, amountSharesToRedeem);
  says: a holder redeems the underlying by burning its own shares
  for:
  - whose
- id: upgrader
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  says: the ProxyAdmin is owned by 0x8119ec16
  for:
  - notes
- id: upgrader-safe
  call: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  fn: getThreshold()(uint256)
  is: 3
  says: the ProxyAdmin's owner is a multisig with threshold 3
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50714792, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-jrUSDe proxy: permit ECDSA-only and live; approve works; upgradeable by a ProxyAdmin
    owned by a 3-of-5 Safe. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle SY-jrUSDe proxy: permit ECDSA-only, live; approve works; whose users. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "a333e559bc5ee1750fa392ae4303014627839feb8191a10b4cb9000967b028f8"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only to the owner (recover, ecdsa-lib) beside a direct approve (approve), unpaused and live (not-paused); my scan of the deployed code finds no ERC-1271 selector in any form"
  claims: "a333e559bc5ee1750fa392ae4303014627839feb8191a10b4cb9000967b028f8"
related: []
---

## What happens

This Pendle wrapper token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit is live: it checks only the deadline, the nonce and the signature. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xddd5c5385f83c027c717ad09b4bbd8bef45b4478#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running PendleStrataSY (SY Strata Junior USDe, SY-jrUSDe). permit (PendleERC20PermitUpg, lines 36-55) requires the deadline, consumes the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271 branch) and requires signer == owner, then calls _approve. It has no modifier, and _approve does not run the whenNotPaused transfer hook; the token is not paused anyway. approve (PendleERC20Upg, lines 144-148) sets the caller's own allowance with no signature. The key is each holder's own; nobody else can replace it. The ProxyAdmin 0xa28c08f1 can upgrade the code; its owner is 0x8119ec16, a Safe with threshold 3 of 5 owners. The wrapper holds 64,163.2 jrUSDe, equal to its share supply; holders redeem by burning their own shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (lines 51-52), and the library calls ecrecover (ECDSA.sol line 139).
- Ruled out: a second recovery: the only recover call in the Pendle sources is permit's; the scan counts one ecrecover in the code.
- Ruled out: a pause or other guard on permit: none besides the deadline and nonce; paused() is false at the block.
- Ruled out: a rated issue: the recovery forwards all gas through the library; no replay or fixed gas amount is listed for this code.
- Ruled out: unused code: the address has 48 calls in the 90 days to the block and a supply of 64,163.2 shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
