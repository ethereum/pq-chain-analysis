---
id: yieldtoken-9d0198d1-signed-shortcut-lost
format: 2
title: Napier yield token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  name: YieldToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5#code
  copies: 74
  family: eecb4498959386895fdeec9d8ad0859f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: src/tokens/YieldToken.sol
  line: 10
  has: contract YieldToken is ERC20 {
  says: the verified contract is YieldToken, built on Solady's ERC20
  for:
  - name
- id: napier
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: src/utils/TokenNameLib.sol
  line: 12
  has: string constant PY_NAME_PREFIX = "NapierV2-";
  says: the token's name is built with the NapierV2 prefix in the verified source
  for:
  - project
  - what
- id: napier-name
  call: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  fn: name()(string)
  is: NapierV2-YT-Savings crvUSD@14/3/2025
  says: on chain the token names itself a Napier V2 yield token
  for:
  - project
- id: permit-fn
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: deadline
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit reverts only past the signed deadline, with no pause or flag
  for:
  - what
- id: ecrecover
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, giving it all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must equal the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: node_modules/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  file: src/tokens/YieldToken.sol
  lines:
  - 49
  - 52
  has: return super.transfer(to, amount);
  says: holders move their own balances
  for:
  - whose
- id: supply
  call: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  fn: totalSupply()(uint256)
  is: '495667766181350732'
  says: holders hold yield tokens at the block
  for:
  - what
  - whose
- id: pt
  call: '0x188befb473b9f082b07072f287eaee7a20849f88'
  fn: i_yt()(address)
  is: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  says: the principal token names this address as its yield token
  for:
  - notes
- id: no-1271
  selector: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-owner
  selector: '0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5'
  fn: owner()
  absent: true
  says: the token has no owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d0198d1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Permit ECDSA-only and live; a holder that takes real code keeps approve. PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Napier V2 yield token: permit ECDSA-only and live (deadline only); approve works; no owner or upgrade. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "2f54c5d68ab85c830e5c5dc23f13208b9797665c28fabce2deeea08fa09f5f88"
related: []
---

## What happens

This Napier yield token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit is live: only its deadline guards it, and nobody can change the code. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

YieldToken inherits Solady's ERC20. permit (node_modules/solady/src/tokens/ERC20.sol, line 389) reverts past the deadline (line 415), builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and requires the result to equal the holder (line 454) before it sets the allowance. The only other guard is that a Permit2 allowance stays infinite. approve (line 186) sets the caller's own allowance with no signature. Nothing asks the holder's account: neither isValidSignature selector is in the code. The contract has no owner and no upgrade function; its principal token is 0x188befb473b9f082b07072f287eaee7a20849f88, which names this address as its yield token. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits are refused; an EIP-7702 delegation still recovers. The key is each holder's own: nobody else can replace it, and the holder can always call approve itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch (lines 389-466).
- Ruled out: a pause or owner that closes permit: permit has only the deadline and the Permit2 value check, the contract has no owner() and no upgradeToAndCall; transferFrom calls the principal token's onYtTransfer, which has no pause guard.
- Ruled out: an unused address: totalSupply() is 495,667,766,181,350,732 base units at the block, and the principal token's i_yt() names this address.
- Ruled out: a fixed gas amount: the precompile gets gas(), all remaining gas (line 448).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
