---
id: printrtelecoin-0c6dbf40-signed-shortcut-lost
format: 2
title: stable token permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signed permits, transfers and calls stop for holders with real code; direct approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  name: PrintrTelecoin
  code: verified
  code_url: https://etherscan.io/address/0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a#code
  copies: 2
  family: 3b23c5eec806731cb4e6ffcac72fccae
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and transfer directly, not permit or permitTransferFrom, once their account
  takes real code.
evidence_level: source
checks:
- id: tokname
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  fn: name()(string)
  is: stable taco v2
  says: the token's name is stable taco v2
  for:
  - what
- id: symbol
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  fn: symbol()(string)
  is: stable
  says: the token's symbol is stable
  for:
  - what
- id: cname
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/PrintrMainTelecoin.sol
  line: 16
  has: contract PrintrTelecoin is
  says: the verified contract is PrintrTelecoin
  for:
  - name
- id: permit-ecdsa
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20.sol
  line: 178
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
- id: permit-match
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20.sol
  line: 180
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: witness-ecdsa
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20Witness.sol
  line: 328
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the witness permits recover the signer with ecrecover
  for:
  - evidence-1
- id: witness-match
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20Witness.sol
  line: 330
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the witness permits revert unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: witness-transfer
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20Witness.sol
  line: 147
  has: _update(owner, spender, value);
  says: permitTransferFrom moves the owner's tokens after the signature check
  for:
  - action
  - what
- id: witness-call-permit
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20Witness.sol
  line: 206
  has: permitWitness(owner, spender, value, deadline, witness, WITNESS_CALL_TYPESTRING, v, r, s);
  says: permitWitnessCall first checks a witness permit signed by the owner
  for:
  - notes
- id: witness-call
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20Witness.sol
  line: 212
  has: '(bool success, bytes memory returnData) = call.target.call{ value: msg.value }(callData);'
  says: permitWitnessCall then calls the target named in the signed message
  for:
  - what
- id: permit-ok
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cc90b9928c374f1e468e17a204acc06ee47b892bd7119d62f97b3fb4b348608a84d1c39bf6e70289170e668befeb9315953194f60d874df2942a2398e34d30ef0'
  is: 0x
  says: a permit signed with ECDSA by the owner's key succeeds
  for:
  - notes
- id: permit-bad
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cc90b9928c374f1e468e17a204acc06ee47b892bd7119d62f97b3fb4b348608a84d1c39bf6e70289170e668befeb9315953194f60d874df2942a2398e34d30ef0'
  reverts_with: '0x4b800e46000000000000000000000000b40985c26b0782b11e7abcd5c7954212314da073000000000000000000000000000000000000000000000000000000000000beee'
  says: permit recovers the signer and reverts, naming the recovered address, when it is not the owner
  for:
  - what
- id: transfer-bad
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  data: '0x211be91f000000000000000000000000000000000000000000000000000000000000beee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cc90b9928c374f1e468e17a204acc06ee47b892bd7119d62f97b3fb4b348608a84d1c39bf6e70289170e668befeb9315953194f60d874df2942a2398e34d30ef0'
  reverts_with: '0x4b800e460000000000000000000000006b2f4e28133ac85e5a1b04f33124e234dbd6a6e2000000000000000000000000000000000000000000000000000000000000beee'
  says: permitTransferFrom recovers the signer and reverts when it is not the owner
  for:
  - what
- id: witness-bad
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  data: '0x13e06dce000000000000000000000000000000000000000000000000000000000000beee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000001cc90b9928c374f1e468e17a204acc06ee47b892bd7119d62f97b3fb4b348608a84d1c39bf6e70289170e668befeb9315953194f60d874df2942a2398e34d30ef0'
  reverts_with: '0x4b800e46000000000000000000000000028a10066cc6206aeb63b5b2d0ed6e397d950538000000000000000000000000000000000000000000000000000000000000beee'
  says: permitWitness recovers the signer and reverts when it is not the owner
  for:
  - what
- id: call-bad
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  data: '0x86e11823000000000000000000000000000000000000000000000000000000000000beee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001cc90b9928c374f1e468e17a204acc06ee47b892bd7119d62f97b3fb4b348608a84d1c39bf6e70289170e668befeb9315953194f60d874df2942a2398e34d30ef0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000004676f2829000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000beee'
  reverts_with: '0x4b800e4600000000000000000000000072478c7b1f70a70595a014c2350f2ed578b3eee5000000000000000000000000000000000000000000000000000000000000beee'
  says: permitWitnessCall recovers the signer and reverts before its call when it is not the owner
  for:
  - what
- id: sel-witness2
  selector: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  fn: permitWitness(address,address,uint256,uint256,bytes32,string,uint8,bytes32,bytes32)
  says: the second permitWitness overload is in the code
  for:
  - notes
- id: no1271
  bytecode: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector isValidSignature(bytes32,bytes) is not in the code
  for:
  - what
- id: no1271legacy
  bytecode: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - what
- id: approve
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20.sol
  line: 91
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  file: src/telecoin/ERC20.sol
  line: 109
  has: _update(msg.sender, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27
  for:
  - what
- id: holder-bal
  call: '0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c843012b347664caf84b907053754208a933fee'
  is: '1000000000000000000000000000'
  says: one address holds the whole supply
  for:
  - what
- id: holder-code
  code: '0x8c843012b347664caf84b907053754208a933fee'
  is: contract
  bytes: 2228
  says: that holder is a contract, which cannot produce an ECDSA signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c6dbf40, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit, permitWitness, permitTransferFrom and permitWitnessCall;
    direct approve and transfer stay open. The refuter''s objections were resolved: the code is verified now (live
    read), and the card names every signed function.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2dd259bdd1d019d8027b8db44435f41417e1379e9e8debaebe992c1d840b9d56"
related: []
---

## What happens

The stable token accepts a holder's ECDSA-signed permits, transfers and approve-and-call, and asks no account with real code. Such holders lose these; an EIP-7702 delegation keeps working; direct approve and transfer stay open. It is dormant: a contract, which cannot sign, holds all the supply.

## Evidence

- [permit](https://etherscan.io/address/0x0c6dbf40de35241fc1f90656c6c5b62f5a1c5f2a#code) and the witness permits recover the signer with ecrecover and require the owner; approve and transfer act for the caller.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 157-188) recovers the EIP-712 signer with ecrecover and reverts with ERC2612InvalidSigner unless it equals owner, then sets the allowance. permitWitness (both overloads), permitTransferFrom and permitWitnessCall (ERC20Witness.sol) reach _validatePermitWitnessSignature (lines 303-333), the same ecrecover and owner comparison; permitTransferFrom then moves the owner's tokens (line 147) and permitWitnessCall sets the allowance and calls the signed target with the owner as first parameter (lines 165-226). Simulated calls at the block: a valid permit succeeds; each signed function with a signature for another owner reverts with ERC2612InvalidSigner. No isValidSignature or code-length branch is in the source or code. approve (line 91) and transfer (line 109) act for the caller. The whole supply of 1e27 sits at 0x8c843012b347664caf84b907053754208a933fee, a 2,228-byte contract; the dossier shows no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (both STATICCALLs pass GAS).
- Ruled out: an ERC-1271 path: no isValidSignature in the source; neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a proxy or admin: the tool read upgradeable no and no admin; the address holds no ETH and none of its own token.
- Ruled out: the copy of this family: one other address runs related code; this card covers this address only.

### Questions

- permitWitnessCall approves a spender and calls a target for the holder in one signed step; no check shows a direct way for a holder whose account takes real code to make the same call to that target. What can such a holder use instead?
- Who controls the contract 0x8c843012b347664caf84b907053754208a933fee that holds the supply, and when it releases tokens to holders, is not established, so whose money is at stake is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
