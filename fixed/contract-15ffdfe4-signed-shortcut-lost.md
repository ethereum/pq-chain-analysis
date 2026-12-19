---
id: contract-15ffdfe4-signed-shortcut-lost
format: 2
title: StrategyArt token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 21
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly with approve once their accounts take real code; permit then stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  fn: symbol()(string)
  is: sART
  says: the token's symbol is sART
  for:
  - what
- id: permit-dispatch
  bytecode: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  has: 63d505accf146108fb57
  says: the code dispatches permit(address,address,uint256,uint256,uint8,bytes32,bytes32) to 0x08fb
  for:
  - what
- id: permit-ecrecover
  bytecode: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  has: 60a43560405260c43560605260208060808960015afa90853d5103610a8057
  says: permit passes r and s to the ecrecover precompile with all gas and jumps to a revert unless the returned
    address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  bytecode: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  has: 5b63ddafbaef88526004601cfd
  says: that branch reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: approve-dispatch
  bytecode: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  has: 63095ea7b31461244e57
  says: the code dispatches approve(address,uint256) to 0x244e
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  has: 5b60243590602052637f5e9f20600c52338252806034600c2055
  says: approve stores the amount in the allowance slot keyed by the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27
  for:
  - what
- id: factory-balance
  call: '0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a684623605ee42cc08a2e337a5164b2eb88bf72'
  is: '1000000000000000000000000000'
  says: 0x3a68...bf72 holds the whole supply
  for:
  - what
- id: factory-code
  code: '0x3a684623605ee42cc08a2e337a5164b2eb88bf72'
  is: contract
  says: the holder of the supply is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15ffdfe4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StrategyArt (sART), unverified: Solady-style ERC20 permit recovers with ecrecover only, no ERC-1271
    call on holders; approve stays direct. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate (bytecode);
    one contract holds the whole supply. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts unless it is the owner, no ERC-1271 (permit-ecrecover, permit-revert); approve is direct (approve-direct)"
  claims: "a0dcf1797a47cab27ed3bb045f75febfd91fb8ca669d72cc4b9980802bdc92a2"
related: []
---

## What happens

The sART token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still signs. Today one contract holds the whole supply, so no holder with a key can sign a permit yet.

## Evidence

- The [contract code](https://etherscan.io/address/0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa#code) recovers the permit signer with ecrecover and reverts unless it equals the owner; no ERC-1271 call.
- The same [code](https://etherscan.io/address/0x15ffdfe455a583924bdf0e65f091ac9b4661e8aa#code) has approve, which sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode (no source on Sourcify or Blockscout at review time) whose ERC-20 part matches Solady's ERC20 (allowance seed 0x7f5e9f20, nonce seed with 0x1901 prefix 0x383775081901, InvalidPermit 0xddafbaef, PermitExpired 0x1a15a3cc); the Solady version is not shown by the bytecode. permit (selector 0xd505accf, jump 0x08fb) reverts PermitExpired if block.timestamp > deadline (0x0943), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (0x0a23-0x0a41) and compares mload(returndatasize()) with the owner: an empty return (signer with real code under EIP-8151) leaves the digest there, so it reverts InvalidPermit (0x0a80). Solady's permit has no ERC-1271 branch: ECDSA only. approve (0x095ea7b3, jump 0x244e) writes the allowance of CALLER with no guard. No pause or other guard sits on either path; the only guards on permit are the deadline and the owner's nonce. The 1626ba7e selector is this contract's own isValidSignature (jump 0x22fb), which ignores the signature bytes and does not recover. At the block the contract 0x3a68...bf72 (it has code, so it cannot sign a permit) holds the whole supply of 1e27, so no holder with a key can use permit today; any future holder can.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the only ecrecover call forwards GAS (0x0a37), so nothing fails with nobody migrating.
- Ruled out: An ERC-1271 path for owners with code: permit has none; 0x1626ba7e appears only as an incoming selector of this contract.
- Ruled out: A pause on permit or approve: neither path reads the paused flag; paused() is false at the block anyway.
- Ruled out: Proxies or copies: the dossier lists no copies and no proxies pointing here; the address is not a proxy (upgradeable no).

### Questions

- Whose is the 0.0115 ETH this address holds? It equals currentFees() (0.0025 ETH) plus ethToTwap() (0.009 ETH), fees the strategy keeps for its own NFT buys, but no check shows whether that counts as the operator's or the token holders' money.
- Can the contract 0x3a684623605ee42cc08a2e337a5164b2eb88bf72 still move the supply it holds to users (a launch), so that holders with keys appear? Its code is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
