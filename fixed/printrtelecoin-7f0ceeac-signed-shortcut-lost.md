---
id: printrtelecoin-7f0ceeac-signed-shortcut-lost
format: 2
title: ARCHIVE token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for holders whose accounts take real code; approve and transfer by
  direct call stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  name: PrintrTelecoin
  project: printr
  code: verified
  code_url: https://etherscan.io/address/0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777#code
  copies: 39
  family: bdeda568067692554dcc8d1ad6003521
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders that signed permits stop once their accounts take real code, and to use approve and transfer
  directly.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20.sol
  line: 178
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20.sol
  line: 180
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20.sol
  line: 184
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the holder's own allowance
  for:
  - evidence-1
  - what
  - whose
- id: witness-ecdsa
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20Witness.sol
  line: 328
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the witness permits recover the signer with ecrecover
  for:
  - evidence-2
  - what
- id: witness-owner
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20Witness.sol
  line: 330
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the witness permits revert unless the recovered address is the owner
  for:
  - evidence-2
  - justification
  - what
- id: witness-transfer
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20Witness.sol
  line: 147
  has: _update(owner, spender, value);
  says: permitTransferFrom moves the signing holder's tokens
  for:
  - evidence-2
  - what
  - whose
- id: approve
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20.sol
  line: 91
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  file: src/telecoin/ERC20.sol
  line: 109
  has: _update(msg.sender, to, value);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - notes
- id: supply
  call: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at the block
  for:
  - notes
- id: team
  call: '0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777'
  fn: contractURI()(string)
  is: https://cdn.printr.money/t/0x2a5471513bc7f6ebe993dbd910bcb909156c128485c345a4a95005836157af53/media/icon
  says: the token's own metadata URL is on Printr's domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f0ceeac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ARCHIVE token (PrintrTelecoin, verified): permit, permitWitness, permitTransferFrom and permitWitnessCall
    accept only an ecrecover match against the owner, no ERC-1271; direct approve and transfer stay open. PQ-19,
    INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:178-184) and permitTransferFrom/witness (ERC20Witness.sol:147,328-330) require ecrecover == owner; approve (:91) and transfer (:109) need no signature; name() is ARCHIVE"
  claims: "c680e9b6d0644b6e73968b3639e7939dfdbf8524dfdf3bdb7586a6d5a2f133a9"
related: []
---

## What happens

The ARCHIVE token lets a holder set an allowance or send tokens with an ECDSA signature (permit and its witness forms). Once a holder's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working, and direct approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777#code) recovers the signer with ecrecover and requires it to equal the owner before setting the allowance.
- [permitWitness and permitTransferFrom](https://etherscan.io/address/0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777#code) check the owner the same way, with ecrecover only.
- [approve and transfer](https://etherscan.io/address/0x7f0ceeacecd07ccc42f50a2228fcc650a0b77777#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 157-188) builds the EIP-712 hash, recovers the signer with ecrecover (line 178), reverts unless it equals owner (line 180) and sets allowance[owner][spender] (line 184). permitWitness, permitTransferFrom and permitWitnessCall (ERC20Witness.sol) all go through _validatePermitWitnessSignature, which recovers with ecrecover (line 328) and reverts unless the result equals owner (line 330); permitTransferFrom then moves the owner's tokens (line 147). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so all these paths revert for that owner. approve (line 91) and transfer (line 109) act for msg.sender with no signature, so the same allowance or transfer stays open by a direct call. The contract is not upgradeable and has no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999; 39 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code holds no isValidSignature selector (check no-1271), and both recoveries compare ecrecover's result with owner only.
- Ruled out: a lock: approve, transfer and transferFrom need no signature, so nothing is locked for a holder that moves to real code.
- Ruled out: a break with nobody migrating: the recoveries call ecrecover with all gas (Solidity built-in), no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused implementation: the address is not a proxy and was called in 8 transactions in the 90 days to the block (dossier use); totalSupply is 1e27 at the block (check supply).
- Ruled out: the 38 other addresses running this code are other tokens with their own holders; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
