---
id: vaultv2-5c0896de-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  name: "VaultV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c0896de1d85aeeb77731f16f2cafb3133947316#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x3300f198988e4c9c63f75df86de36421f06af8c4"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit
  selector: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault's shares have a permit
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x815e1d64"
  says: a permit whose signature recovers anyone but the holder is refused (InvalidSigner)
  for: [what, evidence-1, justification]
- id: ecrecover
  bytecode: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [evidence-1]
- id: no-1271
  bytecode: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve
  call: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [what, evidence-2, justification, action]
- id: supply
  call: "0x5c0896de1d85aeeb77731f16f2cafb3133947316"
  fn: totalSupply()(uint256)
  is: "1000000000000000000"
  says: "the vault has shares outstanding: it is in use"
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The deployed code has permit, calls the ecrecover precompile and lacks 1626ba7e; a foreign permit is refused; approve sets the caller's allowance directly."
  claims: "4a659f30d0b083bbc289c24007cdb7c716127d039030d34f147e2fdd38e64b46"
related: []
---

## What happens

This Morpho vault's shares can be approved with an ECDSA-signed permit or a direct approve call. A holder whose
account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5c0896de1d85aeeb77731f16f2cafb3133947316#code) recovers the signer with ecrecover and requires it to be the holder;
  the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5c0896de1d85aeeb77731f16f2cafb3133947316#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/VaultV2.sol, lines 886-899) builds the EIP-712 digest, recovers it with ecrecover (line 894) and requires
the holder (line 895) before setting the allowance; approve (line 879) sets the caller's allowance directly. The checks
call the deployed code, because the verified files hold more than one VaultV2.sol. Under EIP-8151 a holder with real
code is not recovered, so only its permits stop. The same code is filed for another vault as
`vaultv2-9b79edf1-signed-shortcut-lost`.

### Checks

- Header facts at block 26,590,000; row 1194 of the post-snapshot rows (#465, task #604), family `0xd40a644b`.
- A permit with a foreign signature reverts InvalidSigner; approve from any address returns true; 1e18 shares are
  outstanding.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
