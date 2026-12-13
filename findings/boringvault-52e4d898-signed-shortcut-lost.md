---
id: boringvault-52e4d898-signed-shortcut-lost
format: 2
title: bobaETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1#code
  copies: 27
  family: 94042787139162a3d7728d64a19688f5
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 6528
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover
  source: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  file: BoringVault.sol
  line: 279
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  file: BoringVault.sol
  line: 303
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  file: BoringVault.sol
  lines:
  - 217
  - 218
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1'
  fn: symbol()(string)
  is: bobaETH
  says: the token's symbol is bobaETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (BoringVault.sol:279) and requires owner (line 303), no ERC-1271; direct approve (line 217) remains, matching PQ-19."
  claims: "e21f764eb8fd35b40bc7e2cd1d1b552a9385694c6152a10f73d23e8df86f0c76"
related: []
---

## What happens

The bobaETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x52e4d8989fa8b3e1c06696e7b16def5d7707a0d1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BoringVault.sol, line 265) builds its digest and recovers the signer on line 279; the recovered address must equal the holder (line 303) before the allowance is set. approve (line 217) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. This address has its own name (Boba Native Yield Nucleus Token) and supply, unlike the parent card's token.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is non-zero at this address and differs from the parent's.
- Ruled out: a held ETH balance: the address holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
