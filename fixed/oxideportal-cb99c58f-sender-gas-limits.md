---
id: oxideportal-cb99c58f-sender-gas-limits
format: 2
title: OxidePortal claims sent with tight gas limits can run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real claim had 2,466 gas spare, below the 3,100 EIP-8151 can add; the code fixes no gas amount,
  the sender does.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  name: OxidePortal
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code
  copies: 3
  family: 30acf8f4fa7c18bb19e5ed020a2a130b
value:
  usd: 44873
  basis: held
activity:
  txs_90d: 906
impact: liveness
action: The prover's sender should widen its tip-claim gas margin to cover EIP-8151's recovery cost before activation.
evidence_level: source
checks:
- id: tx
  tx: '0x70f288afc756ae2c116898a2d205c80e21c59a546fd905ef8fb00f35dc46abe2'
  to: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  ok: true
  says: a direct claimProverTips call with one claim, limit 166,148, 163,682 used; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0xd05d6cf1f29c095da1b88493413a313a6e1baf1b'
  is: empty
  says: the claim's sender is a plain account that sets its own gas limit
  for:
  - action
- id: sendnonce
  nonce: '0xd05d6cf1f29c095da1b88493413a313a6e1baf1b'
  is: 1437
  says: the claim's sender has nonce 1437 at the block
  for:
  - notes
- id: sel
  bytecode: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  has: 1874e9b2
  says: the portal's code holds the claimProverTips selector the claim called
  for:
  - notes
- id: tips-pay
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 385
  has: UNDERLYING.safeTransfer(msg.sender, totalTip);
  says: claimProverTips pays the tips to its caller
  for:
  - action
  - what
- id: tip-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 410
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: each prover tip claim checks the withdrawal's TEE signature
  for:
  - what
- id: w-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 148
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: withdraw checks the withdrawal's TEE signature
  for:
  - action
  - what
- id: nr-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 241
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenNotes recovers a TEE signature with ECDSA
  for:
  - what
- id: nd-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 292
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenDeposits recovers a TEE signature with ECDSA
  for:
  - what
- id: ud-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 365
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: refundUnprocessedDeposit's check recovers a TEE signature with ECDSA
  for:
  - what
- id: sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  lines:
  - 469
  - 470
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: the withdrawal signature check recovers the TEE signer with ECDSA
  for:
  - evidence-2
  - what
- id: reg
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 426
  has: require(TEE_REGISTRY.isTeeRegistered(_tee), Errors.OxidePortal__UnregisteredTEE());
  says: the recovered address must be a TEE registered in the registry
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: node_modules/@aztec-foundation/l1-artifacts/l1-contracts/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
  - justification
  - what
- id: ecgas
  bytecode: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  has: 90526080810186905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 25
  has: contract OxidePortal is Caps, ReentrancyGuardTransient, IOxidePortal {
  says: the portal's reentrancy guard uses transient storage
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
- id: rp-today
  replay: '0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11'
  run: today
  ok: true
  says: the family's only replay succeeds as sent today
  for:
  - notes
- id: rp-8151
  replay: '0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11'
  run: eip8151
  ok: true
  says: the same transaction also succeeds under EIP-8151 alone
  for:
  - notes
- id: rp-code
  replay: '0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11'
  run: eip8151_signer_code
  ok: false
  says: it fails only when the TEE signer is given real code
  for:
  - notes
- id: team
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: 'src/core/interfaces/IOxidePortal.sol'
  line: 2
  has: '// Copyright 2025 Aztec Labs.'
  says: 'the portal''s own interface is copyright Aztec Labs'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb99c58f, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the claim sender (0xd05d…af1b) already sets each claim''s limit from that claim''s gas
    use: all 24 tip claims from block 26,340,000 to the pinned block have limit = used + 2,466/2,467 (about 1.5%).
    Advice to ''re-estimate'' is what it already does, and does not stop a claim estimated before activation and
    included after it. The action should say: the prover''s sender should raise its margin above 3,100 gas (more
    than about 2%) before activation.; action: naming withdraw senders is unsupported (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: OxidePortal (3 copies): claimProverTips recovers one registered TEE key by ECDSA with all remaining
    gas. Tip claim 0x70f2...abe2 (one cold recovery; ProverSubsidy checks no signature) left 2,466 of its 166,148
    limit, below the 3,100 surcharge, so it would run out and revert whole (the tip stays claimable). The prover''s
    sender sets limits at gas used + ~2,466 on every claim seen. LOW PQ-18, liveness, candidate (no replay). Refuter
    objected only to the action (re-estimating does not help a fixed margin; withdrawals have ample margin); the
    reader rewrote it to widen the tip-claim margin before activation and resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team aztec: IOxidePortal.sol line 2 of the verified source reads \"// Copyright 2025 Aztec Labs.\"; the card's other checks still hold on the node."
  claims: "198dcfa631cc807608f8e5b0ad05ff270e3dd6257550b241233624bdaddd2aa6"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 2 of src/core/interfaces/IOxidePortal.sol in the verified source reads \"// Copyright 2025 Aztec Labs.\"; t"
  claims: "04d93768b5d565a7fb96ff5a0c9726290addd2b78aca5ae4157d36cb13e04dea"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aztec: IOxidePortal.sol:2 reads \"// Copyright 2025 Aztec Labs.\"; 16 checks and the header facts hold on the node, 4 replays or refs not re-run here"
  claims: "a26d53c15139ad434fe058d81735a4aeca0048b0e600ff33b42b82776927982c"
related: []
---

## What happens

OxidePortal checks a registered TEE key's ECDSA signature on withdrawals, refunds and prover tip claims, recovering it with all remaining gas. A real tip claim left 2,466 gas of its limit unused. EIP-8151 adds up to 3,100 to recover an untouched signer, so a limit set this tight runs out.

## Evidence

- A [real tip claim](https://etherscan.io/tx/0x70f288afc756ae2c116898a2d205c80e21c59a546fd905ef8fb00f35dc46abe2) used 163,682 of its 166,148 gas limit, below the 3,100 more EIP-8151 can charge.
- [OxidePortal](https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code) recovers each TEE signature with ECDSA and all remaining gas; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

withdraw (OxidePortal.sol line 148), refundFrozenNotes (241), refundFrozenDeposits (292), refundUnprocessedDeposit (365) and claimProverTips (via _consumeWithdrawProverClaim, line 410) recover a TEE signature with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 148) and require TEE_REGISTRY.isTeeRegistered (line 426). The compiled recovery is a STATICCALL to address 1 with GAS. Tx 0x70f288afc756ae2c116898a2d205c80e21c59a546fd905ef8fb00f35dc46abe2 (block 26,389,685) is a direct claimProverTips call to this portal from 0xd05d6cf1f29c095da1b88493413a313a6e1baf1b (no code), with one claim carrying one 65-byte TEE signature, an empty access list and limit 166,148; it used 163,682, leaving at most 2,466 (the portal's reentrancy guard is transient, so it earns no refund there). The recovered TEE address is not the sender and is not in the access list. Under EIP-8151 a successful recovery of a cold address costs 3,100 more, so this transaction as sent would run out. No replay of it is in the dossier; the family's only replay passes under EIP-8151.

### Checks

- Team: line 2 of src/core/interfaces/IOxidePortal.sol in the verified source reads "// Copyright 2025 Aztec Labs."; the contract is in Aztec Labs' repository aztec-labs-eng/oxide (l1-contracts/src/core/OxidePortal.sol at 2719c207).
- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL forwards all remaining gas, so this is not a fixed-gas card.
- Ruled out: the family's only replay, 0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11 (the same sender calling 0x5ece3b4ebe7137b1b6f92406de17d9816d585c1c, which reaches this portal), succeeds under EIP-8151 alone; it fails only with code at the signer, which is the TEE key notice.
- Ruled out: the TEE key notice on this address is the separate rotate-signer-before-migrating card (PQ-17); the reader links the two.
- Ruled out: the old card's statement that 0x70f288afc756ae2c116898a2d205c80e21c59a546fd905ef8fb00f35dc46abe2 was replayed with more gas: no replay of it is in this dossier, so nothing here cites one.

### Questions

- No replay of 0x70f288afc756ae2c116898a2d205c80e21c59a546fd905ef8fb00f35dc46abe2 (block 26,389,685) is in this dossier: scan.families.30acf8f4fa7c18bb19e5ed020a2a130b.replays holds only 0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11, which passes under EIP-8151. If the study holds its today, eip8151 and eip8151_more_gas runs, please copy them in; until then that it fails rests on 2,466 spare against 3,100 more, and that more gas fixes it on the code forwarding all gas. The runs would also show whether ProverSubsidy 0x2664c45cb6d85ae979f455067675cf9b8bbdded7 (paySubsidy, called at the end) checks any signature in that transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
