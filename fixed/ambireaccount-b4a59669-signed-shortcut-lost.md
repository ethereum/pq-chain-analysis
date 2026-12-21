---
id: ambireaccount-b4a59669-signed-shortcut-lost
format: 2
title: Ambire account key loses signed transactions if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; that account can still call executeBySender directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb4a59669e98e6878966d5e27225270b8b42c54cd"
  name: "AmbireAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4a59669e98e6878966d5e27225270b8b42c54cd#code
  proxy_of: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  copies: 11
  family: "0x7e8a122a0f0ca10438a7f18eedb8cf5609c2f41f7ea175e9dbb9d19ec0c2af91"
  upgradeable:
  admin:
value:
  usd: 1557628
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call executeBySender directly, or sign in SmartWallet mode, once the key's account takes real code.
evidence_level: source
checks:
- id: execute-signed
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: src/AmbireAccount.sol
  line: 165
  has: "require(privileges[signerKey] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"
  says: a signed batch runs only if its recovered signer holds a privilege
  for: [what, evidence-1]
- id: ecdsa
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: src/libs/SignatureValidator.sol
  line: 103
  has: "signerKey = ecrecover(hash, v, r, s);"
  says: in the standard modes the signer is recovered with ecrecover
  for: [what, evidence-1]
- id: erc1271-mode
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: src/libs/SignatureValidator.sol
  line: 148
  has: "require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');"
  says: a signer may instead choose a mode that asks a contract through ERC-1271
  for: [action]
- id: direct-src
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: src/AmbireAccount.sol
  line: 188
  has: "require(privileges[msg.sender] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"
  says: executeBySender runs a batch for any privileged caller, with no signature
  for: [what, evidence-2, justification]
- id: key
  call: "0xb4a59669e98e6878966d5e27225270b8b42c54cd"
  fn: privileges(address)(bytes32)
  args: ["0x296d970cf866ea52373eae9956dcc501eb8b0439"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the key 0x296d...0439 holds a privilege here (the one the account recovered at its creation)
  for: [what, evidence-2]
- id: key-code
  code: "0x296d970cf866ea52373eae9956dcc501eb8b0439"
  is: empty
  says: the key's account has no code
  for: [justification]
- id: signed-other
  call: "0xb4a59669e98e6878966d5e27225270b8b42c54cd"
  data: "0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b01000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "INSUFFICIENT_PRIVILEGE"
  says: a batch signed by another key is refused
  for: [evidence-1]
- id: key-direct
  call: "0xb4a59669e98e6878966d5e27225270b8b42c54cd"
  data: "0xabc5345e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x296d970cf866ea52373eae9956dcc501eb8b0439"
  is: "0x"
  says: the key's account can call executeBySender directly
  for: [evidence-2, justification, action]
- id: other-direct
  call: "0xb4a59669e98e6878966d5e27225270b8b42c54cd"
  data: "0xabc5345e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "INSUFFICIENT_PRIVILEGE"
  says: an unprivileged caller is refused
  for: [notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xb4a59669e98e6878966d5e27225270b8b42c54cd"]
  is: "1011889328806"
  says: the account holds 1,011,889.33 USDC
  for: [evidence-2]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xb4a59669e98e6878966d5e27225270b8b42c54cd"]
  is: "274551382172957864482"
  says: 274.55 WETH
  for: [evidence-2]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xb4a59669e98e6878966d5e27225270b8b42c54cd"]
  is: "111976593792791783706"
  says: and 111.98 ETH
  for: [evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: execute recovers through SignatureValidator, executeBySender takes any privileged caller (line 188), the key holds its privilege and has no code."
  claims: "e03f1780707e2da14460f506547eb7b505785c98657d94321cfd9809cedd03d5"
related: []
---

## What happens

This Ambire smart account runs batches signed by a privileged key, recovered with ECDSA, or sent by that key
directly. If the key's account takes real code, its ECDSA signatures stop counting; it can still call
executeBySender, or sign through ERC-1271.

## Evidence

- [execute](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) runs a signed batch only if the recovered signer holds a privilege;
  a batch signed by another key is refused.
- [executeBySender](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) runs a batch for the privileged key `0x296d…0439` with no
  signature; the account holds 1.01M USDC, 274.55 WETH and 111.98 ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of AmbireAccount `0x0f2aa7bc`. execute (lines 144-172) recovers the signer through
SignatureValidator: ecrecover in the standard modes (line 103), ERC-1271 in SmartWallet mode (line 148), and requires a
privilege (line 165). executeBySender (lines 187-192) needs only a privileged caller, and privileges change only by a
call from the account itself (setAddrPrivilege, line 102), which executeBySender can make. The privileged key keeps
every act by a direct call: a lost signed shortcut. User operations through the EntryPoint v0.7 also recover with
SignatureValidator.

### Checks

- Header facts at block 26,590,000; 11 accounts created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465). They hold $1.56M, nearly all in this one.
- The key was found as the signer the account recovered in its creation transaction
  (0x53407db3babac2e05510bb836458d33013a6f83c771653fc3daefce222d51a1c); it has no code and nonce 0.
- Ruled out: a locked balance: the key's direct executeBySender runs any call.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 23 of the post-snapshot rows); the row's fixed-signer
  guess does not hold, since privileges can change.
