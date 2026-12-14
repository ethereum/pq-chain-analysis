---
id: token-b9cd9f5d-signed-shortcut-lost
format: 2
title: TRUMP launch token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; approve stays open, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1#code
  copies: 171
  family: deed22a926981cb22d07981825316468
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is one billion tokens
  for:
  - what
- id: curve-bal
  call: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36cbad7a41c6ef5d6a7efa144e0650dc22473a39'
  is: '1000000000000000000000000000'
  says: the bonding curve holds the whole supply at the block
  for:
  - what
  - whose
- id: curve-token
  call: '0x36cbad7a41c6ef5d6a7efa144e0650dc22473a39'
  fn: TOKEN()(address)
  is: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  says: the curve sells this token
  for:
  - what
- id: quote
  call: '0x36cbad7a41c6ef5d6a7efa144e0650dc22473a39'
  fn: quoteBuy(uint256)(uint256,uint256)
  args:
  - '1000000000000000000'
  is:
  - '443806282722513089005235603'
  - '12500000000000000'
  says: the curve still quotes buys of this token to users
  for:
  - what
  - whose
- id: name
  source: '0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1'
  file: src/launcher/Token.sol
  line: 24
  has: contract Token is ERC20, ERC20Permit, IToken {
  says: the verified source names the contract Token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-b9cd9f5d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; bonding-curve token TRUMP permit is ECDSA only, approve direct;
    live, curve holds the supply. Redone only to re-scaffold the header (verified name Token); judgment unchanged;
    second refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ECDSA recovery equals owner, approve direct, no 1271; state stated: curve holds the supply and quotes buys (live); name Token from verified source"
  claims: "cff0ec2a8bad90ce58cd497b6135033c170d3e9a6d1d38e17d5a490daa05976d"
related: []
---

## What happens

This token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. Its bonding curve still holds the whole supply and quotes buys.

## Evidence

- [permit](https://etherscan.io/address/0xb9cd9f5d00a7eabdbfd0fc7daa2be099c35adef1#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

Token (launcher) inherits OpenZeppelin 5 ERC20Permit. permit (ERC20Permit.sol lines 42-65) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol line 190), and reverts with ERC2612InvalidSigner unless it equals owner (line 60); there is no ERC-1271 branch. approve (ERC20.sol lines 120-123) sets the caller's own allowance without a signature. The constructor mints the full supply to the bonding curve (Token.sol line 89); before graduation, _update allows only transfers to or from the curve (line 108). At block 26,438,999 graduated() is false, the curve 0x36cbad7a41c6ef5d6a7efa144e0650dc22473a39 holds all 1e27 units, its TOKEN() is this address, firstBuyDone() is false and quoteBuy(1 ETH) returns a quote.

### Checks

- Header facts: this address alone, at block 26,438,999; 171 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none; approve is the direct path for the same act.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the Solidity ecrecover builtin, which forwards the gas it needs, so nothing breaks with nobody migrating.
- Ruled out: path closed: the curve has not graduated and still quotes buys, so buyers can still come to hold the token and use permit.
- Ruled out: other copies: the dossier counts 171 addresses running this code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
