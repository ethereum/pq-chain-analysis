---
id: contract-2bdae590-signed-shortcut-lost
format: 2
title: ETH API Test Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  code: bytecode
  code_url: https://etherscan.io/address/0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4#code
  copies: 13
  family: a97b6924843ce652ef187208e0b012c1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  has: 5f60015afa93853d5103610274
  says: permit calls the ecrecover precompile with all gas and branches on the recovered word against the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  has: 63ddafbaef5f526004601cfd
  says: a mismatch reverts with InvalidPermit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: tok-name
  call: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: name()(string)
  is: ETH API Test Token
  says: the token's name is ETH API Test Token
  for:
  - what
- id: supply
  call: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1e27 base units
  for:
  - evidence-2
  - what
- id: bal-holder
  call: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46bd302604505617f2f74153935f75e69923984a'
  is: '1000000000000000000000000000'
  says: 0x46bd302604505617f2f74153935f75e69923984a holds 1e27 base units
  for:
  - evidence-2
  - what
- id: code-holder
  code: '0x46bd302604505617f2f74153935f75e69923984a'
  is: contract
  says: the holder is a contract
  for:
  - evidence-2
  - what
- id: nonce-holder
  call: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  fn: nonces(address)(uint256)
  args:
  - '0x46bd302604505617f2f74153935f75e69923984a'
  is: '0'
  says: the holder's permit nonce is 0
  for:
  - what
- id: mint
  logs: '0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24685895
  to: 24685895
  count: 1
  has: 46bd302604505617f2f74153935f75e69923984a
  says: the mint's Transfer goes to 0x46bd302604505617f2f74153935f75e69923984a
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2bdae590, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ETH API Test Token permit is ECDSA-only, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "177fc76d0437d685030defa913ac1736c7becbc74cda748bf9e7dc8e8ab68227"
related: []
---

## What happens

The ETH API Test Token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit is open but unused: one contract that never used it holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x2bdae59096ebb16ec8a210c0fd750774e4b11fd4#code) calls the ecrecover precompile with all gas and reverts unless the result is the holder; no ERC-1271 selector is in the code.
- [The mint](https://etherscan.io/tx/0x74630dc91910804c373407ae41d0c398537a482485cf435f1b303d5a68411163) sends the whole supply to one contract, which still holds all of it.

## Reviewer notes

### Mechanism

Unverified bytecode in the shape of Solady's ERC20. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) checks the deadline (PermitExpired), builds the EIP-712 digest with the owner's nonce, and calls precompile 1 with staticcall(gas(), 1, ...) (bytes 5f60015afa); it then subtracts the owner from the returned word and jumps to InvalidPermit (0xddafbaef) unless they are equal (bytes 93853d5103610274), then sets the allowance and emits Approval. approve(address,uint256) sets the caller's own allowance without a signature. Neither isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. The code has no owner, pause or mint function in its dispatcher. The constructor minted 1e27 base units to 0x46bd302604505617f2f74153935f75e69923984a (block 24,685,895), a contract that still holds the whole supply at the block and whose permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 1626ba7e nor 20c13b0b is in the bytecode, and permit compares the recovered word with the owner only.
- Ruled out: a fixed gas amount: the recovery is called with gas() (bytes 5f60015afa), so nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: Permit2: the code grants Permit2 (0x000000000022d473030f116ddee9f6b43ac78ba3) an infinite allowance and reverts a permit to it; Permit2's own signatures are a separate contract.
- Ruled out: the code read here matches the dossier's code hash 0x2b7dc8979dbfd950385cf17b6b605da4c4a571469263cb3cfceba0ab33935e85; the 12 other addresses running this code are separate rows and not described here.

### Questions

- Whose tokens these are: the whole supply sits in 0x46bd302604505617f2f74153935f75e69923984a, a proxy whose owner and purpose are not established; the token address itself holds no ETH or priced tokens.
- Who runs this test token: the code is unverified and no team is named on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
