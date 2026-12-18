---
id: deadoralive-d6612494-rotate-signer-before-migrating
format: 2
title: Dead or Alive whitelist signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  name: DeadOrAlive
  code: verified
  code_url: https://etherscan.io/address/0xd6612494073430fc9e49caf80f3fbb001b92e0d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28d38c6d7fd891b3f858b37a71da0e9dfd2dbf2e'
value:
  usd: 146
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setSignerAddressWhitelist before its account takes real code or the whitelist
  sale reopens.
evidence_level: source
checks:
- id: wl-recover
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  line: 141
  has: require(_signerAddressWhitelist == keccak256(
  says: the whitelist mint compares the stored whitelist signer with a recovered address
  for:
  - evidence-1
  - justification
  - what
- id: wl-recover-end
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  line: 146
  has: ).recover(signature), "Not on whitelist!");
  says: the address is recovered from the signature with ECDSA, and a mismatch reverts
  for:
  - evidence-1
  - what
- id: wl-status
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  line: 136
  has: require(mintStatus == MintStatus.WHITELIST, "Whitelist sale is inactive!");
  says: the whitelist mint runs only in the WHITELIST phase
  for:
  - what
- id: wl-cap
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  line: 139
  has: require(totalSupply() + amount <= WHITELIST_SUPPLY + VIP_SUPPLY, "Whitelist sale is sold out!");
  says: the whitelist mint stops at 2,000 tokens in total
  for:
  - what
- id: set-wl
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  lines:
  - 98
  - 100
  has: _signerAddressWhitelist = _newSignerAddressWhitelist;
  says: the owner replaces the whitelist signer
  for:
  - action
  - justification
  - what
- id: set-status
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  lines:
  - 113
  - 115
  has: mintStatus = MintStatus(_status);
  says: the owner sets the sale phase
  for:
  - what
- id: release
  source: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  file: contracts/DeadOrAlive.sol
  lines:
  - 118
  - 121
  has: release(payable(payee(i)));
  says: the ETH held is paid out to the team's payees
  for:
  - whose
- id: owner
  call: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  fn: owner()(address)
  is: '0x28d38c6d7fd891b3f858b37a71da0e9dfd2dbf2e'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x28d38c6d7fd891b3f858b37a71da0e9dfd2dbf2e'
  is: empty
  says: the owner is a key without code
  for:
  - action
  - justification
- id: wl-signer
  storage: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  slot: 21
  is: '0x000000000000000000000000dfd8881c732d2607792fffff9fa3dc7c63890646'
  says: the stored whitelist signer
  for:
  - what
- id: wl-signer-code
  code: '0xdfd8881c732d2607792fffff9fa3dc7c63890646'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - what
- id: status
  call: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  fn: mintStatus()(uint8)
  is: '3'
  says: the sale is in its PUBLIC phase
  for:
  - what
- id: supply
  call: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  fn: totalSupply()(uint256)
  is: '1109'
  says: 1,109 tokens are minted, below the whitelist cap of 2,000 and above the VIP cap of 111
  for:
  - what
- id: no-burn
  selector: '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  fn: burn(uint256)
  absent: true
  says: no burn function, so totalSupply cannot fall
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6612494073430fc9e49caf80f3fbb001b92e0d7'
  is: '81000000000000011'
  says: the contract holds about 0.081 ETH of mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6612494, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeadOrAlive (verified): whitelist mint needs a signature of a stored signer. Dormant: public phase
    (mintStatus 3); the owner (no code) can reopen it with setMintStatus (1,109 minted, under the 2,000 cap, no
    burn) and replace the signer. VIP path closed for good (past its 111 cap). 0.081 ETH is mint proceeds (operator).
    PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeadOrAlive (verified): whitelist mint needs a signature of a stored signer. Dormant: public phase (mintStatus 3); the owner (no code) can reopen it with setMintStatus (1,109 minted, under the 2,00..."
  claims: "e8d0a33f4af478121e85fa8aa239d3118bfbef384c8773db5a358a1d025394e1"
related: []
---

## What happens

This NFT sale's whitelist mint needs an ECDSA signature from a signer key the owner can replace. The sale is in its public phase; the owner can reopen the whitelist phase, where a signer with real code would fail. An EIP-7702 delegation keeps working.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0xd6612494073430fc9e49caf80f3fbb001b92e0d7#code) recovers the signer of the buyer's address and compares it with the stored whitelist signer.

## Reviewer notes

### Mechanism

mintWhitelist (lines 135-150) requires mintStatus == WHITELIST, a per-buyer cap of 2, totalSupply + amount <= 2000, and that ECDSA recovery of the EIP-191 hash of msg.sender equals _signerAddressWhitelist (slot 21, 0xdfd8...0646, no code, nonce 15). mintVip (lines 152-166) does the same against _signerAddressVip (slot 23, 0x8dde...d1c1, no code, nonce 0) under a 111 cap. The owner (0x28d3...2e2e, no code, nonce 1) replaces either signer with setSignerAddressWhitelist / setSignerAddressVip (lines 98-105) and sets the phase with setMintStatus (lines 113-115). At the block mintStatus is PUBLIC (3) and totalSupply is 1109, so the whitelist path is dormant and the owner can reopen it (1109 < 2000). The VIP path is closed for good: totalSupply 1109 > 111 and the contract exposes no burn, so totalSupply cannot fall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintWhitelist uses ECDSA.recover only (lines 141-146).
- Ruled out: the VIP path: closed for good, totalSupply 1109 exceeds VIP_SUPPLY 111 (line 155) and no burn function is exposed (selector 0x42966c68 absent).
- Ruled out: a gas limit fixed in code: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; the scanner found no constant gas.
- Ruled out: a direct path: mintPublic (lines 125-133) mints without a signature and is the open phase at the block, at 0.003 ETH and a cap of 3 per buyer, so whitelisted buyers are not locked out of minting today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
