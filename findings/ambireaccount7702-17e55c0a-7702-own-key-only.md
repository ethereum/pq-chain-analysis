---
id: ambireaccount7702-17e55c0a-7702-own-key-only
format: 2
title: Ambire account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  add a key first.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x17e55c0afa28474020e686fc73308f3da113a516'
  name: AmbireAccount7702
  project: ambire
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xdd3ba5ed138479e28a2351b8e1201689859c68ae
  proxy_of: null
  copies: 51
  family: '0x507e1f120c1f02c588c039cd720ea297d031805633a4184f2e77a31a8a95dc24'
  upgradeable: null
  admin: null
value:
  usd: 152
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell Ambire account holders to keep the EIP-7702 delegation, or add another key with setAddrPrivilege, before
  taking real code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AmbireAccount7702.sol:17 gives the account itself privilege 2; other keys need setAddrPrivilege, callable only by the account (AmbireAccount.sol:97-101); code hash equals the twin's"
  claims: "639ed7c1ab373fd18be4dcb80e5e376b1b06fead9a6277c952bfcebf5d9ebac1"
related:
- ambireaccount7702-d7974ab5-7702-own-key-only
checks:
- id: name
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount7702.sol
  line: 13
  has: contract AmbireAccount7702 is AmbireAccount {
  says: the verified logic is Ambire's AmbireAccount7702
  for:
  - action
  - name
  - what
  - project
- id: own
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount7702.sol
  line: 17
  has: if (key == address(this)) return bytes32(uint256(2));
  says: the logic grants the account's own address a privilege in its code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: epmark
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount7702.sol
  line: 20
  has: if (key == ENTRY_POINT) return ENTRY_POINT_MARKER;
  says: the EntryPoint constant gets only the marker privilege
  for:
  - notes
- id: stored
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount7702.sol
  line: 22
  has: return getAmbireStorage().privileges[key];
  says: every other key's privilege is read from the account's storage
  for:
  - evidence-1
  - what
- id: setpriv
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  lines:
  - 97
  - 101
  has: require(msg.sender == address(this), 'ONLY_ACCOUNT_CAN_CALL');
  says: setAddrPrivilege writes a key's privilege and only the account itself can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  lines:
  - 156
  - 161
  has: require(privileges(signerKey) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: execute recovers the signer and requires it to hold a privilege
  for:
  - evidence-2
  - what
- id: multi
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  line: 175
  has: for (uint256 i = 0; i != toExec.length; i++) execute(toExec[i].calls, toExec[i].signature);
  says: executeMultiple runs each bundle through the signature-checked execute
  for:
  - notes
- id: bysender
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  lines:
  - 183
  - 188
  has: require(privileges(msg.sender) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: executeBySender runs calls only for a privileged caller
  for:
  - what
- id: uop
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  lines:
  - 312
  - 317
  has: if (privileges(signer) == bytes32(0)) return SIG_VALIDATION_FAILED;
  says: user operations need a signature that recovers to a privileged key
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/AmbireAccount.sol
  lines:
  - 250
  - 258
  has: 'if (uint256(privileges(recovered)) > (usedUnprotected ? 1 : 0)) {'
  says: the account's ERC-1271 reply needs a signature that recovers to a privileged key
  for:
  - evidence-2
- id: ecdsa
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/libs/SignatureValidator.sol
  line: 113
  has: signerKey = ecrecover(hash, v, r, s);
  says: the standard signature modes recover the signer with ecrecover
  for:
  - evidence-2
  - what
- id: smartwallet
  source: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  file: contracts/libs/SignatureValidator.sol
  lines:
  - 149
  - 159
  has: require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');
  says: the SmartWallet mode asks a signer with code through ERC-1271 and returns that signer's address as the key
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: delegation
  target: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  says: the account's code is an EIP-7702 delegation to the verified AmbireAccount7702 logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: dcode
  code: '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  is: contract
  bytes: 8586
  says: the delegate holds 8,586 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0xdd3ba5ed138479e28a2351b8e1201689859c68ae'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xa4d966b4d650be15f9772a5017e759c84d4738bf9263b1d002cde5340ce36271'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x8d6220c9961e8dd1844108c854f514e120226e20'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xa4d966b4d650be15f9772a5017e759c84d4738bf9263b1d002cde5340ce36271'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 942
  says: "the account's transaction nonce is 942: its own key sends its transactions, so what it holds is its holder's"
  for:
  - whose
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 53519887334511624
  says: the account holds 0.0535 ETH
  for:
  - evidence-3
- id: tok-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 2667897098110000000000
  says: the account holds 2,668 GRT
  for:
  - evidence-3
  - notes
- id: tok-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 456900784314945363197
  says: the account holds 456.9 1INCH
  for:
  - evidence-3
  - notes
- id: tok-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 57420614029960178107
  says: the account holds 57.42 SNX
  for:
  - evidence-3
  - notes
- id: tok-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17e55c0afa28474020e686fc73308f3da113a516'
  is: 100000000000
  says: the account holds 0.0000001 WETH
  for:
  - evidence-3
  - notes
---

## What happens

This account runs Ambire's wallet logic through an EIP-7702 delegation, which keeps working. The logic trusts the account's own key, and other keys only if the account adds them. As real code its own key stops counting and EIP-3607 stops it sending: funds lock.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0xdd3ba5ed138479e28a2351b8e1201689859c68ae) grants the account itself a privilege in code; other keys come from storage only the account writes.
- Its [signed paths](https://sourcify.dev/#/lookup/0xdd3ba5ed138479e28a2351b8e1201689859c68ae) (execute, user operations, ERC-1271) recover the signer with ECDSA and require a privileged key.
- The [account](https://etherscan.io/address/0x17e55c0afa28474020e686fc73308f3da113a516) delegates to this logic, has nonce 942 and holds 0.0535 ETH, 2,668 GRT, 456.9 1INCH, 57.42 SNX and 0.0000001 WETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to Ambire's verified wallet logic. The logic's privileges(key) returns privilege 2 for the account's own address and reads any other key from the account's storage; setAddrPrivilege can be called only by the account itself. execute, validateUserOp and isValidSignature recover the signer with ECDSA and require a privileged key, and executeBySender accepts only a privileged caller. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account's own key no longer counts.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xdd3ba5ed138479e28a2351b8e1201689859c68ae; the delegate's runtime code is 8,586 bytes and its hash equals that of the carded twin delegate 0x8d6220c9961e8dd1844108c854f514e120226e20 (checks dcode, hash, twinhash). The account holds 0.0535 ETH, 2,668 GRT, 456.9 1INCH, 57.42 SNX and 0.0000001 WETH and has nonce 942.
- The code reading is the carded twin's (ambireaccount7702-d7974ab5-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (ambireaccount7702-d7974ab5-7702-own-key-only).
- 2026-12-20: confirmed on #3735 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
