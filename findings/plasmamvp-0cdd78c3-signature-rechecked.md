---
id: plasmamvp-0cdd78c3-signature-rechecked
format: 2
title: PlasmaMVP exits fail for a payee once the payer's account moves to real code
status: candidate
severity: CRITICAL
justification: A payee loses an accepted payment if the payer moves to real code first; no update path.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  name: PlasmaMVP
  code: verified
  code_url: https://etherscan.io/address/0x0cdd78c34a4305234898864c1daccdbb326a520d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 902
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Tell payees to exit plasma outputs before the payer of any input moves its account to real code.
evidence_level: source
checks:
- id: exit-confirm
  source: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  file: PlasmaMVP.sol
  lines:
  - 842
  - 843
  has: recoveredAddress = confirmationHash.recover(confirmSignatures.slice(0, 65));
  says: a transaction exit recovers the input owner's confirm signature and requires it to match the spend signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: challenge-confirm
  source: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  file: PlasmaMVP.sol
  lines:
  - 975
  - 976
  has: exit_.owner == recoveredAddress
  says: a challenge needs the exit owner's confirm signature to recover to that owner
  for:
  - evidence-2
  - justification
  - what
- id: deposit-exit
  source: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  file: PlasmaMVP.sol
  lines:
  - 719
  - 726
  has: require(deposits[nonce].owner == msg.sender);
  says: the deposit owner starts a deposit exit by a direct call
  for:
  - justification
  - what
- id: deposit1
  call: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  fn: deposits(uint256)(address,uint256,uint256,uint256)
  args:
  - '1'
  is:
  - '0xF84Fdb8ba3B0727927109aE0Ae58F0883E8d9fa9'
  - '500000000000000000'
  - '1551688550'
  - '7301901'
  says: 'deposit 1: 0.5 ETH from 0xf84f…9fa9 in March 2019'
  for:
  - evidence-3
  - what
  - whose
- id: nonce
  call: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  fn: depositNonce()(uint256)
  is: '2'
  says: only one deposit was ever made
  for:
  - what
- id: lastblock
  call: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  fn: lastCommittedBlock()(uint256)
  is: '1'
  says: one plasma block was committed
  for:
  - what
- id: dexit1
  call: '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  fn: depositQueueLength()(uint256)
  is: '0'
  says: no deposit exit is queued
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cdd78c34a4305234898864c1daccdbb326a520d'
  is: '500000000000000000'
  says: the contract holds 0.5 ETH
  for:
  - evidence-3
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-0cdd78c3, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: PlasmaMVP root chain: a transaction exit needs the input owners'' confirm signatures, recovered again
    at exit; a payer that moves to real code voids its confirm signature and the payee loses the payment; no update
    path. PQ-15, CRITICAL. Dormant: one 0.5 ETH deposit from 2019 never exited and one plasma block; whether that
    block''s transaction spends the deposit is a question on the card (a candidate). Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit-confirm and challenge-confirm (lines 842-843, 975-976) show the payee's exit and any challenge need the payer's recovery; the payee cannot make the payer vouch"
  claims: "de8fdea76bfb9d7035b711febb475465167bd739654c281ca661bbb2408aeb1f"
related: []
---

## What happens

A payee exits with the payer confirm signature. If the payer has real code, that exit fails and nobody can challenge the payer exiting the spent deposit. Only the payer's own code could vouch, which the payee cannot make it do. Dormant: one deposit (2019), unexited; one block.

## Evidence

- [startTransactionExitHelper](https://etherscan.io/address/0x0cdd78c34a4305234898864c1daccdbb326a520d#code) recovers each input owner's confirm signature and requires it to match the spend signer.
- [challengeExit](https://etherscan.io/address/0x0cdd78c34a4305234898864c1daccdbb326a520d#code) succeeds only if the exit owner's confirm signature recovers to that owner.
- The [contract](https://etherscan.io/address/0x0cdd78c34a4305234898864c1daccdbb326a520d#code) holds 0.5 ETH, all from deposit 1.

## Reviewer notes

### Mechanism

startTransactionExit calls startTransactionExitHelper (lines 829-857): it recovers each input's confirm signature over sha256(merkleHash, header) and requires it equal to the spend signature's signer (lines 842-848). Under EIP-8151 a payer whose account has real code recovers to zero, so the payee's exit reverts. startDepositExit (lines 719-743) lets the deposit owner exit by a direct call; the only defence against exiting a spent deposit is challengeExit, which requires the exit owner's confirm signature to recover to that owner (lines 974-976), so it fails too and the payer's exit finalizes. The operator can only submit blocks and change the operator (lines 661-669); no proxy, no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: taken back without migrating: a payer's exit of a spent input is challenged with its confirm signature (lines 974-976), so only migrating makes it stick.
- Ruled out: update path: not a proxy; the operator role only submits blocks and changes the operator (lines 661-669).
- Ruled out: ERC-1271: recover (lines 405-417) calls ecrecover only.

### Questions

- Whether the single transaction in plasma block 1 spends deposit 1 is off chain and unknown; if it does not, only the depositor's own exit (a direct call) is at stake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
