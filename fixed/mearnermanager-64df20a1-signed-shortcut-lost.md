---
id: mearnermanager-64df20a1-signed-shortcut-lost
format: 2
title: Signed permits and transfers stop for holders who move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer by direct call stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  name: MEarnerManager
  code: verified
  code_url: https://etherscan.io/address/0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef#code
  proxy_of: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1cb69655ad51c8a12f5dcfd552c26473bd74d73a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, transfer or bytes-signature ERC-1271 forms before moving accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: signatures are recovered with ecrecover
  for:
  - what
- id: match
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/libs/SignatureChecker.sol
  line: 259
  has: 'return (signer == recoveredSigner) ? Error.NoError : Error.SignerMismatch;'
  says: the recovered address must equal the signer named in the call
  for:
  - what
- id: ecdsa-rvs
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 177
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, r_, vs_));
  says: the short (r, vs) form is checked with ECDSA only
  for:
  - evidence-1
  - what
- id: ecdsa-vrs
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 195
  has: _revertIfError(SignatureChecker.validateECDSASignature(signer_, digest_, v_, r_, s_));
  says: the (v, r, s) form is checked with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: bytes-ecdsa
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 139
  has: SignatureChecker.Error error_ = SignatureChecker.validateECDSASignature(signer_, digest_, signature_);
  says: the bytes form tries ECDSA first
  for:
  - evidence-1
  - what
- id: bytes-1271
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC712ExtendedUpgradeable.sol
  line: 143
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the bytes form then asks the signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: permit-vrs
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 81
  has: _revertIfInvalidSignature(owner_, _permitAndGetDigest(owner_, spender_, value_, deadline_), v_, r_, s_);
  says: permit with (v, r, s) approves for the owner named in the call when its signature matches
  for:
  - what
- id: approve
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 67
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: lib/common/src/ERC20ExtendedUpgradeable.sol
  line: 97
  has: _transfer(msg.sender, recipient_, amount_);
  says: transfer moves the caller's tokens by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-approve
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: src/projects/earnerManager/MEarnerManager.sol
  lines:
  - 322
  - 323
  has: _revertIfNotWhitelisted($, spender);
  says: approvals, permit included, need a whitelisted owner and spender
  for:
  - evidence-2
  - what
- id: wl-transfer
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: src/projects/earnerManager/MEarnerManager.sol
  lines:
  - 356
  - 359
  has: _revertIfNotWhitelisted($, msg.sender);
  says: transfers, signed ones included, need a whitelisted caller, sender and recipient
  for:
  - evidence-2
  - what
- id: setter
  source: '0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef'
  file: src/projects/earnerManager/MEarnerManager.sol
  line: 117
  has: function setAccountInfo(address account, bool status, uint16 feeRate) public onlyRole(EARNER_MANAGER_ROLE)
    {
  says: the earner manager role sets who is whitelisted
  for:
  - evidence-2
- id: fee
  call: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  fn: feeRecipient()(address)
  args: []
  is: '0x272eed4efa1a0f4f8abb319e326a557a4f7008ce'
  says: the proxy is initialized with a fee recipient
  for:
  - what
- id: wl
  call: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x272eed4efa1a0f4f8abb319e326a557a4f7008ce'
  is: true
  says: the fee recipient is whitelisted, so the whitelist lets accounts through and the signed paths can run
  for:
  - what
- id: supply
  call: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  fn: totalSupply()(uint256)
  args: []
  is: '10364888954'
  says: 10,364.888954 tokens (6 decimals) are held through this proxy at the block
  for:
  - what
- id: mgr
  call: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x81aa3cf44d4aa2a8e06e8a8ce035c5213ff754cd7d2d5ad91eee645319753333'
  - '0x82f48bd6f9e235d7164ca11ad5d4a637b564ae3a'
  is: true
  says: 0x82f48bd6 holds the earner manager role, which sets the whitelist
  for:
  - evidence-2
- id: admin
  call: '0x64df20a1814a6dd0f3d6f0a14073c47214c53f58'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xba806d034ec5337d85d3accc287f0660b0eba1ea'
  is: true
  says: 0xba806d03 holds the default admin role, which grants the earner manager role
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-64df20a1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Confirmed PQ-19 (MEarnerManager): only the v,r,s and short-signature forms are ECDSA-only; corrected
    to say permit has two forms after the card check, which then accepted. The refuter agreed before the edit.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s and r,vs forms are ECDSA-only (ERC712ExtendedUpgradeable:177,195), bytes forms fall back to ERC-1271 (:143), approve/transfer stay direct (ERC20Extended:67,97); whitelist read live"
  claims: "a2a4ab9f2f572a896ab48b104721f4982da793ba3a34ec92c054ecbb62857a26"
related: []
---

## What happens

Whitelisted holders, live at this block, approve and transfer by signature or by direct call. The v,r,s and short-signature forms take only ECDSA: a holder whose account takes real code loses them, not an EIP-7702 delegation. Bytes-signature forms still ask the account by ERC-1271.

## Evidence

- [_revertIfInvalidSignature](https://etherscan.io/address/0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef#code) checks v,r,s and short signatures with ECDSA only; the bytes form tries ECDSA, then ERC-1271.
- [approve and transfer](https://etherscan.io/address/0x4ffbc316cf29e8eb39cbf819cfd3d5f5b34033ef#code) do the same acts by direct call; both need parties the earner manager role whitelists.

## Reviewer notes

### Mechanism

The proxy runs MEarnerManager. permit comes in (v,r,s) and bytes forms; the EIP-3009 calls (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization) come in those two and a short (r,vs) form. The (v,r,s) and (r,vs) forms call _revertIfInvalidSignature, which recovers with ecrecover (SignatureChecker line 190) and requires the recovered address to equal the owner or payer named in the call (line 259), with no ERC-1271 step (ERC712ExtendedUpgradeable lines 177 and 195). The bytes forms try ECDSA first (line 139) and then call isValidSignature on the signer (line 143), so a signer whose real code answers ERC-1271 keeps them. approve (line 67) and transfer (line 97) do the same acts by direct call. Permit approvals pass _beforeApprove (owner and spender whitelisted, MEarnerManager 322-323); signed transfers pass _beforeTransfer (caller, sender and recipient whitelisted, 356-359). setAccountInfo (line 117) changes the whitelist and needs EARNER_MANAGER_ROLE. No pause or cap guards these paths; each signature carries its own deadline, validity window and nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored-key issue: the recovered address is compared with the user named in the call, not a stored signer (SignatureChecker line 259).
- Ruled out: A voucher another party relies on: an authorization is used in the call that checks it, and its signer can cancel it without migrating (cancelAuthorization).
- Ruled out: The bytes-signature forms: they ask ERC-1271 after ECDSA fails (ERC712ExtendedUpgradeable line 143), so a signer with real code that answers ERC-1271 keeps them.
- Ruled out: The implementation 0x4ffbc316 alone: this proxy is the address in use (initialized with a fee recipient, a whitelisted account and a supply above zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
