---
id: berryinu-ae561dc5-signed-shortcut-lost
format: 2
title: BerryINU holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  name: BerryINU
  code: verified
  code_url: https://etherscan.io/address/0xae561dc54ed96c3d55103beb17e181a44db958c0#code
  copies: 2
  family: 256cc44797fb42eb3e9c843a6b0c09ba
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  file: BerryINU.sol
  line: 1090
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  file: BerryINU.sol
  line: 1105
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  file: BerryINU.sol
  line: 1106
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  file: BerryINU.sol
  line: 792
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-builtin
  source: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  file: BerryINU.sol
  line: 282
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover builtin, which forwards all gas
  for:
  - notes
- id: no-proxy
  storage: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: totalSupply()(uint256)
  is: '200000000000000000000000000'
  says: the token has a supply of 200,000,000 tokens at this address
  for:
  - notes
- id: symbol
  call: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: symbol()(string)
  is: BRRY
  says: the token's symbol is BRRY
  for:
  - notes
- id: name
  call: '0xae561dc54ed96c3d55103beb17e181a44db958c0'
  fn: name()(string)
  is: Berry INU
  says: the token's name is Berry INU
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ae561dc5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BerryINU (Berry INU, BRRY token, verified source): permit recovers the signer with ECDSA and requires
    it to equal the holder, while approve sets the caller''s own allowance directly; under EIP-8151 permit stops
    for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL
    (re-rated from the old LOW): nothing is locked, the contract holds $0, supply is 200,000,000 at this address,
    it is not a proxy, and neither ERC-1271 selector is in the code. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BerryINU's permit recovers the holder with ECDSA and requires it to equal the owner, with direct approve beside it; supply is 200M and neither ERC-1271 selector is in the code."
  claims: "532923a51a8b1205282cdd0ccece1c856ec12161bbc0b7893121dadc65062076"
related: []
---

## What happens

The BerryINU token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xae561dc54ed96c3d55103beb17e181a44db958c0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xae561dc54ed96c3d55103beb17e181a44db958c0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BerryINU.sol, lines 1090-1109) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer through ECDSA.recover (line 1105; the library's ecrecover builtin is at line 282), requires the recovered address to equal the owner (line 1106), and calls _approve(owner, spender, value). approve (lines 792-796) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns no address for an account with real code, and ECDSA treats address(0) as an invalid signature, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no branch that asks the holder's account (lines 1090-1109).
- Ruled out: another signed function left out: the source recovers a signature only in permit and the ECDSA library it calls; increaseAllowance and decreaseAllowance are direct calls of the caller.
- Ruled out: something failing with nobody migrating: the recovery is Solidity's ecrecover builtin (line 282), which forwards all gas, and the code has no fixed-gas call; no function fails under EIP-8151 alone.
- Ruled out: a later on-chain recheck: permit checks and uses the signature in the same call; no stored signature is checked elsewhere.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: the path already closed: permit is present in the runtime code and has no pause, owner or allowlist guard in its body (lines 1090-1109).
- Ruled out: an unused or duplicate address: this address has its own code (3,966 bytes), a supply of 200,000,000 tokens, name Berry INU and symbol BRRY; the other address the row records running this code is not judged on this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
