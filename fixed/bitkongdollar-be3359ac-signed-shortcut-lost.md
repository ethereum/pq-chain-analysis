---
id: bitkongdollar-be3359ac-signed-shortcut-lost
format: 2
title: BitKong Dollar permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  name: BitKongDollar
  code: verified
  code_url: https://etherscan.io/address/0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a#code
  copies: 2
  family: 4c1fd67e8c73dcb5fb6c3b8d935e88a6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  file: BitKongDollar.sol
  line: 1954
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  file: BitKongDollar.sol
  lines:
  - 1955
  - 1957
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner, whose allowance is then set
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  file: BitKongDollar.sol
  lines:
  - 1635
  - 1637
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  fn: symbol()(string)
  args: []
  is: BKD
  says: the token's symbol is BKD
  for:
  - what
- id: not-paused
  call: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000'
  says: the total supply is 1,000,000 BKD
  for:
  - notes
- id: legacy-1271
  bytecode: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: constructor
  source: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  file: BitKongDollar.sol
  lines:
  - 2043
  - 2048
  has: _mint(msg.sender, 1000000 * 10 ** decimals());
  says: the constructor mints the supply, so the address runs as a token on its own
  for:
  - notes
- id: ecrecover-all-gas
  source: '0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a'
  file: BitKongDollar.sol
  line: 741
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, with no fixed gas amount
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
- who: r-be3359ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitKong Dollar (BKD): permit checks the holder''s ECDSA signature only (reverts on no recovery),
    with no ERC-1271 path; approve sets the same allowance directly and a pause does not stop it. Re-rated from
    LOW to INFORMATIONAL PQ-19 on the same root issue: a holder whose account takes real code loses only permit.
    The token holds $0 at the block (not $233 as the old row said). The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner (BitKongDollar.sol:1954-1957) with no 1271 selector, and approve (1635-1637) sets the same _approve directly; all node checks ok"
  claims: "d562d9fe5547e067be24078d97fa5e04a6a79014933d6705f4b91a403503c519"
related: []
---

## What happens

BitKong Dollar (BKD) is a token whose permit sets an allowance when the holder signs with ECDSA. A holder whose account takes real code can no longer use permit; approve by a direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a#code) recovers the signer with ECDSA and requires it to be the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xbe3359ac36f06311c3adc32cb6c368f41dea8b4a#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 4.8.3 ERC20Permit) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (Solidity ecrecover, all gas forwarded) and requires signer == owner before _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve calls the same _approve for msg.sender with no signature, so the holder keeps the act by a direct call. _approve has no pause guard. At the block the token is not paused and its total supply is 1,000,000 BKD.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the runtime code, and permit only compares the recovered address with owner.
- Ruled out: a closed path: paused() is false at the block, the supply is 1,000,000 BKD, and permit and approve do not pass through the pause guard.
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover, which forwards all gas, so no gas amount is fixed in the code.
- Ruled out: an unused implementation: the address is a standalone token, not a proxy; its constructor grants the roles and mints the supply, and totalSupply() reads 1,000,000 BKD at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
