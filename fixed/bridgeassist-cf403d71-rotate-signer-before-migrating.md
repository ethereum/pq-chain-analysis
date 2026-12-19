---
id: bridgeassist-cf403d71-rotate-signer-before-migrating
format: 2
title: Bridge stops paying out if its one relayer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the relayer moves its account to real code; the manager can replace the relayer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  name: BridgeAssist
  code: verified
  code_url: https://etherscan.io/address/0xcf403d7117cf9544a40d04b27cb0200706fef690#code
  copies: 16
  family: 42b360812b9fd86728fa9ac97c7767de
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the relayer key with setRelayers before the relayer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  file: contracts/BridgeAssist.sol
  line: 490
  has: return ECDSA.recover(data, signature);
  says: each relayer signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  file: contracts/BridgeAssist.sol
  lines:
  - 208
  - 209
  has: if (_verify(hashedData, signatures[i]) != relayers[i]) {
  says: fulfill reverts unless the recovered address is the stored relayer at that index
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  fn: relayerConsensusThreshold()(uint256)
  is: '1'
  says: one relayer signature is enough
  for:
  - what
- id: one-relayer
  call: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  fn: relayersLength()(uint256)
  is: '1'
  says: the bridge stores one relayer
  for:
  - evidence-2
  - what
- id: relayer0
  call: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  fn: relayers(uint256)(address)
  args:
  - '0'
  is: '0x3D606153050198ECE0B9CB7998Ac94da05ac80a7'
  says: the relayer is 0x3d60...80a7
  for:
  - evidence-2
  - what
- id: relayer-code
  code: '0x3d606153050198ece0b9cb7998ac94da05ac80a7'
  is: empty
  says: the relayer account has no code
  for:
  - evidence-2
- id: relayer-manager
  call: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x3D606153050198ECE0B9CB7998Ac94da05ac80a7'
  is: 'true'
  says: the relayer holds MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  source: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  file: contracts/BridgeAssist.sol
  line: 278
  has: function setRelayers(address[] calldata relayers_, uint256 relayerConsensusThreshold_) external onlyRole(MANAGER_ROLE)
    {
  says: the manager role can replace the relayer list and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  file: contracts/BridgeAssist.sol
  line: 147
  has: _receiveTokens(msg.sender, amount);
  says: the bridge's tokens come from users who send them across
  for:
  - whose
- id: token
  call: '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  fn: TOKEN()(address)
  is: '0xA067237f8016d5e3770CF08b20E343Ab9ee813d5'
  says: the token this bridge pays out
  for:
  - what
- id: balance
  call: '0xa067237f8016d5e3770cf08b20e343ab9ee813d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf403d7117cf9544a40d04b27cb0200706fef690'
  is: '0'
  says: the bridge holds none of its token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf403d71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeAssist (verified): fulfill payouts need the one relayer''s ECDSA signature (threshold 1,
    no ERC-1271); the relayer holds MANAGER_ROLE and setRelayers replaces it; bridge holds 0 (dormant). PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill compares ECDSA.recover with relayers[i] (BridgeAssist.sol:208, 490); one relayer, threshold 1, relayer holds MANAGER_ROLE and setRelayers (line 278) rotates it"
  claims: "c8d98c23207b02e172d0a1a23fb0551eeb22f4e6b9e89e1b01cf16992eae376d"
related: []
---

## What happens

This bridge pays out a transfer from another chain only when its one relayer signs it with ECDSA; one signature is enough. If that relayer's account takes real code, payouts stop until the manager replaces it; an EIP-7702 delegation keeps working. It holds no tokens at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0xcf403d7117cf9544a40d04b27cb0200706fef690#code) recovers each relayer signature with ECDSA and reverts unless it matches the stored relayer.
- Its one [relayer](https://etherscan.io/address/0x3d606153050198ece0b9cb7998ac94da05ac80a7) has no code, holds the manager role, and setRelayers lets that role replace the relayer list.

## Reviewer notes

### Mechanism

fulfill (lines 189-240) requires one signature slot per stored relayer, recovers each non-empty signature with OpenZeppelin ECDSA.recover (_verify, line 490) and reverts unless the recovered address equals relayers[i] (line 208); the count must reach relayerConsensusThreshold (line 217). It then pays the recipient from the bridge's own token balance. setRelayers (lines 278-294, onlyRole(MANAGER_ROLE)) overwrites the relayer list and threshold; it is gated by msg.sender, not by a signature, so the relayer account can still call it after taking real code. At block 26,438,999: one relayer 0x3d60...80a7 (no code, nonce 123), threshold 1, not paused, the relayer holds MANAGER_ROLE, the bridge holds 0 of its token GRL.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a relayer with code: fulfill only compares ECDSA.recover's result with relayers[i] (lines 203-215).
- Ruled out: a closed path: the bridge is not paused and holds no tokens now, but send deposits refill it and the manager can change every setting, so the path is dormant, not closed.
- Ruled out: the family replay 0x310494fb... runs at another copy (0x839fa784...), not at this address, so it is not cited; this address had no calls in the 90 days to the block per the dossier.
- Ruled out: a sender-gas-limits issue on this address is a separate row and is not judged here.
- Ruled out: a direct payout without signatures: only the manager's withdraw moves tokens out without the relayer (lines 352-358); it is an operator path, not a user payout.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
