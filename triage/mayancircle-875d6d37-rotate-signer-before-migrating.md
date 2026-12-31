---
id: mayancircle-875d6d37-rotate-signer-before-migrating
format: 2
title: "Users' USDC on its way here stays locked if seven Wormhole guardians take code"
status: candidate
severity: CRITICAL
justification: "If seven guardians' accounts take real code, USDC on its way here locks; only guardians can change keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  name: MayanCircle
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: "no"
  admin: null
value:
  usd: 67
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "Have Wormhole's guardians install a new set, signed by 13 of them, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: wormhole
  call: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: Mayan Circle verifies messages with Wormhole core
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  file: src/MayanCircle.sol
  line: 18
  has: IWormhole public immutable wormhole;
  says: the Wormhole verifier is immutable
  for:
  - what
  - evidence-1
  - justification
- id: verify
  source: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  file: src/MayanCircle.sol
  line: 392
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);
  says: redeemWithFee requires a valid Wormhole message
  for:
  - what
  - evidence-1
- id: mint-recipient
  source: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  file: src/MayanCircle.sol
  line: 397
  has: if (truncateAddress(cctpMsg.toBytes32(CCTP_RECIPIENT_INDEX)) != address(this)) {
  says: the CCTP mint recipient must be Mayan Circle itself
  for:
  - what
  - evidence-2
- id: no-alt
  source: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  file: src/MayanCircle.sol
  line: 434
  has: if (mintRecipient == address(this)) {
  says: the locked-fee path rejects a message whose mint recipient is Mayan Circle
  for:
  - what
  - justification
  - evidence-2
- id: rescue
  source: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  file: src/MayanCircle.sol
  line: 1051
  has: function rescueToken(address token, uint256 amount, address to) public {
  says: only the guardian can rescue tokens
  for:
  - what
  - evidence-3
  - action
  - evidence-2
- id: guardian
  call: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  fn: guardian()(address)
  is: '0x933e3922e04d47a466e60a20e486b372b64f1ea8'
  says: the guardian that can rescue
  for:
  - evidence-3
  - action
- id: emitter
  call: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  fn: chainIdToEmitter(uint16)(bytes32)
  args:
  - '1'
  is: '0x15f7332bde6e694ea12a9b4fff9e610e36f24be8611f0066e661a8ccd74b0206'
  says: Solana is a configured source emitter
  for:
  - what
  - evidence-3
- id: caller
  call: '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  fn: domainToCaller(uint32)(bytes32)
  args:
  - '1'
  is: '0x000000000000000000000000875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  says: CCTP messages from that domain name Mayan Circle as their caller
  for:
  - what
  - evidence-2
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x875d6d37ec55c8cf220b9e5080717549d8aa8eca'
  is: '22558161'
  says: Mayan Circle holds about 22.56 USDC at the block
  for:
  - evidence-2
  - whose
  - evidence-3
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
---

## What happens

Users' USDC sent from other chains is paid out here only when a Wormhole message says so. Once seven of the 19 guardians' accounts take real code, no message passes, and nothing here replaces Wormhole. Mayan's guardian can take the money out, but users can't make it pay them.

## Evidence

- [redeemWithFee](https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code) requires a valid Wormhole message and mints the CCTP USDC to Mayan Circle itself.
- The [locked-fee path](https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code) rejects that mint recipient; only the guardian can rescue the tokens.
- Mayan Circle holds about 22.56 USDC; its [configured emitters and callers](https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#readContract) point at this contract.

## Reviewer notes

### Mechanism

redeemWithFee calls the immutable Wormhole core's parseAndVerifyVM, requires the configured emitter, requires the CCTP mint recipient to be address(this), then receiveCctp mints USDC to this contract and forwards it to the recipient. If guardian signatures stop counting, this path reverts. redeemWithLockedFee is not an alternative: it reverts when the CCTP mint recipient is address(this). The guardian can move tokens with rescueToken, so funds wait on the guardian rather than on the user. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL. The Wormhole verifier has no setter and the contract is not a proxy.

### Checks

- redeemWithFee: parseAndVerifyVM at src/MayanCircle.sol line 392; mint recipient must be this contract at line 397.
- redeemWithLockedFee rejects mintRecipient == address(this) at line 434; rescueToken is guardian-only at line 1051.
- chainIdToEmitter(1) and domainToCaller(1) read at block 26,660,000; guardian 0x933e3922e04d47a466e60a20e486b372b64f1ea8.
- USDC balance at block 26,660,000: 22,558,161 raw (about 22.56 USDC).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: INFORMATIONAL to HIGH by R3/R4 (the owner, 2026-12-25), not CRITICAL: its own guardian role can rescue the USDC it holds with rescueToken, so only that act prevents the lock.
- 2026-12-30: HIGH to CRITICAL: the guardian's rescue is its own choice, so it is no way out for users (the census's rule on #6055, #6070).
