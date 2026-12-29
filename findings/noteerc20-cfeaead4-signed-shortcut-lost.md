---
id: noteerc20-cfeaead4-signed-shortcut-lost
format: 2
title: "NOTE holders whose accounts take real code lose signed vote delegation"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  name: "NoteERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5#code
  proxy_of: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd9d5a9dc6a952b7ad6b05a983b399537b7c0ee88"
value:
  usd: 31
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working."
evidence_level: source
checks:
- id: permit-body
  source: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  file: "contracts/external/governance/NoteERC20.sol"
  line: 231
  has: "delegateBySig"
  says: "delegateBySig is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  file: "contracts/external/governance/NoteERC20.sol"
  line: 247
  has: "address signatory = ECDSA.recover(digest, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: approve-body
  source: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  file: "contracts/external/governance/NoteERC20.sol"
  line: 219
  has: "delegate"
  says: "delegate acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: acts
  source: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  file: "contracts/external/governance/NoteERC20.sol"
  line: 249
  has: "_delegate(signatory, delegatee);"
  says: "it delegates the recovered signer's votes"
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x95df7e34403becd532f2be160cacda56f0bd6ba3"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  data: "0xc3cda52000000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c671a4d0c2f83bf8b0d0519988a09326b6f64e559081df802fe7f6f223de905401ffcfbde7d564b663737bab782616300b26848df22037f752a6720dfe54fc1dd"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a delegateBySig message signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-none
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  data: "0xc3cda52000000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000671a4d0c2f83bf8b0d0519988a09326b6f64e559081df802fe7f6f223de905401ffcfbde7d564b663737bab782616300b26848df22037f752a6720dfe54fc1dd"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "a message whose signature gives no signer is refused"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  data: "0x5c19a95c00000000000000000000000000000000000000000000000000000000000000dd"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x"
  says: "a holder's direct delegate call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  fn: "totalSupply()(uint256)"
  is: "10000000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  fn: "symbol()(string)"
  is: "NOTE"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000095df7e34403becd532f2be160cacda56f0bd6ba3"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"]
  is: "19844385101848615"
  says: "the token contract holds 0.0198 ETH"
  for: [whose, notes]
- id: sent-eth
  tx: "0x0922d83db64aabbd707a881810ce8bd189399bd75e3e3280ad8081d61e0e3169"
  to: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  ok: True
  says: "0xeeb70780, a plain account that is not the owner, sent that 0.0198 ETH in one transfer"
  for: [whose, notes]
- id: owner-now
  call: "0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5"
  fn: "owner()(address)"
  is: "0xd9d5a9dc6a952b7ad6b05a983b399537b7c0ee88"
  says: "the owner is another account"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users now has checks held-eth, sent-eth and owner-now; delegateBySig has a direct delegate form, so the signed path alone is lost; proxy slot, owner and the ETH sender (not the owner) agree."
  claims: "f2e63641da81074d3f1a6cc762d28afb71cfd4a6326833a2fc39f26be8a67f9b"
related: []
---

## What happens

The NOTE token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x95df7e34403becd532f2be160cacda56f0bd6ba3#code) recovers the signer with ECDSA and delegates that signer's votes; without a recovered signer the call is refused.
- [delegate](https://etherscan.io/address/0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5) moves the caller's own votes without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x95df7e34403becd532f2be160cacda56f0bd6ba3. delegateBySig (NoteERC20.sol, line 231) recovers the signer (line 247) and delegates that signer's votes (line 249). delegate (line 219) delegates the caller's own votes. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 842 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x95df7e34403becd532f2be160cacda56f0bd6ba3
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0xd9d5a9dc6a952b7ad6b05a983b399537b7c0ee88
- the verified source of 0x95df7e34403becd532f2be160cacda56f0bd6ba3 can upgrade: _authorizeUpgrade in NoteERC20 does not always revert
- Sourcify for 0xcfeaead4947f0705a14ec42ac3d44129e1ef3ed5: verified, name nProxy
- Sourcify for 0x95df7e34403becd532f2be160cacda56f0bd6ba3: verified, name NoteERC20
- value at block 26,732,540: 0.02 ETH + 0 priced tokens = $31
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- Whose it is: one outside account sent the 0.0198 ETH to the token's own address. The signed calls do not reach it.
- This is the token's own address. Its implementation has an entry of its own, `noteerc20-95df7e34-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` backed with checks (#6427).
