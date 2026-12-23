---
id: usdly-0f7bbc31-signed-shortcut-lost
format: 2
title: USDly holders whose accounts take real code lose permits signed without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code (not an EIP-7702 delegation) loses the ECDSA-only forms; direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  name: USDly
  code: verified
  code_url: https://etherscan.io/address/0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa#code
  proxy_of: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  copies: 4
  family: 8b7129361bce830714dc5c118864e6bf
  upgradeable: 'yes'
  admin: '0x3a4155531efd0e3bcc6352f1f4d46d4ca2ce2e90'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that v, r, s permits and v, r, s or short authorizations stop once their account takes real
  code; bytes forms need ERC-1271.
evidence_level: source
checks:
- id: permit-vrs
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with v, r, s checks the owner's signature through the v, r, s check
  for:
  - evidence-1
  - what
- id: permit-bytes
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 92
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), signature_);
  says: permit with a bytes signature checks it through the bytes check
  for:
  - what
- id: twa-vs
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 96
  - 97
  has: _revertIfInvalidSignature(
  says: transferWithAuthorization with r and vs checks the payer's signature through the short-signature check
  for:
  - evidence-1
  - what
- id: twa-bytes
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 76
  - 79
  has: signature_
  says: transferWithAuthorization with a bytes signature checks it through the bytes check
  for:
  - what
- id: cancel-forms
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 181
  - 195
  has: function cancelAuthorization(address authorizer_, bytes32 nonce_, bytes memory signature_) external {
  says: cancelAuthorization comes in bytes, short and v, r, s forms, each signed by the authorizer
  for:
  - notes
- id: rwa-forms
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 127
  - 178
  has: function receiveWithAuthorization(
  says: receiveWithAuthorization comes in bytes, short and v, r, s forms, each signed by the payer
  for:
  - notes
- id: twa-vrs
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC3009Upgradeable.sol
  lines:
  - 104
  - 120
  has: uint8 v_,
  says: transferWithAuthorization also comes in a v, r, s form
  for:
  - notes
- id: bytes-fallback
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 141
  - 149
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes check tries ECDSA first and, if that fails, asks the signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vs-ecdsa
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 178
  - 180
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short-signature check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vrs-ecdsa
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC712ExtendedUpgradeable.sol
  lines:
  - 190
  - 195
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the v, r, s check is ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-invalid
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  lines:
  - 190
  - 192
  has: 'return (signer == address(0)) ? (Error.InvalidSignature, address(0)) : (Error.NoError, signer);'
  says: a zero recovery is an InvalidSignature error
  for:
  - justification
  - what
- id: allgas
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/libs/SignatureChecker.sol
  lines:
  - 60
  - 62
  has: (bool success_, bytes memory result_) = signer.staticcall(
  says: the ERC-1271 call forwards all gas
  for:
  - notes
- id: sim-vrs-code
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000c0de10000000000000000000000000000000000000000000000000000000000005b0b0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x8baa579f'
  says: a v, r, s permit that recovers zero reverts with InvalidSignature() even when the owner's code answers ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: sim-vs-code
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  data: '0xace150a500000000000000000000000000000000000000000000000000000000000c0de10000000000000000000000000000000000000000000000000000000000005b0b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000815100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x8baa579f'
  says: a short-form transferWithAuthorization that recovers zero reverts with InvalidSignature() even when the
    payer's code answers ERC-1271
  for:
  - evidence-1
  - what
- id: sim-bytes-code
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  data: '0x9fd5a6cf00000000000000000000000000000000000000000000000000000000000c0de10000000000000000000000000000000000000000000000000000000000005b0b0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 0x
  says: a bytes permit that recovers zero succeeds when the owner's code answers ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sim-bytes-plain
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  data: '0x9fd5a6cf00000000000000000000000000000000000000000000000000000000000c0de10000000000000000000000000000000000000000000000000000000000005b0b0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same bytes permit reverts with InvalidSignature() for an owner without code
  for:
  - what
- id: sim-valid
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  data: '0xd505accf00000000000000000000000016f29db4056ca0002273e271c250ca559e6786c00000000000000000000000000000000000000000000000000000000000005b0b0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bf068406a50af0bd304cf572909b5d58aa8af9bf22022afe1dd865d618c4b36f0444c814602eeac8caf02c2bbbf509f738d0989690d0b85dffebfcb327f0433dd'
  is: 0x
  says: 'a v, r, s permit correctly signed by a fresh key succeeds at the block: the signed path is open'
  for:
  - what
- id: approve-src
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 66
  - 69
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-src
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/lib/common/src/ERC20ExtendedUpgradeable.sol
  lines:
  - 96
  - 99
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-2
  - justification
  - what
- id: sim-approve
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005b0b'
  - '1'
  from: '0x00000000000000000000000000000000000c0de1'
  is: true
  says: a direct approve from an account succeeds at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  fn: totalSupply()(uint256)
  is: 0
  says: USDly's total supply is 0
  for:
  - evidence-3
  - what
- id: wrap-only
  source: '0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa'
  file: node_modules/@layerzerolabs/toolbox-foundry/lib/evm-m-extensions/src/MExtension.sol
  lines:
  - 67
  - 71
  has: function wrap(address recipient, uint256 amount) external onlySwapFacility {
  says: tokens are wrapped in only through the Swap Facility
  for:
  - what
- id: facility
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  fn: swapFacility()(address)
  is: '0xB6807116b3B1B321a390594e31ECD6e0076f6278'
  says: USDly's Swap Facility is 0xB6807116
  for:
  - evidence-3
  - what
- id: not-approved
  call: '0xb6807116b3b1b321a390594e31ecd6e0076f6278'
  fn: isApprovedExtension(address)(bool)
  args:
  - '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  is: false
  says: the Swap Facility does not accept USDly as an extension at the block
  for:
  - evidence-3
  - what
- id: wm-approved
  call: '0xb6807116b3b1b321a390594e31ecd6e0076f6278'
  fn: isApprovedExtension(address)(bool)
  args:
  - '0x437cc33344a0B27A429f795ff6B469C72698B291'
  is: true
  says: the Swap Facility accepts another extension, 0x437cc333, at the block
  for:
  - what
- id: m-bal
  call: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  is: 0
  says: USDly holds no M
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  is: 0
  says: USDly holds no ETH
  for:
  - notes
- id: init
  storage: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1)
  for:
  - notes
- id: admin-owner
  call: '0x3a4155531efd0e3bcc6352f1f4d46d4ca2ce2e90'
  fn: owner()(address)
  is: '0xf185BDa3d70079F181aae0486994633511A9121e'
  says: the proxy admin's owner is 0xf185bda3
  for:
  - notes
- id: admin-eoa
  code: '0xf185bda3d70079f181aae0486994633511a9121e'
  is: empty
  says: 0xf185bda3 has no code
  for:
  - notes
- id: role-admin
  call: '0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf185BDa3d70079F181aae0486994633511A9121e'
  is: true
  says: 0xf185bda3 holds USDly's DEFAULT_ADMIN_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0f7bbc31, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDly proxy 0x0f7bbc31 (initialized) runs M0 MYieldToOne implementation 0xcb8b7bf3. permit, transferWithAuthorization,
    receiveWithAuthorization and cancelAuthorization each have v,r,s, short (r,vs) and bytes forms. The v,r,s and
    short forms check ECDSA only, and a zero recovery reverts InvalidSignature(). The bytes form tries ECDSA first,
    then falls back to ERC-1271. Simulated at block 26438999: the v,r,s and short forms revert even when the owner''s
    code answers ERC-1271; the bytes form succeeds in that case. approve and transfer need no signature. The proxy
    admin owner and DEFAULT_ADMIN_ROLE are EOA 0xf185bda3. State is dormant: totalSupply 0, and the Swap Facility''s
    isApprovedExtension(USDly) returns false while it returns true for wM. A fresh-key permit succeeds, so the path
    is open. INFORMATIONAL PQ-19 notice worded without ERC-1271. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks support PQ-19: ECDSA-only forms fail on zero recovery, bytes forms support ERC-1271, and direct calls survive; permits are live and no duplicate exists."
  claims: "83abc28b905ec4f8b35444ce5d4c0b0c61c1cd83799520380114350a55d35c1c"
related: []
---

## What happens

A USDly holder approves or moves tokens by a signed permit or authorization, or by calling approve or transfer. Once its account takes real code, the v, r, s and short forms fail; the bytes form asks it by ERC-1271. USDly has no supply, and the Swap Facility does not accept it yet.

## Evidence

- [permit and the authorizations](https://etherscan.io/address/0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa#code) in v, r, s form, and the authorizations in short form, check ECDSA only; the bytes form falls back to ERC-1271.
- [approve and transfer](https://etherscan.io/address/0xcb8b7bf39d2b53dfac6abb78434ad721bb125baa#code) act for the caller with no signature.
- [USDly](https://etherscan.io/address/0x0f7bbc31aeba42b5c2c3a7d660964abe4a74421c) has a total supply of 0 and is not an approved extension of the Swap Facility at block 26,438,999.

## Reviewer notes

### Mechanism

USDly is a proxy (initialized) running M0's MYieldToOne extension. permit comes in a v, r, s form and a bytes form. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization each come in a v, r, s form, a short (r, vs) form and a bytes form. The v, r, s and short forms call SignatureChecker.validateECDSASignature only: ecrecover, a zero result is InvalidSignature, and the recovered address must equal the named owner. The bytes form tries the same ECDSA check first and, when it fails, calls isValidSignature on the owner (ERC-1271, all gas forwarded) and accepts the magic value. Under EIP-8151 an owner whose account has real code recovers zero, so the v, r, s and short forms revert with InvalidSignature(); the bytes form succeeds only if the account's code answers ERC-1271. approve and transfer act for msg.sender with no signature. Tokens enter only through wrap, callable by the Swap Facility, which does not list USDly as an approved extension at the block; the supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for the v, r, s and short forms: none; with the owner's code stubbed to answer ERC-1271, a v, r, s permit and a short-form transferWithAuthorization both revert with InvalidSignature(), while the bytes permit succeeds.
- Ruled out: Unused proxy or implementation: the proxy is initialized and its DEFAULT_ADMIN_ROLE and proxy admin belong to the account 0xf185bda3, which has no code.
- Ruled out: A closed path: a correctly signed v, r, s permit by a fresh key succeeds at the block; the token is dormant (no supply, not accepted by the Swap Facility), while the facility accepts other extensions.
- Ruled out: A failure under EIP-8151 alone: the code fixes no gas for the recovery and forwards all gas to ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
