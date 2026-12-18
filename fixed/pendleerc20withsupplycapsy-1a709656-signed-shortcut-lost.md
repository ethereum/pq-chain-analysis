---
id: pendleerc20withsupplycapsy-1a709656-signed-shortcut-lost
format: 2
title: SY-ENA holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  name: PendleERC20WithSupplyCapSY
  code: verified
  code_url: https://etherscan.io/address/0x1a7096563c94029dfd55e625a19f099726ac4f3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve spenders by a direct call once their accounts take real code; their permit signatures
  stop counting.
evidence_level: source
checks:
- id: recover
  source: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: paused
  call: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: redeem-burn
  source: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 72
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares
  for:
  - whose
- id: redeem-out
  source: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/PendleERC20SY.sol
  line: 23
  has: _transferOut(yieldToken, receiver, amountSharesToRedeem);
  says: redeem pays out the underlying token one for one
  for:
  - what
  - whose
- id: ena-held
  call: '0x57e114b691db790c35207b2e685d4a43181e6061'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  is: '25434342248154100037746'
  says: the contract holds 25,434.34 ENA
  for:
  - whose
- id: supply
  call: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  fn: totalSupply()(uint256)
  is: '25434342248154100037746'
  says: the SY shares holders own equal the ENA held
  for:
  - whose
- id: lastuse
  tx: '0x9524e53bb5e2dceb625e55cbf211f6a3adec634309591b260f706734960cb247'
  to: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  ok: true
  says: a holder's transaction to the token succeeded at block 26,305,442
  for:
  - evidence-2
- id: lastlog
  logs: '0x1a7096563c94029dfd55e625a19f099726ac4f3f'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26305442
  to: 26305442
  count: 1
  has: 0000000000000000000000009cde2b9d159036d49a9cb98d0560efc928c139d0
  says: that transaction set an allowance for its sender
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a709656, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: SY-ENA permit is ECDSA-only and unpaused, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e7718712f09980245e5abb2dbff05cf86897e853760144609653411f0f9259b1"
related: []
---

## What happens

SY-ENA wraps ENA one for one and lets a holder set an allowance by a signed permit or by calling approve. Permit is open: it has no pause guard and the token is not paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1a7096563c94029dfd55e625a19f099726ac4f3f#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- A holder set an allowance by calling the token directly in [this transaction](https://etherscan.io/tx/0x9524e53bb5e2dceb625e55cbf211f6a3adec634309591b260f706734960cb247).

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 49), requires it to equal owner (line 50) and calls _approve. Under EIP-8151 the recovery fails for an owner whose account has real code, so permit reverts for that owner. approve (PendleERC20.sol, line 129) sets the same allowance for msg.sender without a signature. Pausing only blocks transfers (_beforeTokenTransfer whenNotPaused, SYBase.sol line 170), not permit, and paused() is false at the block. The contract holds 25,434.34 ENA, equal to the SY supply; redeem burns the caller's shares and sends ENA out (SYBase.sol line 72, PendleERC20SY.sol line 23).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the runtime code and permit has none (lines 49-50).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all gas.
- Ruled out: a rated issue: no other party holds a permit signature that the contract checks later; a permit is used at once, and the holder keeps approve.
- Ruled out: a closed path: paused() is false and permit has no pause guard; the code hash read matches the dossier's 0x5b196df7...

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
