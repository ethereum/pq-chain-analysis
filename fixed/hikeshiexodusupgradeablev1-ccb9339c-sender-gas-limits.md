---
id: hikeshiexodusupgradeablev1-ccb9339c-sender-gas-limits
format: 2
title: HikeshiExodus mints sent with a tight gas limit fail under EIP-8151
status: candidate
severity: LOW
justification: A real mint reverts on its sender's own gas limit under EIP-8151; the code fixes no gas amount, the
  sender sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  name: HikeshiExodusUpgradeableV1
  code: verified
  code_url: https://etherscan.io/address/0x0608fdd96736a648c9c77f3b98791b4c4281d0b7#code
  proxy_of: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  copies: 2
  family: d05c6fed56426aab0dd5edbd0526dd8f
  upgradeable: 'yes'
  admin: '0xb0de947d1bc75ea84c739fef494976adc9a8e2f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 250
impact: liveness
action: Have senders of mint and mintMany re-estimate their gas limits under EIP-8151 instead of reusing today's
  tight limits.
evidence_level: executed
checks:
- id: recover
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  line: 242
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != _CLAIM_ADMIN_SIGNER) {
  says: _validateSignature recovers the signer with ECDSA and requires the claim signer
  for:
  - evidence-2
  - what
- id: mintmany
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  lines:
  - 144
  - 167
  has: _validateSignature(structHash, deadline, signature); for (uint256 i = 0; i < tokenIds.length; i++) { _mint(tokenIds[i],
    recipient);
  says: mintMany checks the signature before minting the records
  for:
  - what
- id: ecdsa-src
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
- id: ecall-gas
  bytecode: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  has: 80840390855afa
  says: 'the recovery is a STATICCALL given GAS: all remaining gas, no fixed amount'
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  fn: claimAdminSigner()(address)
  is: '0x5b756e705da043e435090d7c5548fddd6b5710d1'
  says: the claim signer is 0x5b75...10d1
  for:
  - what
- id: signer-code
  code: '0x5b756e705da043e435090d7c5548fddd6b5710d1'
  is: empty
  says: the claim signer has no code at the block
  for:
  - notes
- id: open
  call: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  fn: getTokenStatuses(uint256[])(uint256[])
  args:
  - - 1
    - 3
  is:
  - 0
  - 2
  says: 'token 1 is still unminted and token 3 is exodused: minting is still open'
  for:
  - what
- id: tx
  tx: '0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a'
  to: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  ok: true
  says: a real mintMany to this proxy succeeded
  for:
  - evidence-1
  - what
- id: replay-today
  replay: '0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a'
  run: today
  ok: true
  says: the fork engine reproduces the success today
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a'
  run: eip8151
  ok: false
  says: under EIP-8151 with the same gas limit the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-delegated
  replay: '0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a'
  run: eip8151_signer_delegated
  ok: false
  says: 'it reverts also when the signer holds only a delegation, which still recovers: the cause is gas, not the
    signer'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccb9339c-2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: HikeshiExodusUpgradeableV1 proxy: a real mintMany (tx 0x9f6f…b70a) succeeds today but reverts when
    replayed under EIP-8151 at its sender''s 239,930 gas limit. It runs out of gas after the mints run, using 236,679
    gas, which leaves about the 1/64 the proxy keeps back; the replay with a delegated signer fails the same way.
    The recovery gets all remaining gas, so a sender''s higher gas limit fixes it: PQ-18 LOW, as the old card had.
    No more-gas replay exists, so the card stays a candidate. Reopened once to correct the outcome from re-rated;
    a fresh refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node backs the source lines (ECDSA recovery with all remaining gas in _validateSignature), the claim signer, the open mints and the transaction. The replay checks come from the study's fork engine, which recorded the mint failing under EIP-8151 at its sender's limit. No other card covers this issue."
  claims: "59dce6ea02d0b2d70883fa3010ff1b4c02a66d7d4cb0cdb26878b489a0579856"
related: [hikeshiexodusupgradeablev1-ccb9339c-signer-upgrade-only]
---

## What happens

HikeshiExodus mints Ethereum records of Hikeshi ordinals only with an ECDSA signature of its claim signer, and records are still unminted at the block. Under EIP-8151 the signature check costs more gas, and a real mint sent with a tight gas limit reverts.

## Evidence

- [This mint](https://etherscan.io/tx/0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a) succeeds today; replayed under EIP-8151 with the same gas limit, it reverts.
- [_validateSignature](https://etherscan.io/address/0x0608fdd96736a648c9c77f3b98791b4c4281d0b7#code) recovers the claim signer with ECDSA and gives the recovery all remaining gas.

## Reviewer notes

### Mechanism

The proxy delegates to HikeshiExodusUpgradeableV1. mint and mintMany (lines 133-167) call _validateSignature, which recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (line 242; ECDSA.sol line 148 calls ecrecover) and requires the immutable claim signer 0x5b75...10d1, an account with no code. The compiled recovery is a STATICCALL with GAS, so no gas amount is fixed in code. Transaction 0x9f6f...b70a (mintMany of 8 records, block 26,363,973) had a gas limit of 239,930 and used 233,882. On the fork engine it reverts under EIP-8151 after 236,679 gas, and also in the run where the signer holds only an EIP-7702 delegation (which still recovers), so the revert does not come from the signer's code. The 3,251 gas left over fits an out-of-gas inside the proxy's delegatecall, with the proxy keeping 1/64 and bubbling the revert. Token 1 is unminted and token 3 is exodused at the block, so the mint path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: the implementation's recovery is a STATICCALL that takes GAS (bytes 80840390855afa); the sender's limit is what fails.
- Ruled out: a failure caused by signer code: the signer has no code at the block, and the delegated-signer run fails at the same gas used as the plain EIP-8151 run.
- Ruled out: a bundled step that checks the same signer: the transaction calls this proxy directly with one signature.
- Ruled out: a closed mint path: getTokenStatuses shows token 1 unminted at the block.
- Ruled out: the signer being replaceable only by an upgrade is a separate migration notice on this address (signer-upgrade-only), not folded in here.

### Questions

- Does transaction 0x9f6f432f46769980164d53d4bb816ed4cef3b2449f5138b7e5194d150b2ab70a pass under EIP-8151 with 300,000 more gas (run eip8151_more_gas)? The dossier lists no such run; that more gas fixes it rests on the recovery taking all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
