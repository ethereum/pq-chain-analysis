---
id: printrtelecoin-8b736d5f-signed-shortcut-lost
format: 2
title: PrintrTelecoin permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  name: PrintrTelecoin
  code: verified
  code_url: https://etherscan.io/address/0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317#code
  copies: 3
  family: 873f8c14f234aa5a640b1209115b44ab
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  is: contract
  bytes: 15542
  says: the address runs its own 15,542 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  file: src/telecoin/ERC20.sol
  line: 157
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  file: src/telecoin/ERC20.sol
  line: 178
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  file: src/telecoin/ERC20.sol
  line: 180
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  file: src/telecoin/ERC20.sol
  line: 184
  has: allowance[recoveredAddress][spender] = value;
  says: permit writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  file: src/telecoin/ERC20.sol
  line: 87
  has: function approve(
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: no-1271
  bytecode: '0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b736d5f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a permit signed before the account takes real code but submitted after it still reverts,
    because ecrecover runs when permit executes (ERC20.sol line 178), so only a permit already submitted, or an
    approve, before the move survives; and the signing key is the holder''s own, so the team''s line should be to
    tell holders to have the allowance set (approve, or submit the permit) before their account takes real code.
    (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrintrTelecoin carries an EIP-2612 permit: permit (src/telecoin/ERC20.sol line 157) hashes the
    Permit struct with the owner nonce (line 174), recovers with ecrecover (line 178) and reverts ERC2612InvalidSigner
    unless the recovered address equals the owner (line 180), then writes the allowance (line 184); approve (line
    87) writes msg.sender''s own allowance. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes
    real code loses permit, and approve keeps working, so nothing is locked. The refuter agreed on the mechanism
    and objected that ''sign permits before moving'' implies a pre-signed permit survives; I reworded the action
    to execute the permit or approve before the move. Its checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the owner argument (ERC20.sol:178,180), approve is direct (87), and a live permit reverts ERC2612InvalidSigner."
  claims: "6cd47ea08bd6a0ab931fb09024a025b55f41ef65e4f758875a207788ffbd2d59"
related: []
---

## What happens

PrintrTelecoin sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ecrecover and requires it to equal the owner in the call, then writes the allowance. A holder whose account takes real code loses permit; approve and a delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317#code) recovers the signature with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x8b736d5f70188f6ddb11b87d7e7fb25aaaac7317#code) sets the same allowance from msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (src/telecoin/ERC20.sol line 157) hashes the Permit struct with the owner nonce (line 174) and the domain separator (line 176), recovers with ecrecover (line 178) and reverts unless the recovered address equals the owner (line 180), then writes the allowance (line 184). approve (line 87) writes msg.sender's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: An ERC-1271 path: the code has no isValidSignature selector.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
