---
id: bridgeassisttransferupgradeable-1b2322a5-rotate-signer-before-migrating
format: 2
title: Bridge stops paying out if a relayer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a relayer moves its account to real code; the manager can replace the relayers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  name: BridgeAssistTransferUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1#code
  proxy_of: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  copies: 6
  family: 95eb30008f53b524d23d14bb0726e548
  upgradeable: 'no'
value:
  usd: 90
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a relayer key with setRelayers before that relayer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2858
  has: return ECDSAUpgradeable.recover(data, signature);
  says: each relayer signature is recovered with ECDSA, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2579
  has: if (_verify(hashedData, signatures[i]) != relayers[i]) {
  says: fulfill reverts unless the recovered address is the stored relayer at that index
  for:
  - evidence-1
  - justification
  - what
- id: consensus
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2593
  has: require(relayerConsensus >= relayerConsensusThreshold, 'Not enough relayers');
  says: fulfill needs at least the threshold of relayer signatures
  for:
  - evidence-1
  - what
- id: payout
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 3288
  has: SafeERC20Upgradeable.safeTransfer(token_, user, amount - fee);
  says: a fulfilled transfer pays the bridged token to the recipient
  for:
  - what
  - whose
- id: deposit
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 3271
  has: SafeERC20Upgradeable.safeTransferFrom(token_, user, address(this), amount);
  says: send pulls the users' tokens into the bridge, so what it holds is users' money
  for:
  - whose
- id: setrelayers
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  lines:
  - 2660
  - 2663
  has: ) external onlyRole(MANAGER_ROLE) {
  says: setRelayers can be called by a MANAGER_ROLE holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setrelayers2
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2683
  has: relayers = relayers_;
  says: setRelayers stores the new relayer set
  for:
  - evidence-2
- id: relayers
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: relayersLength()(uint256)
  is: '3'
  says: the bridge has 3 relayers
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: relayerConsensusThreshold()(uint256)
  is: '3'
  says: all 3 relayers must sign
  for:
  - evidence-1
  - what
- id: token
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: TOKEN()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the bridged token is WETH
  for:
  - what
- id: paused
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: mgr
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x0A5a73CDC010BeD0b58EC9023dcF210D078A779a'
  is: 'true'
  says: the Safe at 0x0a5a...779a holds MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safeowners
  call: '0x0a5a73cdc010bed0b58ec9023dcf210d078a779a'
  fn: getOwners()(address[])
  is:
  - '0xa5d439d40ab03bb908102ca99aec9f1ef74bb1b5'
  - '0xa81733d57f62dc268137b4c31ad9c803bf2f18cf'
  - '0x15e98e67c16c020e58f69370d06ed7e48dd9c6e7'
  - '0x5abdfa6cbac92fbee2a4595e343f91b9fad268fd'
  says: the manager is a Safe with 4 owners
  for:
  - evidence-2
- id: safethreshold
  call: '0x0a5a73cdc010bed0b58ec9023dcf210d078a779a'
  fn: getThreshold()(uint256)
  is: '2'
  says: 2 of its 4 owners must approve
  for:
  - evidence-2
- id: r1code
  code: '0xea18983bb2d1e7ad981d8576366a63526ffd6612'
  is: empty
  says: relayer 1 has no code
  for:
  - notes
- id: r2code
  code: '0x190f59294c5a67955cb3b7c0e427bcc5cd16d768'
  is: empty
  says: relayer 2 has no code
  for:
  - notes
- id: r3code
  code: '0x5df677d155071fe4e419144e9f9e6a9b3ec3b278'
  is: empty
  says: relayer 3 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b2322a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WETH bridge clone (gotbit): payouts need ECDSA signatures from all 3 stored relayer EOAs, no
    ERC-1271; the manager, a 2-of-4 Safe, replaces relayers with setRelayers. PQ-17, INFORMATIONAL (re-rated from
    LOW); 0.05 WETH of users''. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill (lines 2557-2593) matches ECDSA.recover to relayers[i] with 3 of 3 needed; setRelayers is MANAGER_ROLE, held by a 2-of-4 Safe 1.3.0, also feeWallet and admin"
  claims: "e622ed7cb71fdca7dc0cd9d2918ae3464f37c8dff396350487fffb07b307d754"
related: []
---

## What happens

This WETH bridge pays out a transfer from another chain only when its 3 relayers all sign it with ECDSA. A relayer whose account moves to real code is refused, and payouts stop until the manager replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [fulfill](https://etherscan.io/address/0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1#code) recovers each signature with ECDSA, matches it to the relayer at its index and needs all 3 of 3.
- setRelayers replaces the set; the [manager](https://etherscan.io/address/0x0a5a73cdc010bed0b58ec9023dcf210d078a779a), a 2-of-4 Safe, can call it.

## Reviewer notes

### Mechanism

The address is a minimal clone of BridgeAssistTransferUpgradeable. fulfill (lines 2557-2615) hashes the FulfillTx with EIP-712, and for each non-empty signature calls _verify (line 2858, OpenZeppelin ECDSA.recover) and reverts unless the result equals relayers[i] (line 2579); it then requires relayerConsensus >= relayerConsensusThreshold (line 2593) and pays the token to the recipient (line 3288). At the block the set is 3 EOAs with threshold 3, so each of them must sign. setRelayers (lines 2660-2687, onlyRole(MANAGER_ROLE)) replaces the set and threshold. MANAGER_ROLE and DEFAULT_ADMIN_ROLE are held by 0x0a5a...779a, a Safe 1.3.0 with 4 owners and threshold 2, which is also the fee wallet. The contract is not paused; nothing but fulfill moves the WETH out.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for relayers with code: _verify calls ECDSA.recover only (line 2858) and fulfill compares the result to relayers[i] (line 2579).
- Ruled out: a signer that is already a contract: the 3 relayers have no code and nonce 0 at the block.
- Ruled out: an unused implementation: this clone is initialized (3 relayers set, TOKEN is WETH, nonce 3) and not paused.
- Ruled out: a gas finding: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; the dossier lists no replays.
- Ruled out: other copies of this code: 5 more addresses per the study; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
