---
id: contract-e3b8b5a8-rotate-signer-before-migrating
format: 2
title: Game reward claims stop if the score signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the score signer moves to real code; the owner can replace that key with setScoreSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  code: bytecode
  code_url: https://etherscan.io/address/0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d8d5190ec36a5a971b10b701f3e61c618f9ff59'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the score signer with setScoreSigner from the owner account before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature with a staticcall to address 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ethmsg
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped as an Ethereum signed message
  for:
  - what
- id: compare
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 5b6004546001600160a01b0390811691161499
  says: the recovered address is compared with the address in slot 4
  for:
  - evidence-1
  - justification
  - what
- id: claim-verify
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 5b6106ca3385858585610922565b6107065760405162461bcd60e51b815260206004820152600d60248201526c426164207369676e6174757265
  says: claimReward calls the verifier with the caller and reverts with 'Bad signature' when it fails
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  slot: '0x4'
  is: '0x000000000000000000000000f7ca2e4e520b4c041cd63579dcea7c3c76deb1ca'
  says: slot 4 holds the score signer
  for:
  - evidence-1
- id: signer
  call: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  fn: scoreSigner()(address)
  is: '0xf7cA2E4e520B4C041CD63579DcEa7c3c76deB1cA'
  says: the score signer is 0xf7ca2e4e
  for:
  - what
- id: signer-code
  code: '0xf7ca2e4e520b4c041cd63579dcea7c3c76deb1ca'
  is: empty
  says: the score signer has no code at the block
  for:
  - what
- id: no1271
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: setter
  selector: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  fn: setScoreSigner(address)
  says: the code has setScoreSigner
  for:
  - action
- id: setter-store
  bytecode: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  has: 5b61033f6107e0565b600454
  says: setScoreSigner first runs the owner check, then works on slot 4
  for:
  - action
- id: setter-gated
  call: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  data: '0x1dc9c209000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: setScoreSigner refuses a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner-ok
  call: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  data: '0x1dc9c209000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4d8d5190ec36a5a971b10b701f3e61c618f9ff59'
  is: 0x
  says: setScoreSigner runs when the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  fn: owner()(address)
  is: '0x4D8d5190ec36a5A971B10b701F3e61C618F9ff59'
  says: the owner is 0x4d8d5190
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x4d8d5190ec36a5a971b10b701f3e61c618f9ff59'
  min: 55
  says: the owner account has sent at least 55 transactions
  for:
  - action
  - evidence-2
- id: payout-token
  call: '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  fn: payoutToken()(address)
  is: '0x0E915Ed76aed7e356Dd36124Fe196591eB80B702'
  says: the payout token is 0x0e915ed7
  for:
  - what
- id: payout-bal
  call: '0x0e915ed76aed7e356dd36124fe196591eb80b702'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f'
  is: '0'
  says: the contract holds none of its payout token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3b8b5a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified game: claimReward pays only on an ECDSA signature recovering to scoreSigner (no code);
    the live owner replaces it with setScoreSigner. Dormant (no payout tokens held) until refilled. Candidate on
    bytecode. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via ecrecover and compares to slot 4 scoreSigner with no ERC-1271; setScoreSigner is owner-gated and runs from the live owner (nonce 55); all checks pass"
  claims: "77226d9089c4d586b863bae6a9ecb254f9f90cbec6481fb3f35b33809995fd53"
related: []
---

## What happens

This game pays a player's reward only when the stored score signer has signed the score with ECDSA; it never asks the signer's code. If that account takes real code, claims fail; an EIP-7702 delegation keeps working. It holds none of its payout token at this time.

## Evidence

- The [contract code](https://etherscan.io/address/0xe3b8b5a8f9cb7dcd9e4145321ccaeb0792fd373f#code) recovers the claim signature with ECDSA and requires it to match the stored score signer, else reverts.
- Its [owner](https://etherscan.io/address/0x4d8d5190ec36a5a971b10b701f3e61c618f9ff59), an account that has sent transactions, alone can set a new score signer.

## Reviewer notes

### Mechanism

Unverified code built on OpenZeppelin 5 (Ownable, ReentrancyGuard, SafeERC20, ECDSA). startGame takes the fee in USDC from the caller to the treasury and marks the caller's game active. claimReward(score, claimId, signature) requires an active game and an unused claimId, then calls the verifier: it hashes 0x1900, this address, the caller, the score and the claimId, wraps it as an eth_sign message, recovers the signature with ECDSA (staticcall to address 1 with all remaining gas) and compares the result with slot 4, scoreSigner; a mismatch reverts with 'Bad signature'. On success it marks the claimId used, ends the game and transfers score times 1e18 of the payout token to the caller. setScoreSigner (selector 0x1dc9c209) runs the owner check (slot 0 equal to the caller, else OwnableUnauthorizedAccount) and writes slot 4. At the block the score signer is 0xf7ca2e4e..., an account with no code and no transactions, and the owner 0x4d8d5190... has sent 55 transactions and holds an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas; the dossier lists no replay.
- Ruled out: a signature another party relied on before the check: claimReward checks the signature in the same call that pays.
- Ruled out: a direct path for players: the only payout without a signature is the owner's withdrawPayoutTokens, which the owner alone calls.
- Ruled out: an unused address: it is not a proxy implementation; it holds its own owner, signer, treasury and fee settings, though it got no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
