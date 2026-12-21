---
id: otoken-00a0d021-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x00a0d021804ad69662e8960a6802a47afca4860e"
  name: "Otoken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00a0d021804ad69662e8960a6802a47afca4860e#code
  proxy_of: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  copies: 231
  family: "0x6ac3d94fb88d2533d36d5ad6995b9fad6808bd99ccf3c77e4b0133e1c55fdec2"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for: [what, evidence-1]
- id: recover
  source: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  file: contracts/packages/oz/upgradeability/erc20-permit/ERC20PermitUpgradeable.sol
  line: 72
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: permit recovers the signer with ECDSA
  for: [what, evidence-1]
- id: match
  source: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  file: contracts/packages/oz/upgradeability/erc20-permit/ERC20PermitUpgradeable.sol
  line: 73
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1]
- id: no-1271-legacy
  bytecode: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [evidence-1]
- id: approve-fn
  selector: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  fn: approve(address,uint256)
  says: the code has a direct approve
  for: [what, evidence-2, justification, action]
- id: approve-body
  source: "0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4"
  file: contracts/packages/oz/upgradeability/ERC20Upgradeable.sol
  line: 141
  has: approve
  says: approve is a direct call of the holder
  for: [evidence-2, action]
- id: supply
  call: "0x00a0d021804ad69662e8960a6802a47afca4860e"
  fn: totalSupply()(uint256)
  is: "1500000000"
  says: "the token has a supply at this address: it is in use here"
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: permit recovers with ECDSA and requires the holder, approve needs no signature; the same-code card is for another address."
  claims: "0195597d3ca6c5e6cc93815ad59f3015b8f30a32dd9718c276628992167efee9"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose
account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4#code) recovers the signer with ECDSA and requires it to equal the holder;
  the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6aef7dd5180c3ced4f58e55fe99c438bf4f19ba4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Otoken `0x6aef7dd5`. permit (contracts/packages/oz/upgradeability/erc20-permit/ERC20PermitUpgradeable.sol) builds its digest and recovers the signer on
line 72; the recovered address must equal the holder (line 73) before the allowance is set. approve
(contracts/packages/oz/upgradeability/ERC20Upgradeable.sol, line 141) sets the caller's own allowance. Nothing in the
code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no
address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts at block 26,590,000; 231 addresses created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465). None holds anything; this one is the first, and in use: totalSupply() is 1,500,000,000
  base units (204 of the 231 have a supply).
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of
  permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Same reasoning and lines as the filed card for this implementation's earlier clones (`otoken-b5d3ba1a`).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #529, family 5 of the post-snapshot rows).
