---
id: lockreleasetokenpool-55e5a21b-ccip-commit-signers
format: 2
title: CCIP's rsETH pool releases rsETH on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
value:
  usd: 20147077
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: source
checks:
- id: release
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 2476
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 2467
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 1354
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getToken()(address)
  is: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  says: the pool pays out the token at 0xa1290d69
  for:
  - what
- id: symbol
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: symbol()(string)
  is: rsETH
  says: that token answers symbol rsETH
  for:
  - what
- id: balance
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  is: 12080155057037789794714
  says: the pool holds 12,080 rsETH
  for:
  - what
- id: chain
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '4627098889531055414'
  is: true
  says: the pool accepts transfers from source chain 4627098889531055414
  for:
  - what
  - evidence-1
- id: router
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '4627098889531055414'
  - '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  is: true
  says: the router lists the off-ramp 0x418dcbcf for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  data: '0x06285c69'
  is: '0x0000000000000000000000009f592c28590595f3f78a8881e8dbb9984ed705cd00000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000004036c1ecb31a5d3600000000000000000000000069abb6043bbea2467f41ccd0144d1b3b4ecd20f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0x9f592c28
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x00000000000000004036c1ecb31a5d36'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x9f592c28590595f3f78a8881e8dbb9984ed705cd'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: owner()(address)
  is: '0x49bd9989e31ad35b0a62c20be86335196a3135b1'
  says: the pool's owner, who can set its router, is the timelock 0x49bd9989
  for:
  - evidence-3
  - action
- id: owner-delay
  call: '0x49bd9989e31ad35b0a62c20be86335196a3135b1'
  fn: getMinDelay()(uint256)
  is: '864000'
  says: that owner is a timelock that waits at least ten days
  for:
  - evidence-3
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for rsETH
  for:
  - project
- id: limit
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b341ed7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed'
  says: "its inbound limit for that chain lets out 500 rsETH now and refills 500 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 15971525489660198786"
  for:
  - what
  - notes
- id: pays
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000aadf0bf985307b6830eaf68da6b4313a2a60fa6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000'
  says: "on the off-ramp's word the pool pays 500 rsETH to an account the message names"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: release runs only under a CommitStore root on f+1 ECDSA signers, the lane is uncursed at block, and the owner can change the router, so MEDIUM fits."
  claims: "5aa7551bf3d7d9ca51735db5780804c1553e05075c706813b30a8b1081d1e4f9"
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the value re-run (#2076): all checks still pass, the balance check still backs the held rsETH behind value.usd, and release still needs the router-listed off-ramp's f+1 ECDSA commit quorum with the lane uncursed."
  claims: "535a49c86f9c6f469ed03a1bf589686569b10863634176e4a121f3e29629503e"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "f7632bf0c52e9f54fa397215d81b8489c71825bee9623cd598909f91dd798d1a"
related:
- commitstore-9f592c28-rotate-signer-before-migrating
---

## What happens

This pool holds the rsETH CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures, so a quantum attacker who derives enough signer keys invents them. The widest limit lets out 500 at once and 500 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x418dcbcf229897d0ccf1b8b464db06c23879fbb4#code), whose [commit store](https://etherscan.io/address/0x9f592c28590595f3f78a8881e8dbb9984ed705cd#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x49bd9989e31ad35b0a62c20be86335196a3135b1#code), a timelock that waits ten days, can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x418dcbcf (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9f592c28 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,738,500: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x49bd9989e31ad35b0a62c20be86335196a3135b1, a TimelockController; until block 26,629,369 it was 0xb3696a817d01c8623e66d156b6798291fa10a46d, a Safe
- Sourcify/Blockscout for 0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25: verified, name LockReleaseTokenPool
- value at block 26,738,500: 0.00 ETH + 1 priced token = $20,147,077
- The pool holds 12,080 rsETH (the balance check), priced by tools/tokens.json's rsETH entry (#2076).
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at block 26,590,000 on the 5 the router lists an off-ramp for: 300, 300 (on 3 chains); 42.00, 9e-14; 500, 500. The pool holds 12,080 rsETH; the release on the widest lane, 15971525489660198786, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: value re-run at the block with tokens.json's rsETH entry (#2076): $18,538,797, was 0.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-29: read again at block 26,738,500 (#209): the pool's owner is now a timelock; balance and limit re-read. The rating stands.
