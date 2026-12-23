---
id: relendwtokenl1-2956f7ab-signed-shortcut-lost
format: 2
title: rUSDC-koala holders whose accounts take real code lose permit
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
  address: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  name: RelendWTokenL1
  code: verified
  code_url: https://etherscan.io/address/0x2956f7ab4814b4ce93879a41f888326a1a9220d2#code
  copies: 15
  family: d67bf9f28e4e63680c4bd2e8ffccee08
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-for
  source: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Wrapper.sol
  line: 52
  has: function depositFor(address account, uint256 value) public virtual returns (bool) {
  says: depositFor has no access restriction, so anyone can deposit USDC and mint the token
  for:
  - what
- id: no-1271
  bytecode: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  fn: symbol()(string)
  is: rUSDC-koala
  says: the token's symbol is rUSDC-koala
  for:
  - what
- id: underlying
  call: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  fn: underlying()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the token wraps USDC
  for:
  - what
- id: supply
  call: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  fn: totalSupply()(uint256)
  is: 0
  says: the supply is zero at the pinned block
  for:
  - what
- id: supply-early
  call: '0x2956f7ab4814b4ce93879a41f888326a1a9220d2'
  fn: totalSupply()(uint256)
  is: 0
  at: 25500000
  says: the supply was also zero at block 25,500,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2956f7ab, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: rUSDC-koala holders whose accounts take real code lose permit. The rUSDC-koala token wraps USDC and
    lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes
    real code loses permit; an EIP-7702 delegation keeps working. Its supply is zero, and anyone can still deposit
    USDC to mint it. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:61 recovers via ECDSA.recover and requires signer==owner; no ERC-1271 selector; direct approve (ERC20.sol:132) remains."
  claims: "ab62ac769edd808857924af4d87fef704398363ffa76b0d6319cd50f66e82293"
related: []
---

## What happens

The rUSDC-koala token wraps USDC and lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply is zero, and anyone can still deposit USDC to mint it.

## Evidence

- [permit](https://etherscan.io/address/0x2956f7ab4814b4ce93879a41f888326a1a9220d2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2956f7ab4814b4ce93879a41f888326a1a9220d2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

RelendWTokenL1 inherits OpenZeppelin ERC20Permit (header: last updated v5.0.0). permit (ERC20Permit.sol, lines 44-65) rebuilds the typed-data hash, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals the owner. This is plain ECDSA with no ERC-1271 fallback, and neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. approve (ERC20.sol, line 132) sets the caller's own allowance. The contract's own source adds no other signed function. State: totalSupply is 0 at block 26,438,999 and at 25,500,000, and the contract holds no USDC; depositFor is open to anyone, with no admin able to close it, so the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit calls ECDSA.recover only (ERC20Permit.sol line 61), and neither isValidSignature selector is in the deployed code.
- Ruled out: another signed function: ECDSA.recover is called only from permit in this source.
- Ruled out: a closed token: supply is 0 but depositFor is callable by anyone, so the token can still be minted.
- Ruled out: a fixed-gas recovery: the recovery is the library's own ecrecover call, no constant gas.
- Ruled out: copies: 14 more addresses run this code; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
