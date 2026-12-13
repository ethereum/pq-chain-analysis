---
id: bridge-8189902e-signer-quorum
format: 2
title: Bridge releases or mints assets on four of five signers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging four signer keys releases held assets and mints wrapped ones; the fix is an upgrade by the owner.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8189902e045dfaf100c4d1c7459d81126136aea0"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8189902e045dfaf100c4d1c7459d81126136aea0#code
  proxy_of: "0xfbe4f5c6c464291d830bb4aa682525ebdfb73800"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x21512ff48dc7d05b2e6961369a7e65ab3bf12520"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum signatures for withdrawals.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 225
  has: signers_[i] = signHash_.toEthSignedMessageHash().recover(signatures_[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 243
  has: 'require(_signers.contains(signers_[i]), "Signers: invalid signer");'
  says: every recovered address must be in the stored signer set
  for:
  - what
  - evidence-1
- id: threshold
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 252
  has: 'require(signers_.length >= signaturesThreshold, "Signers: threshold is not met");'
  says: at least signaturesThreshold signatures are needed
  for:
  - what
  - evidence-1
- id: thr
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: signaturesThreshold()(uint256)
  is: 4
  says: the threshold is 4
  for:
  - what
  - evidence-1
- id: withdraw
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/bridge/Bridge.sol
  line: 142
  has: _checkSignatures(signHash_, signatures_);
  says: withdrawERC20 checks the signatures before releasing or minting
  for:
  - what
  - evidence-2
- id: mode
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: isSignersMode()(bool)
  is: false
  says: signers mode is off, so the owner acts without signatures
  for:
  - notes
  - evidence-3
  - justification
- id: owner
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: owner()(address)
  is: '0x21512Ff48dc7d05B2e6961369A7e65Ab3Bf12520'
  says: the owner is this address
  for:
  - evidence-3
  - justification
  - action
- id: payout
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/handlers/ERC20Handler.sol
  lines:
  - 67
  - 73
  has: erc20_.safeTransfer(receiver_, amount_);
  says: a signed ERC-20 withdrawal mints a wrapped token or pays a held one to the signed receiver
  for:
  - what
  - evidence-2
  - justification
- id: upgrade-auth
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/bridge/Bridge.sol
  line: 116
  has: _checkOwnerOrSignatures(functionData_, signatures_);
  says: an upgrade needs the owner, with signers mode off
  for:
  - notes
  - evidence-3
  - justification
  - action
- id: not-stopped
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/bridge/Bridge.sol
  line: 258
  has: 'require(!paused(), "Bridge: operations are not allowed while paused");'
  says: the withdraw functions run only while the bridge is not paused
  for:
  - what
  - notes
- id: unpaused
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused, so withdrawals run
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignatures recovers ECDSA, needs 4 distinct stored signers; withdrawERC20 pays or mints, bridge not paused; owner alone can upgrade with signers mode off"
  claims: "3440368147dabf367edc84569842106e09be6f17899335c85a2a8b86109faf8a"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers.sol:225-252 recovers ECDSA signers, 4 of 5 needed; Bridge.sol:142 gates the four withdraw functions; paused()=false and threshold read; no owner exit in source; limited holdings stated."
  claims: "c2a83934947b39fb82e17cc7daa78afd2726d51180d1f2fd0f7007f0233779b0"
related: []
---

## What happens

This bridge releases assets it holds, or mints wrapped tokens, once four of its five signers sign a withdrawal, each signature recovered with ECDSA. A quantum attacker who derives four signer keys can withdraw or mint to any address. It holds no ETH at the block; its token holdings were not read.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0xfbe4f5c6c464291d830bb4aa682525ebdfb73800#code) recovers each signature with ECDSA and needs four stored signers.
- [withdrawERC20](https://etherscan.io/address/0xfbe4f5c6c464291d830bb4aa682525ebdfb73800#code) then mints or pays the signed amount to the signed receiver.
- The [bridge](https://etherscan.io/address/0x8189902e045dfaf100c4d1c7459d81126136aea0) is a proxy its owner can upgrade without signatures, as signers mode is off.

## Reviewer notes

### Mechanism

withdrawERC20, withdrawERC721, withdrawERC1155 and withdrawNative (Bridge.sol 122-) are open to anyone, require the bridge not stopped and an unused transaction hash and nonce, and call _checkSignatures (Signers.sol 221-253): each signature recovered with ECDSA over the eth-signed hash, each in the stored set, no duplicates, at least signaturesThreshold (4 of 5 at the block). ERC20Handler (56-74) then mints a wrapped token, mints a USDC-type token or transfers a held one. With isSignersMode false, _checkOwnerOrSignatures lets the owner alone add or remove signers and upgrade (upgradeToWithSig, _authorizeUpgrade 108-117). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the owner.

### Checks

- eth_getCode at block 26,600,000: 698 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xfbe4f5c6c464291d830bb4aa682525ebdfb73800
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0x21512ff48dc7d05b2e6961369a7e65ab3bf12520
- the verified source of 0xfbe4f5c6c464291d830bb4aa682525ebdfb73800 can upgrade: a second _authorizeUpgrade takes other arguments
- Sourcify/Blockscout for 0x8189902e045dfaf100c4d1c7459d81126136aea0: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xfbe4f5c6c464291d830bb4aa682525ebdfb73800: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The owner 0x21512ff4 has no code and nonce 0 at block 26,600,000; it received ownership by a transfer and is presumed live.
- Which tokens let this bridge mint was not read. Holdings: ETH balance 0 at the block (eth_getBalance); the explorer lists no token held now, but no token balance was read at the block, so deposits of tokens or NFTs are not ruled out.
- Exits read in the verified source (Bridge.sol and the four handlers): the only functions that move assets out are the four signature-gated withdraw functions (the transfers at ERC20Handler 72, ERC721Handler 62, ERC1155Handler 66, NativeHandler 39); no owner sweep, rescue or selfdestruct exists. The owner can still upgrade the proxy to code that moves anything, so the fix is a new implementation or deployment the owner moves funds to.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1576 against verified source; added the pause read on the withdraw path and linked the notes to their checks.
