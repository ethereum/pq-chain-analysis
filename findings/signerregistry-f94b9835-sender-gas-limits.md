---
id: signerregistry-f94b9835-sender-gas-limits
format: 2
title: SignerRegistry rotations estimated before EIP-8151 run out of gas after it
status: candidate
severity: LOW
justification: The gas wallet's real rotation leaves less gas than EIP-8151 adds; raising its gas limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  name: SignerRegistry
  project: sodax
  code: verified
  code_url: https://etherscan.io/address/0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b1161781b898539f58c1f8900e2fe090c32e2da'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the gas wallet that sends rotate re-estimate its gas limits under EIP-8151, or give them more margin
  before then.
evidence_level: onchain
checks:
- id: name
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 57
  has: contract SignerRegistry is Ownable2Step, ReentrancyGuard {
  says: the verified contract is named SignerRegistry
  for:
  - notes
- id: gw-src
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 130
  has: if (!gasWallets[msg.sender]) revert NotGasWallet();
  says: rotate accepts calls only from whitelisted gas wallets
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 267
  has: address recovered = ECDSA.recover(digest, adminSigs[i]);
  says: each admin signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: admins
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 269
  has: if (!isAdmin[recovered]) revert NotAdmin(recovered);
  says: each recovered admin must be listed
  for:
  - what
- id: accept
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 138
  has: if (ECDSA.recover(_digest(acceptHash), acceptSig) != newSigner) revert BadAcceptSignature();
  says: the new signer's signature is recovered with ECDSA too
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: rec-gas
  bytecode: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: by-owner
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 192
  has: function setSignerByOwner(address newSigner) external onlyOwner nonReentrant {
  says: the owner installs a signer on every target with no signature
  for:
  - what
- id: owns
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 25
  has: Owns the signer-gated contracts on one chain
  says: the registry owns the team's signer-gated vaults
  for:
  - whose
- id: team
  source: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 71
  has: keccak256('SodaxSignerRegistry')
  says: the verified source names the Sodax team in its signing domain
  for:
  - project
- id: gw
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: gasWallets(address)(bool)
  args:
  - '0x2d66e85108f2795e38c8710f4e68b0628d0432f6'
  is: true
  says: 0x2d66...32f6, the rotation's sender, is a whitelisted gas wallet
  for:
  - action
  - justification
  - what
- id: gw-code
  code: '0x2d66e85108f2795e38c8710f4e68b0628d0432f6'
  is: empty
  says: 'the gas wallet has no code: it sets its own transactions'' gas limits'
  for:
  - action
  - justification
- id: threshold
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: threshold()(uint256)
  is: '1'
  says: one admin signature is enough
  for:
  - what
- id: admin
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: isAdmin(address)(bool)
  args:
  - '0xeabeb33723e2df17de55906dde1393c544204a8e'
  is: true
  says: 0xeabe...4a8e, the admin recovered in 0xdacc8b54, is an admin
  for:
  - what
- id: admin-code
  code: '0xeabeb33723e2df17de55906dde1393c544204a8e'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the admin holds an EIP-7702 delegation, so its signature still recovers under EIP-8151
  for:
  - evidence-2
- id: signer
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: signer()(address)
  is: '0x48a1395d249B0E852c1653D6FeE68DFdD5eC7a4a'
  says: the last installed signer is 0x48a1...7a4a, the new signer of 0xdacc8b54
  for:
  - what
- id: signer-code
  code: '0x48a1395d249b0e852c1653d6fee68dfdd5ec7a4a'
  is: empty
  says: the new signer has no code
  for:
  - evidence-2
- id: nonce
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: nonce()(uint256)
  is: '10'
  says: the rotation nonce is 10, the nonce 0xdacc8b54 used
  for:
  - what
- id: targets
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: targets()(address[])
  is:
  - '0x091dfa3913cf338a5c2b2090cc5ffa4fc09b28ce'
  says: the rotation installs the signer on 0x091d...28ce
  for:
  - what
- id: towner
  call: '0x091dfa3913cf338a5c2b2090cc5ffa4fc09b28ce'
  fn: owner()(address)
  is: '0xf94B9835f8C02950cb92a1a7C7F0e85309Fa3eb2'
  says: the target is owned by this registry
  for:
  - what
  - whose
- id: owner
  call: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  fn: owner()(address)
  is: '0x6b1161781B898539F58C1F8900e2fE090c32e2Da'
  says: the owner is 0x6b11...e2da
  for:
  - what
  - whose
- id: owner-code
  code: '0x6b1161781b898539f58c1f8900e2fe090c32e2da'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-nonce
  nonce: '0x6b1161781b898539f58c1f8900e2fe090c32e2da'
  min: 1
  says: 'the owner has sent transactions: a live key'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  is: '0'
  says: the registry holds no ETH
  for:
  - whose
- id: tx-rotate
  tx: '0xdacc8b546473f9987cbc7bcf18be172669f1d1b1dc475be8f88fface5fe46684'
  to: '0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2'
  ok: true
  says: a real rotate from the gas wallet, limit 83,341, gasUsed 77,729, succeeded at block 26,426,025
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f94b9835, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: SignerRegistry copy (Sodax): real rotate 0xdacc8b54 left 5,612 gas, EIP-8151 adds 6,200 for two
    cold recoveries; all gas forwarded; the owner (a plain key) can set the signer directly. PQ-18 LOW candidate
    (no replay). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignerRegistry copy: a real rotate with 5,612 spare gas needs 6,200 more for two cold recoveries; all gas forwarded; owner can set the signer directly. tx and source checks; no replay, stays candidate. PQ-18 LOW."
  claims: "40c0653affa9af58f23b9dca6bfde60d725b60aba4b9a8d6684cf236c070ca47"
related: []
---

## What happens

SignerRegistry sets the signer of the contract it owns when a gas wallet relays an admin's and the new signer's ECDSA signatures; the path is live. Under EIP-8151 its two recoveries cost 6,200 more gas, above the 5,612 its real rotation left spare. Its owner can set the signer without them.

## Evidence

- [rotate](https://etherscan.io/address/0xf94b9835f8c02950cb92a1a7c7f0e85309fa3eb2#code) takes calls only from gas wallets and recovers the admin signatures and the new signer's with ECDSA, all gas given.
- [A real rotate](https://etherscan.io/tx/0xdacc8b546473f9987cbc7bcf18be172669f1d1b1dc475be8f88fface5fe46684) used 77,729 of its 83,341 gas limit; EIP-8151 adds 3,100 for each of its two cold recoveries.

## Reviewer notes

### Mechanism

rotate (SignerRegistry.sol, lines 123-144) requires gasWallets[msg.sender] (line 130), checks deadline and nonce, then _checkAdmins (lines 261-272) recovers each admin signature with ECDSA.recover (line 267) and requires isAdmin (line 269); line 138 recovers the AcceptSigner signature and requires it to be newSigner. ECDSA.recover calls ecrecover (ECDSA.sol line 148), compiled as a STATICCALL to address 1 given GAS, so the code fixes no gas amount. _installAll calls setSigner on each target: one, 0x091dfa39...28ce, owned by this registry. At the block: threshold 1, admin 0xeabeb337...4a8e (an EIP-7702 delegation, which still recovers), gas wallet 0x2d66e851...32f6 (no code), signer 0x48a1395d...7a4a (no code), nonce 10, owner the account 0x6b116178...e2da (no code, nonce 92). Rotation 0xdacc8b54 (block 26,426,025, nonce 10) recovered 0xeabe...4a8e and 0x48a1...7a4a, neither touched earlier in the transaction, so EIP-8151 charges 3,100 twice: 6,200 more. Its limit 83,341 leaves 5,612 above gasUsed 77,729; gasUsed is after refunds (the reentrancy guard's reset refunds), so the headroom during execution is at most 5,612, below 6,200. setSignerByOwner (lines 192-200) lets the owner install a signer with no signature; the owner also manages gas wallets, admins and threshold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS (bytes 0390855afa); the other STATICCALL with GAS is setTargets's owner() read.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the copy 0x1612c1db1e373019b35748e3e57bddef8a8c8fde has its own card; this card is this address's state, keys and transaction alone.
- Ruled out: a closed path: gasWallets(0x2d66...32f6) is true, threshold is 1 and the recovered admin is still an admin at the block.
- Ruled out: the admin's or new signer's migration notice (an account that takes real code stops recovering) is a separate issue, not folded here.

### Questions

- Replay 0xdacc8b546473f9987cbc7bcf18be172669f1d1b1dc475be8f88fface5fe46684 with runs today, eip8151 and eip8151_more_gas: the replay record holds no transaction of this address, so neither the out-of-gas under EIP-8151 nor that more gas fixes it is executed; both rest on the receipt's figures and the recovery being given all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
