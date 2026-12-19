---
id: signerregistry-1612c1db-sender-gas-limits
format: 2
title: SignerRegistry rotations estimated before EIP-8151 run out of gas after it
status: candidate
severity: LOW
justification: The gas wallet's real rotations leave less gas than EIP-8151 adds; raising its gas limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  name: SignerRegistry
  project: sodax
  code: verified
  code_url: https://etherscan.io/address/0x1612c1db1e373019b35748e3e57bddef8a8c8fde#code
  copies: 2
  family: 195f2a99db6bd2502f066a49335b877b
  upgradeable: 'no'
  admin: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Have the gas wallet that sends rotate re-estimate its gas limits under EIP-8151, or give them more margin
  before then.
evidence_level: onchain
checks:
- id: name
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 57
  has: contract SignerRegistry is Ownable2Step, ReentrancyGuard {
  says: the verified contract is named SignerRegistry
  for:
  - name
- id: gw-src
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 130
  has: if (!gasWallets[msg.sender]) revert NotGasWallet();
  says: rotate accepts calls only from whitelisted gas wallets
  for:
  - action
  - evidence-1
  - what
- id: admins
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 269
  has: if (!isAdmin[recovered]) revert NotAdmin(recovered);
  says: each recovered admin signature must be from a listed admin
  for:
  - what
- id: recover
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 267
  has: address recovered = ECDSA.recover(digest, adminSigs[i]);
  says: each admin signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: accept
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 138
  has: if (ECDSA.recover(_digest(acceptHash), acceptSig) != newSigner) revert BadAcceptSignature();
  says: the new signer's signature is recovered with ECDSA too
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: rec-gas
  bytecode: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: by-owner
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 192
  has: function setSignerByOwner(address newSigner) external onlyOwner nonReentrant {
  says: the owner installs a signer on every target with no signature
  for:
  - what
- id: owns
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 25
  has: Owns the signer-gated contracts on one chain
  says: the registry owns the team's signer-gated vaults
  for:
  - whose
- id: gw
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: gasWallets(address)(bool)
  args:
  - '0x74200a1b7654a79e4106e8b41385804ef3ef42e6'
  is: true
  says: 0x7420...42e6 is a whitelisted gas wallet
  for:
  - action
  - justification
  - what
- id: gw-code
  code: '0x74200a1b7654a79e4106e8b41385804ef3ef42e6'
  is: empty
  says: 'the gas wallet has no code: it sets its own transactions'' gas limits'
  for:
  - action
  - justification
- id: threshold
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: threshold()(uint256)
  is: '1'
  says: one admin signature is enough
  for:
  - what
- id: admin
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: isAdmin(address)(bool)
  args:
  - '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  is: true
  says: 0x9920...18ce is an admin
  for:
  - what
- id: admin-code
  code: '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  is: empty
  says: the admin has no code, so its signature recovers today
  for:
  - evidence-2
  - what
- id: signer
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: signer()(address)
  is: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  says: the last installed signer is 0xf822...cb6f, the new signer of 0xa1dae803
  for:
  - what
- id: signer-code
  code: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  is: empty
  says: the new signer has no code
  for:
  - evidence-2
  - what
- id: targets
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: targets()(address[])
  is:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  says: the rotation installs the signer on the SolverVault proxy 0xbd0a...15cf
  for:
  - what
  - whose
- id: owner
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: owner()(address)
  is: '0x36BB43bED1338Ab7D9F07e06bF5e330D4FdBfd6f'
  says: the owner is 0x36bb...fd6f
  for:
  - what
  - whose
- id: owner-safe
  call: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a live Safe with threshold 2
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  is: '0'
  says: the registry holds no ETH
  for:
  - whose
- id: tx-rotate
  tx: '0xa1dae8034299218c9f035ecabb6453a3136c7e15f8d308519714e7ad929acdc9'
  to: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  ok: true
  says: a real rotate from the gas wallet, limit 83,329, gasUsed 77,717, succeeded at block 26,427,574
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - evidence-2
  - justification
  - what
- id: team
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 71
  has: keccak256('SodaxSignerRegistry')
  says: the verified source names the Sodax team in its signing domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1612c1db, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: it says the recoveries cost 6,200 more than the rotations leave; they cost 6,200 more,
    about 600 more than the 5,612 spare gas; say that.; title: both real rotations set their limit at exactly gasUsed
    + 5,612, so the wallet estimates each one; only rotations estimated before activation run out of gas, which
    the card should say instead of ''revert''.; project: the verified source names the team (line 71, ''SodaxSignerRegistry''),
    so project could be ''sodax'' with that source check rather than  (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: SignerRegistry: rotations estimated before EIP-8151 run out (6,200 added vs 5,612 spare); recovery
    takes all gas, so PQ-18 LOW candidate (no replay). Refuter objected on wording; fixed: the 6,200-vs-5,612 sentence,
    the title (estimated rotations), and project sodax from SignerRegistry.sol line 71. Copy 0xf94b9835 added as
    its own row.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignerRegistry (sodax): rotate recovers two cold signers with all gas; real rotations left 5,612 spare vs 6,200 added by EIP-8151; owner Safe can set the signer directly. Receipt and source checks back each part; no replay, stays candidate. PQ-18 LOW."
  claims: "27bc8baf21f391133de984cbb85ad433a094cf9a424573d91e643edbc5c4df0d"
related: []
---

## What happens

SignerRegistry rotates its vault's signer when a gas wallet relays an admin's and the new signer's ECDSA signatures; the path is live. Under EIP-8151 its two recoveries cost 6,200 more gas, about 600 above the 5,612 its real rotations left spare. Its owner Safe can set the signer without them.

## Evidence

- [rotate](https://etherscan.io/address/0x1612c1db1e373019b35748e3e57bddef8a8c8fde#code) takes calls only from gas wallets and recovers the admin signatures and the new signer's with ECDSA, all gas given.
- [A real rotate](https://etherscan.io/tx/0xa1dae8034299218c9f035ecabb6453a3136c7e15f8d308519714e7ad929acdc9) used 77,717 of its 83,329 gas limit; EIP-8151 adds 3,100 for each of its two cold recoveries.

## Reviewer notes

### Mechanism

rotate (SignerRegistry.sol, lines 123-144) requires gasWallets[msg.sender] (line 130), checks deadline and nonce, then _checkAdmins (lines 261-272) recovers each admin signature with ECDSA.recover (line 267) and requires isAdmin (line 269); line 138 recovers the AcceptSigner signature and requires it to be newSigner. ECDSA.recover calls ecrecover (ECDSA.sol line 148), compiled as a STATICCALL to address 1 given GAS, so the code fixes no gas amount. _installAll then calls setSigner on each target (the SolverVault proxy 0xbd0a894e...15cf). At the block: threshold 1, admin 0x9920...18ce (no code), gas wallet 0x7420...42e6 (no code, whitelisted), owner the Safe 0x36bb...fd6f (2 of 3). Rotation 0xa1dae803 (block 26,427,574) recovered 0x9920...18ce and 0xf822...cb6f, neither touched earlier in the transaction, so EIP-8151 charges the cold price twice: 6,200 more. Its limit 83,329 leaves 5,612 above gasUsed even after refunds, below 6,200, so it runs out of gas and reverts. setSignerByOwner (lines 192-200) lets the owner Safe install a signer with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS (bytes 0390855afa); the other STATICCALL with GAS is setTargets's owner() read.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the old claim's transaction 0xdacc8b546473f9987cbc7bcf18be172669f1d1b1dc475be8f88fface5fe46684 calls the copy 0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2, not this address; it is not cited here, and the copy is its own row.
- Ruled out: margin: author's eth_call of 0xa1dae803 at block 26,427,573 from the gas wallet passes from a limit of 82,686, so it had about 643 gas to spare before EIP-8151; not re-runnable as a check.
- Ruled out: the admin's or new signer's migration notice (an account that takes real code stops recovering) is the separate row rotate-signer-before-migrating for this address, not folded here.

### Questions

- Replay 0xa1dae8034299218c9f035ecabb6453a3136c7e15f8d308519714e7ad929acdc9 with runs today, eip8151 and eip8151_more_gas: the replay record holds no transaction of this address, so neither the revert under EIP-8151 nor that more gas fixes it is executed; both rest on the receipt's figures and the recovery being given all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
