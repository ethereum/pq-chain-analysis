---
id: fclp256verifier-445a0683-p256-verifier
format: 2
title: "An FCL P-256 verifier lets quantum-recovered passkeys sign for Safes"
status: confirmed
severity: MEDIUM
justification: "Safe passkey signers trust its P-256 check; a key recovered from a public key signs. Owners must add PQ signers."
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  name: "FCLP256Verifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x445a0683e494ea0c5af3e83c5159fbe47cf9e765#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ship post-quantum signer contracts so Safe owners can add one and remove their P-256 passkey signers."
evidence_level: source
primitive: p256
checks:
- id: fallback
  source: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  file: "contracts/verifiers/FCLP256Verifier.sol"
  line: 17
  has: "fallback(bytes calldata input) external returns (bytes memory output) {"
  says: "the entry point takes raw calldata, no selector"
  for: [what, evidence-1, justification]
- id: layout-x
  source: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  file: "contracts/verifiers/FCLP256Verifier.sol"
  line: 33
  has: "x := calldataload(96)"
  says: "the public key comes from the caller's calldata"
  for: [what, evidence-1]
- id: verify
  source: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  file: "contracts/verifiers/FCLP256Verifier.sol"
  line: 37
  has: "if (!FCL_ecdsa.ecdsa_verify(message, r, s, x, y)) {"
  says: "the answer is a P-256 ECDSA verification"
  for: [what, evidence-2, justification, action]
- id: ret
  source: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  file: "contracts/verifiers/FCLP256Verifier.sol"
  line: 41
  has: "output = abi.encode(1);"
  says: "it returns 1 to the caller for a valid signature"
  for: [what, evidence-2]
- id: signer
  bytecode: "0xc815d7c35154256b21c193562aaafab5dff78cf7"
  has: "000000000000000000000000445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  says: "the Safe WebAuthn signer proxy 0xc815d7c3 names this contract as its verifier"
  for: [what, evidence-2]
- id: signer-key
  call: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  fn: "getSigner(uint256,uint256,uint176)(address)"
  args: ["0x388984216fcbf284c824eaa44b3ca5f600a5a44a7118924e34aad0cc43fc65c2", "0xeea840e2c54f31809feb92dee95d0cd6f10f55e74b3d540957376a19119db886", "0x000000000000000000000000445a0683e494ea0c5af3e83c5159fbe47cf9e765"]
  is: "0xc815d7c35154256b21c193562aaafab5dff78cf7"
  says: "the Safe signer factory derives that signer from a P-256 public key and this verifier"
  for: [what, evidence-2]
- id: safe-owner
  call: "0x1ada7aca05e237d55cc1da227863bda883970029"
  fn: "getOwners()(address[])"
  is: ["0x2832dcc5b91d27947d05c7ef3570f9860cac2752", "0xc815d7c35154256b21c193562aaafab5dff78cf7"]
  says: "that signer is one of the owners of Safe 0x1ada7aca"
  for: [what, evidence-2]
- id: answers
  call: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "it returns 1 for a valid P-256 signature at the block"
  for: [what, evidence-2]
- id: rejects
  call: "0x445a0683e494ea0c5af3e83c5159fbe47cf9e765"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d5ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x"
  says: "and nothing for the same signature with s changed"
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27920-bd92-773c-b9e2-2c0699a66576, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the fallback takes 160 bytes of calldata, runs FCL_ecdsa.ecdsa_verify and returns abi.encode(1); the call checks build a valid P-256 signature that it accepts and the same signature with s changed that it refuses; the signer proxy 0xc815d7c3 names it as its verifier, the signer factory derives that address from a P-256 key and this verifier, and Safe 0x1ada7aca lists the signer as an owner. P-256 is in the classical-exposure category, PQ-9 is the passkey pattern, and MEDIUM follows the rubric: the verifier cannot change and the fix is each Safe's owners adding a post-quantum signer. No other card covers this address."
  claims: "d35bb9f7da2c28c758a171a8ddba308b1e968341d4078a3b0cb72bccad104435"
related: [p256verifier-c2b78104-p256-verifier, fclp256verifier-a86e0054-p256-verifier]
---

## What happens

This stateless contract checks a P-256 ECDSA signature against a public key passed in calldata and returns 1 if it is valid. Safe passkey signers rely on that answer, so a quantum attacker who derives a private key from a stored public key can sign for those Safes.

## Evidence

- [fallback](https://etherscan.io/address/0x445a0683e494ea0c5af3e83c5159fbe47cf9e765#code) takes hash, r, s and public key x, y as raw calldata.
- [ecdsa_verify](https://etherscan.io/address/0x445a0683e494ea0c5af3e83c5159fbe47cf9e765#code) decides the 1 it returns; it returns 1 for a valid test signature at the block.

## Reviewer notes

### Mechanism

The fallback (line 17) returns nothing unless the input is 160 bytes (18). It loads message, r, s, x and y from calldata (30-34), runs FCL_ecdsa.ecdsa_verify (37) and returns abi.encode(1) when it passes (41). It has no state and no owner. Safe WebAuthn signer proxies name it as their fallback verifier and treat 1 as a valid passkey signature for the Safe that owns them. A quantum attacker who recovers a private key from (x, y) makes signatures it accepts. The verifier cannot change; the fix is each Safe's owners adding a post-quantum signer.

### Checks

- A valid P-256 test signature (a key generated for this check) returns 1 and the same signature with s changed returns nothing.
- The Safe signer factory's Created logs list signer proxies whose verifier word names this contract; 0xc815d7c3 is one, and Safe 0x1ada7aca lists it as an owner.
- eth_getCode at block 26,620,000: 5,770 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0x445a0683e494ea0c5af3e83c5159fbe47cf9e765: verified, name FCLP256Verifier
- value at block 26,620,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM, like the Daimo verifier card.
