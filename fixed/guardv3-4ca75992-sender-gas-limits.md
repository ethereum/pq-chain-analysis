---
id: guardv3-4ca75992-sender-gas-limits
format: 2
title: GuardV3 bridge claims sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  name: GuardV3
  code: verified
  code_url: https://etherscan.io/address/0x4ca75992d2750bec270731a72dfdede6b9e71cc7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Re-estimate the gas limit of claim transactions after EIP-8151 activates instead of reusing today's estimates.
evidence_level: executed
checks:
- id: name
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1061
  has: contract GuardV3 is GuardRegistryV3, Pausable, ERC165 {
  says: the verified contract is named GuardV3
  for:
  - name
- id: claim-verify
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1178
  has: verifyGuardSignaturesWithoutNonce(msg.sig, abi.encode(_from, _id, _timestamp, _token, _amount, _extData),
    _signatures);
  says: claim checks the guards' signatures over the claim
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 719
  has: currentGuard = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 720
  has: guards[currentGuard] != address(0)
  says: a recovered address that is not a listed guard reverts
  for:
  - evidence-1
  - what
- id: pay-recipient
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1156
  has: TokenTransferHelper.safeTransfer(_token, recipient, _amount);
  says: a claim sends the deposited tokens to the recipient
  for:
  - what
  - whose
- id: decode-recipient
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1155
  has: (address recipient, bytes memory data) = abi.decode(_extData, (address, bytes));
  says: the recipient is the one named in the deposit's data
  for:
  - whose
- id: ec-gas
  bytecode: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: getGuards()(address[])
  is:
  - '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  says: one guard is set at the block, the address recovered in the replayed claim
  for:
  - what
- id: threshold
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: getThreshold()(uint256)
  is: '1'
  says: one guard signature is required
  for:
  - what
- id: paused
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: guard-eoa
  code: '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  is: empty
  says: the guard has no code at the block
  for:
  - what
- id: tx-ok
  tx: '0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441'
  to: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  ok: true
  says: the claim was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - what
- id: replay-today
  replay: '0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441'
  run: today
  ok: true
  says: the claim replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441'
  run: eip8151
  ok: false
  says: the same claim with the same gas limit reverts under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way with the guard delegated, so the guard's account does not decide it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ca75992, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: GuardV3: a real claim (limit 171,527) fails under EIP-8151 on its sender''s limit (the recipient
    callback runs out, 1/64 left); recovery takes all remaining gas. PQ-18 LOW candidate (no more-gas replay). Refuter
    agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and replays: a real claim fails under EIP-8151 at its sender's limit; recovery takes all remaining gas, no fixed amount; live (threshold 1, unpaused). Candidate (no more-gas replay); PQ-18 LOW."
  claims: "fe5ccd61079a326c697d1853afd865bfe4a5aa41b29c7096110c1c43878557ee"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount (ec-gas), one live guard signs a real succeeded claim (guards, threshold, tx-ok); replays skip, the revert rests on the dossier's engine run"
  claims: "fe5ccd61079a326c697d1853afd865bfe4a5aa41b29c7096110c1c43878557ee"
related: []
---

## What happens

GuardV3 releases bridged tokens held for a claim when its one guard signs the claim, recovered with ECDSA and no fixed gas amount; the guard is set and the contract is not paused. A real claim sent here succeeds, and reverts under EIP-8151 on its sender's gas limit.

## Evidence

- [claim](https://etherscan.io/address/0x4ca75992d2750bec270731a72dfdede6b9e71cc7#code) checks each signature with ECDSA against the guard list, which gives the precompile all but 1/64 of the remaining gas.
- [A real claim](https://etherscan.io/tx/0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441) sent here succeeds as sent and reverts when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

claim (GuardV3.sol line 1178) hashes the claim and calls checkNSignatures (lines 708-724), which recovers each signature with OpenZeppelin ECDSA.recover (line 719, ecrecover at line 387) and requires a listed guard in ascending order (line 720). claimById then sends the deposit to the recipient decoded from extData (lines 1155-1156) and calls its xTokenCallback when it supports it. The runtime code calls address 1 with STATICCALL given GAS, so no gas amount is fixed. At block 26,438,999 the threshold is 1, the only guard is 0x3b9e571adecb0c277486036d6097e9c2cccfa9d9 (no code), the operator is 0x88a39b052d477cfde47600a7c9950a441ce61cb4 and the contract is not paused; claim has no pause modifier. Transaction 0x6d7ac92a (block 26,356,723) from 0x6328e811a291b6424a0c858526d46fff7c46d647, the claim's recipient, had a gas limit of 171,527 and receipt gasUsed 139,172 after refunds. The today run succeeds; the eip8151 run reverts after using 169,381 gas; the eip8151_signer_delegated run gives the same result, so the guard's account does not decide it. Guards are replaced by guard-signed calls (swapGuard, addGuardWithThreshold); claimByTimeout (line 1208) pays a deposit without signatures after maxUnclaimableTime (259,200 seconds) while not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only call to address 1 in the runtime code is given GAS; the 30,000-gas STATICCALL is the ERC-165 interface probe, not the recovery.
- Ruled out: a failure from code at the signer: the guard has no code at the block, and the eip8151_signer_delegated run fails as the eip8151 run does.
- Ruled out: a closed path: at the block the threshold is 1, the guard is set, claim has no pause guard and the contract is not paused anyway.
- Ruled out: the guard's own migration notice (rotate the guard key before moving it to real code): a separate issue, not folded here.

### Questions

- Replay 0x6d7ac92afe1465d8cadde1c39f38f2c2c696db6671f65bcfa0e71d97cf9ed441 with run eip8151_more_gas: the dossier has none, so that more gas fixes it rests on the code forwarding all but 1/64 of the gas, and how much more this transaction uses is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
