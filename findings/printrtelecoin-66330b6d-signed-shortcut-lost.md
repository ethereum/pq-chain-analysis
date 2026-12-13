---
id: printrtelecoin-66330b6d-signed-shortcut-lost
format: 2
title: RUG token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals stop for holders with real code; approve and transfer by direct call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  name: PrintrTelecoin
  code: verified
  code_url: https://etherscan.io/address/0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d#code
  copies: 10
  family: e9eddf02cf5251d55ab1a80f2b2ddaee
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to use approve or transfer directly instead of signed permits once their account takes real
  code.
evidence_level: source
checks:
- id: token-name
  call: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  fn: symbol()(string)
  args: []
  is: RUG
  says: the token's symbol on chain is RUG
  for:
  - what
- id: permit-ecdsa
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20.sol
  line: 178
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20.sol
  line: 180
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: witness-ecdsa
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20Witness.sol
  line: 328
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the witness permits recover the signer with ecrecover
  for:
  - what
- id: witness-match
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20Witness.sol
  line: 330
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the witness permits revert unless the recovered address is the owner
  for:
  - what
- id: witness-transfer
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20Witness.sol
  line: 147
  has: _update(owner, spender, value);
  says: permitTransferFrom moves the owner's tokens after the signature check
  for:
  - what
- id: approve
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20.sol
  line: 91
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: transfer
  source: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  file: src/telecoin/ERC20.sol
  line: 109
  has: _update(msg.sender, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: tokname
  call: '0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d'
  fn: name()(string)
  is: Rug Coin
  says: the token's name is Rug Coin
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66330b6d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19. Refuter agreed; afterwards I added a name() check and reworded the action
    to tell holders.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: permit, permitWitness and permitTransferFrom recover with ecrecover and require the owner, approve and transfer act for the caller with no signature, and name and symbol read Rug Coin and RUG."
  claims: "afdb0a5617061e6ec49dd9123f85ddf296e49d4c2d281770b7cff2258757bbce"
related: []
---

## What happens

The Rug Coin (RUG) token lets a holder approve a spender or send tokens with an ECDSA signature (permit, permitWitness, permitTransferFrom). A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working. Direct approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0x66330b6df1ad41ba5c71fc04209747c4e1ab1e7d#code) recovers the signer with ecrecover and requires it to equal the owner; approve and transfer act for the caller.

## Reviewer notes

### Mechanism

permit (src/telecoin/ERC20.sol, lines 157-188) hashes an EIP-712 permit, calls ecrecover and reverts unless the recovered address equals owner, then sets allowance[owner][spender]. permitWitness, permitTransferFrom and permitWitnessCall (src/telecoin/ERC20Witness.sol) all reach _validatePermitWitnessSignature (lines 303-333), which does the same ecrecover and owner comparison; permitTransferFrom then moves the owner's tokens to the spender. No path asks the owner through ERC-1271. The same acts are open by direct call: approve (line 91) sets the caller's allowance and transfer (line 109) moves the caller's tokens. The pool restriction in Printed._update applies equally to signed and direct transfers. The code forwards all gas to ecrecover, so no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the verified source has no isValidSignature call and no code-length check.
- Ruled out: a proxy or admin: the tool read upgradeable no and no admin; the contract holds no ETH or priced tokens itself; balances are holders' own.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: copies: nine other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
