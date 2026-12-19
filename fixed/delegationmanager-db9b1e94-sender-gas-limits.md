---
id: delegationmanager-db9b1e94-sender-gas-limits
format: 2
title: Delegated reward claims sent with tight gas limits would fail under EIP-8151
status: candidate
severity: LOW
justification: 'The sender''s gas limit decides, not the code; LOW: whoever sets the limit fixes it by re-estimating.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  name: DelegationManager
  code: verified
  code_url: https://etherscan.io/address/0xdb9b1e94b5b69df7e401ddbede43491141047db3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0403b32f54d0bd752113f4009e8b534c6669f44'
value:
  usd: 10
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the wallets that send redeemDelegations re-estimate gas limits after EIP-8151 activates, or pad them.
evidence_level: source
checks:
- id: erc1271
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  line: 176
  has: bytes32 result_ = IERC1271(delegation_.delegator).isValidSignature(typedDataHash_, delegation_.signature);
  says: a delegator with code is asked through ERC-1271
  for:
  - evidence-1
  - what
- id: codebranch
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  line: 164
  has: if (delegation_.delegator.code.length == 0) {
  says: only a delegator without code is recovered here directly
  for:
  - evidence-1
  - what
- id: exec
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  lines:
  - 252
  - 253
  has: .executeFromExecutor(_modes[batchIndex_], _executionCallDatas[batchIndex_]);
  says: the delegated call is made with no fixed gas amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  fn: paused()(bool)
  is: false
  says: redeemDelegations is not paused at the block
  for:
  - what
- id: pausednow
  call: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  fn: paused()(bool)
  is: false
  at: 26538999
  says: nor at block 26,538,999
  for:
  - what
- id: rtx
  tx: '0x2edb3901ebac16e038618716b26a6ecfede81a62f391c0290a575b2da96ad72e'
  to: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  ok: true
  says: a real relayed RewardClaimer claim, limit 184,238, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rsender
  code: '0xdc0c1a05495c06b33a232ff4b15de813583f8880'
  at: 26472195
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: its sender is an EIP-7702 account delegated to EIP7702StatelessDeleGator
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: acctrec
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702StatelessDeleGator.sol
  line: 55
  has: if (ECDSA.recover(_hash, _signature) == address(this)) return ERC1271Lib.EIP1271_MAGIC_VALUE;
  says: the account's isValidSignature recovers its own key with ECDSA
  for:
  - evidence-2
  - what
- id: rcsigner
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 315
  has: if (!SignatureChecker.isValidSignatureNowCalldata(SIGNER, digest, signature)) {
  says: RewardClaimer's claim checks SIGNER's signature
  for:
  - evidence-2
  - what
- id: rcself
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 310
  has: if (allocation.recipient != msg.sender) revert InvalidClaim();
  says: a claim pays the calling account its own allocation
  for:
  - whose
- id: codefirst
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 49
  has: if (signer.code.length == 0) {
  says: SIGNER's code size is read before its recovery, so it is warm
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db9b1e94, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review. MetaMask DelegationManager: relayed claim 0x2edb3901 (block 26,472,195),
    sent by the user''s own EIP-7702 account, recovers twice with no fixed gas (the account''s ERC-1271 self-check
    and RewardClaimer''s SIGNER, both warm: +400); limit 184,238 vs smallest passing 184,222 (16 spare, author''s
    and refuter''s eth_call bisects); redemption mode 0 reverts the whole transaction. The sending wallet sets the
    limit. Not paused today. LOW PQ-18, liveness, users, candidate (no replay). Refuter agreed with no objection.'
related: []
---

## What happens

redeemDelegations asks a delegator with code through ERC-1271 and makes the delegated call with all remaining gas; the code fixes no gas amount. A real reward claim a user's EIP-7702 account sent here had 16 gas spare; its two recoveries cost at least 400 more under EIP-8151.

## Evidence

- [redeemDelegations](https://etherscan.io/address/0xdb9b1e94b5b69df7e401ddbede43491141047db3#code) asks a delegator with code through isValidSignature, then calls executeFromExecutor with all gas.
- [A real claim](https://etherscan.io/tx/0x2edb3901ebac16e038618716b26a6ecfede81a62f391c0290a575b2da96ad72e) by EIP-7702 account 0xdc0c1a05...8880, limit 184,238, recovers it and RewardClaimer's SIGNER.

## Reviewer notes

### Mechanism

redeemDelegations (DelegationManager.sol lines 126-273) decodes each delegation chain; for a delegator with code (an EIP-7702 account counts) it calls isValidSignature (line 176), otherwise recovers with ECDSA (line 166); it then calls executeFromExecutor on the root delegator (lines 252-253), forwarding all but 1/64 of the gas; no gasleft() check. Transaction 0x2edb3901... (block 26,472,195) was sent by 0xdc0c1a05495c06b33a232ff4b15de813583f8880, delegated to EIP7702StatelessDeleGator 0x63c0c19a...e32b, redeeming its own delegation (delegate and delegator both itself, one caveat enforcer 0xbd7b2775...6880) to call RewardClaimer 0x959e33b1...2d81 claim (selector 0xf205ea3d). Two recoveries run: the account's isValidSignature recovers address(this) (line 55), warm as the sender, +200; RewardClaimer's SignatureChecker reads SIGNER's code first, so its recovery is warm too, +200. Limit 184,238, gasUsed 161,522 after refunds. Author's bisect with eth_call from the account at block 26,472,194: 184,222 passes, 184,221 fails: 16 gas spare. Not re-runnable (a call check takes no gas). The refuter of the RewardClaimer row found five more such claims with 16 to 29 spare (0x435df100, 0xf37a6eae, 0x845aec05, 0xf8cfbae6, 0x8d519492; hashes as given).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: redeemDelegations and the calls it makes forward all but 1/64 of the gas; it is the sender's limit that is tight.
- Ruled out: The card belonging to RewardClaimer: these transactions are sent to DelegationManager, whose senders set the limit; filed card rewardclaimer-959e33b1-sender-gas-limits covers withdrawals sent to RewardClaimer itself and names this row for relayed claims.
- Ruled out: A migration notice for the delegation check: a delegator with code is asked through ERC-1271 with the full signature (line 176).
- Ruled out: A path closed for good: DelegationManager is not paused at blocks 26,438,999 and 26,538,999.
- Ruled out: Paused by design: the owner can pause redeemDelegations, which stops all of it, not a fix.

### Questions

- Replay 0x2edb3901ebac16e038618716b26a6ecfede81a62f391c0290a575b2da96ad72e with runs eip8151 and eip8151_more_gas: no replay exists, so the failure rests on the measured 16 gas spare and the two warm recoveries, and the fix on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
