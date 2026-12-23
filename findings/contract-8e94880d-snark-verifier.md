---
id: contract-8e94880d-snark-verifier
format: 2
title: Game pays its USDC prize against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: A false proof would pay out the pot; only the deployer's own money, which it can withdraw.
category: classical-exposure
pattern: PQ-7
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the USDC and deploy a game whose proof check uses a hash-based verifier.
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: payout
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 63a9059cbb60e01b5f5260018060a01b031660045260245260205f60448180865af1
  says: the code pays with a token transfer
  for:
  - what
  - evidence-1
  - notes
- id: token
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: the code names USDC
  for:
  - what
  - notes
- id: balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  is: "3618363"
  says: the contract holds 3.618363 USDC
  for:
  - what
  - evidence-3
  - notes
- id: withdraw
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: "0x5f1f1fb7"
  is: 0x
  from: "0x0f5a5994774544504d2dba88870a20d8cd37d21d"
  says: the deployer can take the money back with a direct call
  for:
  - what
  - whose
  - justification
  - action
  - evidence-2
  - notes
- id: withdraw-other
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: "0x5f1f1fb7"
  reverts_with: "0x618bbdd5"
  from: "0x1111111111111111111111111111111111111111"
  says: any other account is refused the withdrawal
  for:
  - whose
  - notes
- id: settle-other
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: "0xdd87d51f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xded7c80c"
  from: "0x1111111111111111111111111111111111111111"
  says: no settlement passes at the block, because the stored player's round has lapsed
  for:
  - what
  - notes
- id: player
  storage: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  slot: 5
  is: "0x000000000000000000000000eb9946ae4fb4bab5a38c276e875dfc1fedfbf546"
  says: the stored player is 0xeb9946ae
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settlement is refused to the stored player and to others at the block, as now stated; the proof is verified before the USDC transfer and entry is open."
  claims: "064152f88d8e534e1d48b2ba67cfed4a11a7ae6daaed28e1067d5c7742dff121"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All eight checks pass; the round lapsed at block 25,850,666, so settlement is refused to the stored player too; the proof is verified before the USDC transfer."
  claims: "5e6364c453df3a824e133c55b116d752d44c63cdb7e6d024d2a50d6690d2eea6"
related:
- contract-8e94880d-fixed-signer
---

## What happens

This unverified game holds its deployer's USDC as a prize pot. A player enters with the server's signature, then settles the round with a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof and be paid.

## Evidence

- The [game's code](https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5#code) checks a proof with the BN254 pairing precompile on the path that pays out USDC.
- Its deployer can [withdraw the pot](https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5#code) by a direct call; any other account is refused.
- The [contract](https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5) holds 3.618363 USDC at the block.

## Reviewer notes

### Mechanism

The 14 KB variant of the deployer's USDC game (same deployer 0x0f5a5994 as the escrow 0x0c79f913). Entry (0x39f584cd) needs the fixed server key's signature, which is the related card. Settlement 0xdd87d51f (11 words) answers only the stored player (slot 5), wants a block at most 128 blocks old whose hash matches a calldata word, and verifies a compressed Groth16 proof over BN254 (precompiles 0x05 to 0x08; the verifier is also exposed alone as 0x276fed51 and 0x484a6b5c, which write nothing). A stack-tracking walk of the dispatcher shows 0xdd87d51f is the only function that reaches the pairing call and also writes state; on that path it clears the round (slots 3 to 5) and calls USDC transfer. The verification key is fixed in the code. The deployer withdraws by a direct call (0x5f1f1fb7) and can deploy another game, so the fix is a new deployment: MEDIUM, as for 0x0c79f913.

### Checks

- eth_getCode at block 26,680,000: 13,758 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $4
- The settle path's order (block hash, proof, then payout) comes from the bytecode flow, not from a traced settlement.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 on the lead's ruling that the BN254 verifier goes under its own pattern, as for 0x0c79f913.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): every branch of the settlement was walked: only the stored player gets past the caller check, the proof's pairing call comes before the USDC transfer, and the round is cleared. The rating is that of the confirmed contract-0c79f913-snark-verifier: a new deployment fixes it.
- 2026-12-23: corrected after an independent check of the card: the refused settlement does not single out the caller, because the stored player's round lapsed at block 25,850,666; the caller check was read by walking the code.
