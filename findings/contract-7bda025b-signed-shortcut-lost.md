---
id: contract-7bda025b-signed-shortcut-lost
format: 2
title: Signed orders through this CoW inbox stop if the beneficiary key takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the beneficiary account takes real code; pre-signing needs no signature.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/ae446ab2955a2f85b95035698952c13d0036ed06955a59c03f876a2156445c29.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pre-sign pending orders through the inbox's setPreSignature passthrough before the beneficiary account takes real code.
evidence_level: bytecode
checks:
- id: beneficiary-fixed
  bytecode: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  has: 7f0000000000000000000000005f58f940341e29ebdb48932cd38c2c7b49d55079
  says: the beneficiary 0x5f58f9 is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: signed-other-key
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0x1626ba7ec242c04520c380f4cf4bf06faae7496e6f296282187a773157c861a7aae5f932000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c1e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8e4a23d6000000000000000000000000383c5eb7725be6ff4948d30f16f2eefb5347f1b7"
  says: a matching all-zero order signed by another key passes the order checks and reverts Unauthorized(recovered signer)
  for: [what, evidence-1]
- id: recover
  bytecode: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  has: 7f0000000000000000000000005f58f940341e29ebdb48932cd38c2c7b49d55079909116146107cc
  says: the recovered address is masked and compared (EQ) with the beneficiary constant, then branches to the Unauthorized revert
  for: [what, evidence-1]
- id: presign-other
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  reverts_with: "0x8e4a23d6000000000000000000000000a18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: the pre-sign passthrough refuses even the operator (Unauthorized with the caller echoed); only the beneficiary passes
  for: [what, evidence-2]
- id: presign-beneficiary
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0x5f58f940341e29ebdb48932cd38c2c7b49d55079"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement, so the same act stays open by a direct call
  for: [what, action, evidence-2]
- id: transfer-other
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [notes]
- id: transfer-beneficiary
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5f58f940341e29ebdb48932cd38c2c7b49d55079"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [notes]
- id: transfer-operator
  call: "0x7bda025b05ca13923c05feed234580828fbc45bc"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: "0x"
  says: the operator's direct token call passes too
  for: [notes]
- id: ben-account
  code: "0x5f58f940341e29ebdb48932cd38c2c7b49d55079"
  is: empty
  says: the beneficiary is an account without code today
  for: [justification]
- id: ben-nonce
  nonce: "0x5f58f940341e29ebdb48932cd38c2c7b49d55079"
  min: 1
  says: the beneficiary has sent transactions (116 at the block), so its key is live
  for: [justification, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovery is compared (EQ) with the beneficiary constant 0x5f58f940 (other-key probe reverts Unauthorized); setPreSignature forwards to CoW settlement 0x9008d19f for the beneficiary alone"
  claims: "2582faacc7300b0ebff13cfa17d3e6256ed9d3b71cc4a7f2b521f10b039e3d9a"
related: []
---



## What happens

This unverified order inbox owns CoW orders for one beneficiary: its ERC-1271 check accepts an order only with an
ECDSA signature that recovers to the beneficiary, a constant in its code. If that account takes real code, signed
orders stop; the beneficiary can still pre-sign them through the inbox.

## Evidence

- [The contract](https://etherscan.io/address/0x7bda025b05ca13923c05feed234580828fbc45bc#code) is unverified; its
  isValidSignature recovers an ECDSA signer and compares it with the beneficiary 0x5f58f940, a constant in the code.
- [The decompiled code](code/ae446ab2955a2f85b95035698952c13d0036ed06955a59c03f876a2156445c29.sol) forwards
  setPreSignature to the CoW settlement 0x9008d19f for the beneficiary alone; pre-signing needs no signature.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) needs a signature of at least 0x1c1 bytes: 65 bytes of ECDSA, then an encoded order.
It hashes the order under the CoW settlement domain and requires that digest to equal the hash argument
(revert 0x33269132 otherwise), recovers the first 65 bytes with the ecrecover precompile over an EIP-712 digest
of the order (the inbox also hashes it under its own domain separator), and compares the recovered address with the constant beneficiary
0x5f58f940341e29ebdb48932cd38c2c7b49d55079 (PUSH32 at disassembly 0x0433, EQ, Unauthorized(address) otherwise).
There is no ERC-1271 call out (its only calls are the token, vault and settlement calls and the precompile), no
SSTORE and no DELEGATECALL, so nothing replaces the beneficiary. setPreSignature (0xec6cb13f) is forwarded to the
settlement for the beneficiary alone; the direct token calls (callTransfer, callApprove, callVaultRepay) take the
beneficiary or the operator 0xa18c8784. Under EIP-8151 the beneficiary's ECDSA signatures stop verifying once its
account takes real code; pre-signing needs no signature.

### Checks

- Header facts at block 26,590,000; row 209 of the post-snapshot rows (#465, task #534). Its runtime code is
  byte-for-byte that of contract-c46098db-signed-shortcut-lost (row 204), except the beneficiary (five 20-byte
  immediates) and the inbox domain separator (two 32-byte immediates); same length, 3,079 bytes.
- The beneficiary 0x5f58f940341e29ebdb48932cd38c2c7b49d55079 is an account without code (no delegation, unlike row
  204's beneficiary) with 116 transactions sent; the operator 0xa18c8784 is a contract.
- The signed-path probe uses an all-zero order: the hash argument is the digest the contract itself reports for it,
  so the probe passes the order checks and reaches the signer comparison, which refuses the other key.
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so
  the probe stops at the settlement's uid check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the signed-path probe reached only the length check, so it was replaced by one that reaches the signer comparison; added the comparison bytes, the pre-sign refusal for the operator, the operator's token call and the beneficiary's nonce; the evidence no longer credits the decompile with the recovery, which it does not show; the mechanism now says what is hashed and compared.
