---
id: erc20token-9e935866-signed-shortcut-lost
format: 2
title: RROUTE holders whose accounts take real code lose permit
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
  address: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x9e935866357f52739ecaaa222eb63016e75a4393#code
  copies: 2
  family: 78e0c2ffbb8144b26801454507e11085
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
  bytecode: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  file: ERC20Token.sol
  line: 2119
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  file: ERC20Token.sol
  line: 2134
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  file: ERC20Token.sol
  line: 2135
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  file: ERC20Token.sol
  line: 1545
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  file: ERC20Token.sol
  lines:
  - 254
  - 258
  has: _approve(owner, spender, amount);
  says: approve writes the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call from any account succeeds without a signature
  for:
  - action
  - evidence-2
- id: supply
  call: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: totalSupply()(uint256)
  is: 646998062067900000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: symbol()(string)
  is: RROUTE
  says: the token's symbol is RROUTE
  for:
  - evidence-3
  - what
- id: holder
  call: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1b64005b11350a94c4d069eff4215592d98f2e2'
  is: 643000000000000000000
  says: one account holds 643 RROUTE at the block
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x9e935866357f52739ecaaa222eb63016e75a4393'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address runs its own code'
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
- who: r-9e935866, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs the RROUTE ERC-20 token: permit recovers the signer with ECDSA and requires
    it to equal the named owner (source lines 2119, 2134-2135), with no ERC-1271 selector in the runtime code; approve
    sets the caller''s own allowance with no signature. A holder whose account takes real code loses permit; an
    EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The
    token is in use at the block: total supply 646.9980620679 RROUTE, one account holds 643. The fix is a notice:
    use approve directly once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts directly, supply is 646.998 RROUTE with one account holding 643."
  claims: "3f2e930c5c446700618eee72753aa85e4f05f5fbc4ec4af1a9e31b404f935173"
related: []
---

## What happens

The RROUTE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. One account holds 643 RROUTE of the 646.9980620679 RROUTE in supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0x9e935866357f52739ecaaa222eb63016e75a4393#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9e935866357f52739ecaaa222eb63016e75a4393#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x9e935866357f52739ecaaa222eb63016e75a4393#code) has 646.9980620679 RROUTE in supply at the block; one account holds 643 RROUTE.

## Reviewer notes

### Mechanism

permit (ERC20Token.sol, lines 2119-2138) builds the EIP-712 digest and recovers the signer with ECDSA.recover (line 2134); require(signer == owner) (line 2135) must hold before _approve(owner, spender, value) sets the allowance (line 2137). The ECDSA library calls the ecrecover precompile (line 1545), with no fixed gas amount in the code. approve (lines 254-258) sets the allowance of _msgSender() directly, with no signature. No function calls the holder's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts; an EIP-7702 delegation still recovers. The token has a live supply and one holder, so it is in use here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: the source has no other call to ECDSA.recover; permit is the only signed function.
- Ruled out: fixed gas or a tight gas limit: the recovery is the Solidity ecrecover call at line 1545 with all gas, not a fixed-gas call; the dossier lists no replay of this address, so no sender-gas-limits finding is claimed here.
- Ruled out: an unused or retired copy: totalSupply() at this address is 646.9980620679 RROUTE and one account holds 643 RROUTE at the block, so this address is in use. The row lists one other address running this code; it was not read here and is not this card's subject.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty at the block and the source has no upgrade function.
- Ruled out: the verified source does not match the runtime code: the runtime code has the permit and approve selectors and the token answers symbol RROUTE, decimals 18, totalSupply and eip712Domain name RROUTE version 1 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
